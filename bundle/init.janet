(import ./sbb :as s)

(defn install
  [manifest &]
  (s/ddumpf "bundle script: %s hook" "install")
  (def [tos s] (s/get-os-stuff))
  (s/add-sources manifest s)
  (s/add-binscripts manifest [tos s]))

(defn check
  [&]
  (s/ddumpf "bundle script: %s hook" "check")
  (s/run-tests))

# cwd is project root
(defn prep
  [&]
  (s/ddumpf "bundle script: %s hook" "prep")
  # patch some spork files
  (def target-paths
    ["bin/jpl"
     "jpl/build-rules.janet"
     "jpl/cc.janet"
     "jpl/cjanet.janet"
     "jpl/declare-cc.janet"
     "jpl/pm.janet"])
  # spork -> jpl
  (each tp target-paths
    (try
      (do
        (def src (slurp tp))
        (def new-src (string/replace-all "spork" "jpl" src))
        (spit tp new-src))
      ([e]
        (eprintf "bundle script: prep hook error\n  %s" e))))
  # janet-pm -> jpl
  (try
    (do
      (def target-path "bin/jpl")
      (def src (slurp target-path))
      (def new-src (string/replace-all "janet-pm" "jpl" src))
      (spit target-path new-src))
    ([e]
      (eprintf "" e))))

