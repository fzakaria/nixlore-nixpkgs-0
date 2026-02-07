From: "Danny Wensley" <danny@wensley.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 07 Feb 2026 12:36:26 +0000
Message-ID: <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
In-Reply-To: <487944@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944/commits/5ad5c714395c1e03fc2b502a4232faab0ae7290c
X-GitHub-Login: techninja1008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/default.nix                   |  1 +
 pkgs/top-level/make-tarball.nix  |  8 ++++-
 pkgs/top-level/packages-info.nix | 61 +++++++++++++++++++++++++++++---
 pkgs/top-level/release-small.nix |  2 +-
 pkgs/top-level/release.nix       |  1 +
 5 files changed, 66 insertions(+), 7 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 540a0faea0ab..8a0fbddf0eab 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -200,5 +200,6 @@ rec {
     officialRelease = false;
     inherit pkgs lib-tests;
     nix = pkgs.nixVersions.latest;
+    supportedSystems = [ system ];
   };
 }
diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index 3318b17ba926..0d7d8146b7c1 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -4,6 +4,7 @@
   pkgs ? import nixpkgs.outPath { },
   nix ? pkgs.nix,
   lib-tests ? import ../../lib/tests/release.nix { inherit pkgs; },
+  supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
 }:
 
 pkgs.releaseTools.sourceTarball {
@@ -44,7 +45,12 @@ pkgs.releaseTools.sourceTarball {
   checkPhase = ''
     echo "generating packages.json"
 
-    NIX_STATE_DIR=$TMPDIR NIX_PATH= nix-instantiate --eval --raw --expr "import $src/pkgs/top-level/packages-info.nix {}" | sed "s|$src/||g" | jq -c > packages.json
+    echo ' '''${builtins.toJSON supportedSystems}''' ' |
+      NIX_STATE_DIR=$TMPDIR NIX_PATH= nix-instantiate \
+        --eval --raw --arg-from-stdin supportedSystems \
+        --expr "{ supportedSystems }: import $src/pkgs/top-level/packages-info.nix { supportedSystems = builtins.fromJSON supportedSystems; }" |
+      sed "s|$src/||g" |
+      jq -c > packages.json
 
     # Arbitrary number. The index has ~115k packages as of April 2024.
     if [ $(jq -r '.packages | length' < packages.json) -lt 100000 ]; then
diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
index 04f5f42cdfaa..ff8a59e5bb66 100644
--- a/pkgs/top-level/packages-info.nix
+++ b/pkgs/top-level/packages-info.nix
@@ -1,10 +1,29 @@
 {
   trace ? false,
+  supportedSystems,
 }:
 
 let
-  pkgs = import ../.. { config = import ./packages-config.nix; };
+  pkgsSystems =
+    if builtins.all (v: v != builtins.currentSystem) supportedSystems then
+      supportedSystems ++ [ builtins.currentSystem ]
+    else
+      supportedSystems;
+
+  pkgsByArch = builtins.listToAttrs (
+    map (system: {
+      name = system;
+      value = import ../.. {
+        inherit system;
+        config = import ./packages-config.nix;
+      };
+    }) pkgsSystems
+  );
+
+  pkgs = pkgsByArch.${builtins.currentSystem};
+
   inherit (pkgs) lib;
+
   generateInfo =
     path: value:
     let
@@ -23,10 +42,42 @@ let
                   system
                   ;
                 ${if value ? "outputs" then "outputs" else null} = lib.listToAttrs (
-                  lib.map (x: {
-                    name = x;
-                    value = null;
-                  }) value.outputs
+                  lib.map (
+                    x:
+                    let
+                      platforms = lib.intersectLists (value.meta.hydraPlatforms
+                        or (lib.subtractLists (value.meta.badPlatforms or [ ]) (value.meta.platforms or supportedSystems))
+                      ) supportedSystems;
+
+                      outPaths = lib.listToAttrs (
+                        lib.map (
+                          platform:
+                          let
+                            drvForPlatform =
+                              if lib.hasAttrByPath path pkgsByArch.${platform} then
+                                lib.getAttrFromPath path pkgsByArch.${platform}
+                              else
+                                null;
+                            outPath =
+                              if builtins.isAttrs drvForPlatform && drvForPlatform ? ${x}.outPath then
+                                builtins.unsafeDiscardStringContext drvForPlatform.${x}.outPath
+                              else
+                                null;
+                            eval = builtins.tryEval outPath;
+                          in
+                          {
+                            name = platform;
+                            value = if eval.success then eval.value else null;
+                          }
+                        ) platforms
+                      );
+                    in
+                    {
+                      name = x;
+                      value = (builtins.tryEval outPaths).value or null;
+                      # value = null;
+                    }
+                  ) value.outputs
                 );
                 # TODO: Remove the following two fallbacks when all packages have been fixed.
                 # Note: pname and version are *required* by repology, so do not change to
diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index e7b89beed282..2a4dd02a2d4c 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -42,7 +42,7 @@ in
 {
 
   tarball = import ./make-tarball.nix {
-    inherit nixpkgs;
+    inherit nixpkgs supportedSystems;
     officialRelease = false;
   };
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 2d0c24ba761b..abe296568f7e 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -101,6 +101,7 @@ let
         pkgs
         nixpkgs
         officialRelease
+        supportedSystems
         ;
     };
 
