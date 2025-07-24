From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] top-level/release-outpaths-parallel: rename from top-level/release-attrpaths-parallel
Date: Thu, 24 Jul 2025 20:14:32 +0000
Message-ID: <428148.patch.4801056ba254@nixpkgs.nixlore.dev>
In-Reply-To: <428148@nixpkgs.nixlore.dev>
References: <428148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428148/commits/4801056ba254b45b226163038bc4f29af44ba9dd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file takes attrpaths as input and returns chunks of derivations,
aka a subset of release-outpaths - while release-attrpaths-superset
returns only an attrpath, not any derivations.

Thus, as a specialization of release-outpaths, the name
release-outpaths-parallel matches much better.

(cherry picked from commit 4ad7d21c88aab7269e7959dc56c2808c6fda0c09)
---
 ci/eval/default.nix                           |  2 +-
 pkgs/top-level/release-attrpaths-parallel.nix | 47 -------------------
 pkgs/top-level/release-outpaths-parallel.nix  | 47 +++++++++++++++++++
 3 files changed, 48 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/top-level/release-attrpaths-parallel.nix
 create mode 100644 pkgs/top-level/release-outpaths-parallel.nix

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 31bc6b01c327..56e07f8da670 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -98,7 +98,7 @@ let
         set +e
         command time -o "$outputDir/timestats/$myChunk" \
           -f "Chunk $myChunk on $system done [%MKB max resident, %Es elapsed] %C" \
-          nix-env -f "${nixpkgs}/pkgs/top-level/release-attrpaths-parallel.nix" \
+          nix-env -f "${nixpkgs}/pkgs/top-level/release-outpaths-parallel.nix" \
           --eval-system "$system" \
           --option restrict-eval true \
           --option allow-import-from-derivation false \
diff --git a/pkgs/top-level/release-attrpaths-parallel.nix b/pkgs/top-level/release-attrpaths-parallel.nix
deleted file mode 100644
index 46d10c6a9504..000000000000
--- a/pkgs/top-level/release-attrpaths-parallel.nix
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
diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
new file mode 100644
index 000000000000..46d10c6a9504
--- /dev/null
+++ b/pkgs/top-level/release-outpaths-parallel.nix
@@ -0,0 +1,47 @@
+# This file works in tandem with ../../ci/eval/default.nix
+# It turns ./release-outpaths.nix into chunks of a fixed size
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
+  unfiltered = import ./release-outpaths.nix {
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
