From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] symlinkJoin: use `excludeDrvArgNames` for attr removal
Date: Tue, 10 Feb 2026 22:48:31 +0000
Message-ID: <489233.patch.31af889a59eb@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233/commits/31af889a59eb63e7f7d839ab41b71becea60d5e5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index ab372a692ec8..12f0482da90a 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -575,6 +575,14 @@ rec {
   symlinkJoin = lib.extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
 
+    excludeDrvArgNames = [
+      "name"
+      "postBuild"
+      "stripPrefix"
+      "paths"
+      "failOnMissing"
+    ];
+
     extendDrvArgs =
       finalAttrs:
       args_@{
@@ -608,26 +616,15 @@ rec {
             else
               f path
           ) paths;
-        drvArgs =
-          removeAttrs args_ [
-            "name"
-            "postBuild"
-            "stripPrefix"
-            "paths"
-            "failOnMissing"
-          ]
-          // {
-            inherit preferLocalBuild allowSubstitutes;
-            paths = mapPaths (path: "${path}${stripPrefix}") paths;
-          }; # pass the defaults
       in
       {
         enableParallelBuilding = true;
-        inherit name;
+        inherit name allowSubstitutes preferLocalBuild;
         passAsFile = [
           "buildCommand"
           "paths"
         ];
+        paths = mapPaths (path: "${path}${stripPrefix}") paths;
         buildCommand = ''
           mkdir -p $out
           for i in $(cat $pathsPath); do
@@ -638,14 +635,13 @@ rec {
           ${postBuild}
         '';
       }
-      // lib.optionalAttrs (!drvArgs ? meta) {
+      // lib.optionalAttrs (!args_ ? meta) {
         pos =
           let
-            args = builtins.attrNames drvArgs;
+            args = builtins.attrNames args_;
           in
-          if builtins.length args > 0 then builtins.unsafeGetAttrPos (builtins.head args) drvArgs else null;
-      }
-      // drvArgs;
+          if builtins.length args > 0 then builtins.unsafeGetAttrPos (builtins.head args) args_ else null;
+      };
   };
 
   # TODO: move linkFarm docs to the Nixpkgs manual
