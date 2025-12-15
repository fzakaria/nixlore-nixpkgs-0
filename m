From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: move the haskell specific logic into haskell
Date: Mon, 15 Dec 2025 21:07:28 +0000
Message-ID: <471148.patch.0e9157dab4f4@nixpkgs.nixlore.dev>
In-Reply-To: <471148@nixpkgs.nixlore.dev>
References: <471148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471148/commits/0e9157dab4f4c7f801d372a80974b30a61ec1009
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/release.nix          | 18 ------------------
 2 files changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index be3b1b29e884..6a6032c5a888 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -242,6 +242,28 @@ in
   # Default overrides that are applied to all package sets.
   packageOverrides = self: super: { };
 
+  # Selected packages (HLS) for multiple Haskell compilers
+  # to rebuild the cache after a staging merge
+  _specialPackagesToBuildOnHydraDoNotUses =
+    pkgs.recurseIntoAttrsWith
+      {
+        eval = false;
+        search = false;
+      }
+      (
+        pkgs.lib.genAttrs'
+          [
+            "ghc96"
+            "ghc98"
+            "ghc910"
+            "ghc912"
+          ]
+          (name: {
+            name = "haskell-language-server-${name}";
+            value = pkgs.haskell.packages.${name}.haskell-language-server;
+          })
+      );
+
   # Always get compilers from `buildPackages`
   packages =
     let
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 17af0e9b09fe..ef25a95f3535 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -283,24 +283,6 @@ let
         if attrNamesOnly then id else release-lib.getPlatforms
       );
       packageJobs = packagePlatforms pkgs // {
-        # Build selected packages (HLS) for multiple Haskell compilers to rebuild
-        # the cache after a staging merge
-        haskell = packagePlatforms pkgs.haskell // {
-          packages =
-            genAttrs
-              [
-                "ghc96"
-                "ghc98"
-                "ghc910"
-                "ghc912"
-              ]
-              (compilerName: {
-                inherit (packagePlatforms pkgs.haskell.packages.${compilerName})
-                  haskell-language-server
-                  ;
-              });
-        };
-
         pkgsLLVM.stdenv = [
           "x86_64-linux"
           "aarch64-linux"
