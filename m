From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] top-level/release-outpaths: move to ci/eval
Date: Tue, 09 Sep 2025 12:18:10 +0000
Message-ID: <441448.patch.87af6a62abdc@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/87af6a62abdc99ff021141e567e93fe4b3ff77be
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files are tightly coupled with the code in ci/eval and not used
anywhere else. They are subject to the same backporting requirements as
the remaining CI code. They are better placed next here.

(cherry picked from commit 0d51e920d3307ec0c61a9dc3abf951a87d442523)
---
 ci/eval/attrpaths.nix                         | 114 ++++++++++++++++++
 ci/eval/chunk.nix                             |  46 +++++++
 ci/eval/default.nix                           |  11 +-
 ci/eval/outpaths.nix                          |  93 ++++++++++++++
 pkgs/top-level/release-attrpaths-superset.nix | 114 ------------------
 pkgs/top-level/release-outpaths-parallel.nix  |  47 --------
 pkgs/top-level/release-outpaths.nix           |  93 --------------
 pkgs/top-level/release.nix                    |  10 +-
 8 files changed, 264 insertions(+), 264 deletions(-)
 create mode 100644 ci/eval/attrpaths.nix
 create mode 100644 ci/eval/chunk.nix
 create mode 100644 ci/eval/outpaths.nix
 delete mode 100644 pkgs/top-level/release-attrpaths-superset.nix
 delete mode 100644 pkgs/top-level/release-outpaths-parallel.nix
 delete mode 100644 pkgs/top-level/release-outpaths.nix

diff --git a/ci/eval/attrpaths.nix b/ci/eval/attrpaths.nix
new file mode 100644
index 000000000000..0c571c7be4be
--- /dev/null
+++ b/ci/eval/attrpaths.nix
@@ -0,0 +1,114 @@
+# This expression will, as efficiently as possible, dump a
+# *superset* of all attrpaths of derivations which might be
+# part of a release on *any* platform.
+#
+# Both this expression and what ofborg uses (outpaths.nix)
+# are essentially single-threaded (under the current cppnix
+# implementation).
+#
+# This expression runs much, much, much faster and uses much, much
+# less memory than the ofborg script by skipping the
+# platform-relevance checks.  The ofborg outpaths.nix script takes
+# half an hour on a 3ghz core and peaks at 60gbytes of memory; this
+# expression runs on the same machine in 44 seconds with peak memory
+# usage of 5gbytes.
+#
+# Once you have the list of attrnames you can split it up into
+# $NUM_CORES batches and run the platform checks separately for each
+# batch, in parallel.
+#
+# To dump the attrnames:
+#
+#   nix-instantiate --eval --strict --json ci/eval/attrpaths.nix -A names
+#
+{
+  lib ? import (path + "/lib"),
+  trace ? false,
+  checkMeta ? true,
+  path ? ./../..,
+}:
+let
+
+  # The intended semantics are that an attrpath rooted at pkgs is
+  # part of the (unfiltered) release jobset iff both of the following
+  # are true:
+  #
+  # 1. The attrpath leads to a value for which lib.isDerivation is true
+  #
+  # 2. Any proper prefix of the attrpath at which lib.isDerivation
+  #    is true also has __recurseIntoDerivationForReleaseJobs=true.
+  #
+  # The second condition is unfortunately necessary because there are
+  # Hydra release jobnames which have proper prefixes which are
+  # attrnames of derivations (!).  We should probably restructure
+  # the job tree so that this is not the case.
+  #
+  justAttrNames =
+    path: value:
+    let
+      result =
+        if path == [ "AAAAAASomeThingsFailToEvaluate" ] then
+          [ ]
+        else if
+          lib.isDerivation value
+          &&
+            # in some places we have *derivations* with jobsets as subattributes, ugh
+            !(value.__recurseIntoDerivationForReleaseJobs or false)
+        then
+          [ path ]
+
+        # Even wackier case: we have meta.broken==true jobs with
+        # !meta.broken jobs as subattributes with license=unfree, and
+        # check-meta.nix won't throw an "unfree" failure because the
+        # enclosing derivation is marked broken.  Yeah.  Bonkers.
+        # We should just forbid jobsets enclosed by derivations.
+        else if lib.isDerivation value && !value.meta.available then
+          [ ]
+
+        else if !(lib.isAttrs value) then
+          [ ]
+        else
+          lib.pipe value [
+            (builtins.mapAttrs (
+              name: value:
+              builtins.addErrorContext "while evaluating package set attribute path '${
+                lib.showAttrPath (path ++ [ name ])
+              }'" (justAttrNames (path ++ [ name ]) value)
+            ))
+            builtins.attrValues
+            builtins.concatLists
+          ];
+    in
+    if !trace then result else lib.trace "** ${lib.concatStringsSep "." path}" result;
+
+  outpaths = import ./outpaths.nix {
+    inherit checkMeta;
+    attrNamesOnly = true;
+    inherit path;
+  };
+
+  paths = [
+    # I am not entirely sure why these three packages end up in
+    # the Hydra jobset.  But they do, and they don't meet the
+    # criteria above, so at the moment they are special-cased.
+    [
+      "pkgsLLVM"
+      "stdenv"
+    ]
+    [
+      "pkgsStatic"
+      "stdenv"
+    ]
+    [
+      "pkgsMusl"
+      "stdenv"
+    ]
+  ]
+  ++ justAttrNames [ ] outpaths;
+
+  names = map (path: (lib.concatStringsSep "." path)) paths;
+
+in
+{
+  inherit paths names;
+}
diff --git a/ci/eval/chunk.nix b/ci/eval/chunk.nix
new file mode 100644
index 000000000000..d61f63e20143
--- /dev/null
+++ b/ci/eval/chunk.nix
@@ -0,0 +1,46 @@
+# This turns ./outpaths.nix into chunks of a fixed size.
+{
+  lib ? import ../../lib,
+  path ? ../..,
+  # The file containing all available attribute paths, which are split into chunks here
+  attrpathFile,
+  chunkSize,
+  myChunk,
+  checkMeta,
+  includeBroken,
+  systems,
+}:
+
+let
+  attrpaths = lib.importJSON attrpathFile;
+  myAttrpaths = lib.sublist (chunkSize * myChunk) chunkSize attrpaths;
+
+  unfiltered = import ./outpaths.nix {
+    inherit path;
+    inherit checkMeta includeBroken systems;
+  };
+
+  # Turns the unfiltered recursive attribute set into one that is limited to myAttrpaths
+  filtered =
+    let
+      recurse =
+        index: paths: attrs:
+        lib.mapAttrs (
+          name: values:
+          if attrs ? ${name} then
+            if lib.any (value: lib.length value <= index + 1) values then
+              attrs.${name}
+            else
+              recurse (index + 1) values attrs.${name}
+              # Make sure nix-env recurses as well
+              // {
+                recurseForDerivations = true;
+              }
+          else
+            null
+        ) (lib.groupBy (a: lib.elemAt a index) paths);
+    in
+    recurse 0 myAttrpaths unfiltered;
+
+in
+filtered
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 14005ea401af..fd9f7b6b2eb4 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -26,6 +26,11 @@ let
       root = ../..;
       fileset = unions (
         map (lib.path.append ../..) [
+          ".version"
+          "ci/supportedSystems.json"
+          "ci/eval/attrpaths.nix"
+          "ci/eval/chunk.nix"
+          "ci/eval/outpaths.nix"
           "default.nix"
           "doc"
           "lib"
@@ -33,8 +38,6 @@ let
           "modules"
           "nixos"
           "pkgs"
-          ".version"
-          "ci/supportedSystems.json"
         ]
       );
     };
@@ -60,7 +63,7 @@ let
         export GC_INITIAL_HEAP_SIZE=4g
         command time -f "Attribute eval done [%MKB max resident, %Es elapsed] %C" \
           nix-instantiate --eval --strict --json --show-trace \
-            "$src/pkgs/top-level/release-attrpaths-superset.nix" \
+            "$src/ci/eval/attrpaths.nix" \
             -A paths \
             -I "$src" \
             --option restrict-eval true \
@@ -99,7 +102,7 @@ let
         set +e
         command time -o "$outputDir/timestats/$myChunk" \
           -f "Chunk $myChunk on $system done [%MKB max resident, %Es elapsed] %C" \
-          nix-env -f "${nixpkgs}/pkgs/top-level/release-outpaths-parallel.nix" \
+          nix-env -f "${nixpkgs}/ci/eval/chunk.nix" \
           --eval-system "$system" \
           --option restrict-eval true \
           --option allow-import-from-derivation false \
diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
new file mode 100644
index 000000000000..9e67da1fe73a
--- /dev/null
+++ b/ci/eval/outpaths.nix
@@ -0,0 +1,93 @@
+#!/usr/bin/env nix-shell
+# When using as a callable script, passing `--argstr path some/path` overrides $PWD.
+#!nix-shell -p nix -i "nix-env -qaP --no-name --out-path --arg checkMeta true -f ci/eval/outpaths.nix"
+
+# Vendored from:
+#   https://raw.githubusercontent.com/NixOS/ofborg/74f38efa7ef6f0e8e71ec3bfc675ae4fb57d7491/ofborg/src/outpaths.nix
+{
+  checkMeta,
+  includeBroken ? true, # set this to false to exclude meta.broken packages from the output
+  path ? ./../..,
+
+  # used by ./attrpaths.nix
+  attrNamesOnly ? false,
+
+  # Set this to `null` to build for builtins.currentSystem only
+  systems ? builtins.fromJSON (builtins.readFile ../supportedSystems.json),
+}:
+let
+  lib = import (path + "/lib");
+  hydraJobs =
+    import (path + "/pkgs/top-level/release.nix")
+      # Compromise: accuracy vs. resources needed for evaluation.
+      {
+        inherit attrNamesOnly;
+        supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;
+        nixpkgsArgs = {
+          config = {
+            allowAliases = false;
+            allowBroken = includeBroken;
+            allowUnfree = true;
+            allowInsecurePredicate = x: true;
+            allowVariants = !attrNamesOnly;
+            checkMeta = checkMeta;
+
+            handleEvalIssue =
+              reason: errormsg:
+              let
+                fatalErrors = [
+                  "unknown-meta"
+                  "broken-outputs"
+                ];
+              in
+              if builtins.elem reason fatalErrors then
+                abort errormsg
+              # hydra does not build unfree packages, so tons of them are broken yet not marked meta.broken.
+              else if
+                !includeBroken
+                && builtins.elem reason [
+                  "broken"
+                  "unfree"
+                ]
+              then
+                throw "broken"
+              else if builtins.elem reason [ "unsupported" ] then
+                throw "unsupported"
+              else
+                true;
+
+            inHydra = true;
+          };
+
+          __allowFileset = false;
+        };
+      };
+  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
+
+  # hydraJobs leaves recurseForDerivations as empty attrmaps;
+  # that would break nix-env and we also need to recurse everywhere.
+  tweak = lib.mapAttrs (
+    name: val:
+    if name == "recurseForDerivations" then
+      true
+    else if lib.isAttrs val && val.type or null != "derivation" then
+      recurseIntoAttrs (tweak val)
+    else
+      val
+  );
+
+  # Some of these contain explicit references to platform(s) we want to avoid;
+  # some even (transitively) depend on ~/.nixpkgs/config.nix (!)
+  blacklist = [
+    "tarball"
+    "metrics"
+    "manual"
+    "darwin-tested"
+    "unstable"
+    "stdenvBootstrapTools"
+    "moduleSystem"
+    "lib-tests" # these just confuse the output
+  ];
+
+in
+tweak (builtins.removeAttrs hydraJobs blacklist)
diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
deleted file mode 100644
index 80544ced5165..000000000000
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-# This expression will, as efficiently as possible, dump a
-# *superset* of all attrpaths of derivations which might be
-# part of a release on *any* platform.
-#
-# Both this expression and what ofborg uses (release-outpaths.nix)
-# are essentially single-threaded (under the current cppnix
-# implementation).
-#
-# This expression runs much, much, much faster and uses much, much
-# less memory than the ofborg script by skipping the
-# platform-relevance checks.  The ofborg outpaths.nix script takes
-# half an hour on a 3ghz core and peaks at 60gbytes of memory; this
-# expression runs on the same machine in 44 seconds with peak memory
-# usage of 5gbytes.
-#
-# Once you have the list of attrnames you can split it up into
-# $NUM_CORES batches and run the platform checks separately for each
-# batch, in parallel.
-#
-# To dump the attrnames:
-#
-#   nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names
-#
-{
-  lib ? import (path + "/lib"),
-  trace ? false,
-  checkMeta ? true,
-  path ? ./../..,
-}:
-let
-
-  # The intended semantics are that an attrpath rooted at pkgs is
-  # part of the (unfiltered) release jobset iff both of the following
-  # are true:
-  #
-  # 1. The attrpath leads to a value for which lib.isDerivation is true
-  #
-  # 2. Any proper prefix of the attrpath at which lib.isDerivation
-  #    is true also has __recurseIntoDerivationForReleaseJobs=true.
-  #
-  # The second condition is unfortunately necessary because there are
-  # Hydra release jobnames which have proper prefixes which are
-  # attrnames of derivations (!).  We should probably restructure
-  # the job tree so that this is not the case.
-  #
-  justAttrNames =
-    path: value:
-    let
-      result =
-        if path == [ "AAAAAASomeThingsFailToEvaluate" ] then
-          [ ]
-        else if
-          lib.isDerivation value
-          &&
-            # in some places we have *derivations* with jobsets as subattributes, ugh
-            !(value.__recurseIntoDerivationForReleaseJobs or false)
-        then
-          [ path ]
-
-        # Even wackier case: we have meta.broken==true jobs with
-        # !meta.broken jobs as subattributes with license=unfree, and
-        # check-meta.nix won't throw an "unfree" failure because the
-        # enclosing derivation is marked broken.  Yeah.  Bonkers.
-        # We should just forbid jobsets enclosed by derivations.
-        else if lib.isDerivation value && !value.meta.available then
-          [ ]
-
-        else if !(lib.isAttrs value) then
-          [ ]
-        else
-          lib.pipe value [
-            (builtins.mapAttrs (
-              name: value:
-              builtins.addErrorContext "while evaluating package set attribute path '${
-                lib.showAttrPath (path ++ [ name ])
-              }'" (justAttrNames (path ++ [ name ]) value)
-            ))
-            builtins.attrValues
-            builtins.concatLists
-          ];
-    in
-    if !trace then result else lib.trace "** ${lib.concatStringsSep "." path}" result;
-
-  releaseOutpaths = import ./release-outpaths.nix {
-    inherit checkMeta;
-    attrNamesOnly = true;
-    inherit path;
-  };
-
-  paths = [
-    # I am not entirely sure why these three packages end up in
-    # the Hydra jobset.  But they do, and they don't meet the
-    # criteria above, so at the moment they are special-cased.
-    [
-      "pkgsLLVM"
-      "stdenv"
-    ]
-    [
-      "pkgsStatic"
-      "stdenv"
-    ]
-    [
-      "pkgsMusl"
-      "stdenv"
-    ]
-  ]
-  ++ justAttrNames [ ] releaseOutpaths;
-
-  names = map (path: (lib.concatStringsSep "." path)) paths;
-
-in
-{
-  inherit paths names;
-}
diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
deleted file mode 100644
index 46d10c6a9504..000000000000
--- a/pkgs/top-level/release-outpaths-parallel.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-# This file works in tandem with ../../ci/eval/default.nix
-# It turns ./release-outpaths.nix into chunks of a fixed size
-{
-  lib ? import ../../lib,
-  path ? ../..,
-  # The file containing all available attribute paths, which are split into chunks here
-  attrpathFile,
-  chunkSize,
-  myChunk,
-  checkMeta,
-  includeBroken,
-  systems,
-}:
-
-let
-  attrpaths = lib.importJSON attrpathFile;
-  myAttrpaths = lib.sublist (chunkSize * myChunk) chunkSize attrpaths;
-
-  unfiltered = import ./release-outpaths.nix {
-    inherit path;
-    inherit checkMeta includeBroken systems;
-  };
-
-  # Turns the unfiltered recursive attribute set into one that is limited to myAttrpaths
-  filtered =
-    let
-      recurse =
-        index: paths: attrs:
-        lib.mapAttrs (
-          name: values:
-          if attrs ? ${name} then
-            if lib.any (value: lib.length value <= index + 1) values then
-              attrs.${name}
-            else
-              recurse (index + 1) values attrs.${name}
-              # Make sure nix-env recurses as well
-              // {
-                recurseForDerivations = true;
-              }
-          else
-            null
-        ) (lib.groupBy (a: lib.elemAt a index) paths);
-    in
-    recurse 0 myAttrpaths unfiltered;
-
-in
-filtered
diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
deleted file mode 100644
index 18840848c185..000000000000
--- a/pkgs/top-level/release-outpaths.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-#!/usr/bin/env nix-shell
-# When using as a callable script, passing `--argstr path some/path` overrides $PWD.
-#!nix-shell -p nix -i "nix-env -qaP --no-name --out-path --arg checkMeta true -f pkgs/top-level/release-outpaths.nix"
-
-# Vendored from:
-#   https://raw.githubusercontent.com/NixOS/ofborg/74f38efa7ef6f0e8e71ec3bfc675ae4fb57d7491/ofborg/src/outpaths.nix
-{
-  checkMeta,
-  includeBroken ? true, # set this to false to exclude meta.broken packages from the output
-  path ? ./../..,
-
-  # used by pkgs/top-level/release-attrnames-superset.nix
-  attrNamesOnly ? false,
-
-  # Set this to `null` to build for builtins.currentSystem only
-  systems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
-}:
-let
-  lib = import (path + "/lib");
-  hydraJobs =
-    import (path + "/pkgs/top-level/release.nix")
-      # Compromise: accuracy vs. resources needed for evaluation.
-      {
-        inherit attrNamesOnly;
-        supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;
-        nixpkgsArgs = {
-          config = {
-            allowAliases = false;
-            allowBroken = includeBroken;
-            allowUnfree = true;
-            allowInsecurePredicate = x: true;
-            allowVariants = !attrNamesOnly;
-            checkMeta = checkMeta;
-
-            handleEvalIssue =
-              reason: errormsg:
-              let
-                fatalErrors = [
-                  "unknown-meta"
-                  "broken-outputs"
-                ];
-              in
-              if builtins.elem reason fatalErrors then
-                abort errormsg
-              # hydra does not build unfree packages, so tons of them are broken yet not marked meta.broken.
-              else if
-                !includeBroken
-                && builtins.elem reason [
-                  "broken"
-                  "unfree"
-                ]
-              then
-                throw "broken"
-              else if builtins.elem reason [ "unsupported" ] then
-                throw "unsupported"
-              else
-                true;
-
-            inHydra = true;
-          };
-
-          __allowFileset = false;
-        };
-      };
-  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
-
-  # hydraJobs leaves recurseForDerivations as empty attrmaps;
-  # that would break nix-env and we also need to recurse everywhere.
-  tweak = lib.mapAttrs (
-    name: val:
-    if name == "recurseForDerivations" then
-      true
-    else if lib.isAttrs val && val.type or null != "derivation" then
-      recurseIntoAttrs (tweak val)
-    else
-      val
-  );
-
-  # Some of these contain explicit references to platform(s) we want to avoid;
-  # some even (transitively) depend on ~/.nixpkgs/config.nix (!)
-  blacklist = [
-    "tarball"
-    "metrics"
-    "manual"
-    "darwin-tested"
-    "unstable"
-    "stdenvBootstrapTools"
-    "moduleSystem"
-    "lib-tests" # these just confuse the output
-  ];
-
-in
-tweak (builtins.removeAttrs hydraJobs blacklist)
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index b8e015998b5a..2b92aed1c9b3 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -56,12 +56,10 @@
   # resulting tree of attributes to *not* have a ".${system}"
   # suffixed upon every job name like Hydra expects.
   #
-  # This flag exists mainly for use by
-  # pkgs/top-level/release-attrnames-superset.nix; see that file for
-  # full details.  The exact behavior of this flag may change; it
-  # should be considered an internal implementation detail of
-  # pkgs/top-level/.
-  #
+  # This flag exists mainly for use by ci/eval/attrpaths.nix; see
+  # that file for full details.  The exact behavior of this flag
+  # may change; it should be considered an internal implementation
+  # detail of ci/eval.
   attrNamesOnly ? false,
 }:
 
