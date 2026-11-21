From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hooky: Prepare for fetching hooky from Hackage
Date: Sat, 21 Nov 2026 00:32:10 +0000
Message-ID: <591097.patch.875dc040a23e@nixpkgs.nixlore.dev>
In-Reply-To: <591097@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097/commits/875dc040a23ee35173ec45317fd78a7f13fe7417
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix             | 44 ++++++++++++-------
 .../configuration-hackage2nix/main.yaml       |  2 +
 2 files changed, 30 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index ac8b5cf9ab06..55cfadbdb255 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -5,21 +5,13 @@
 }:
 
 let
-  # Remove when haskellPackages is on GHC 9.12
+  # Explicitly pin hooky to use a fixed GHC version.
+  # Must match the GHC version in stack.yaml
   haskellPackages = haskell.packages.ghc912;
 
-  concurrent-output-fork = haskellPackages.concurrent-output.overrideAttrs (_: {
-    src = fetchFromGitHub {
-      owner = "brandonchinn178";
-      repo = "concurrent-output";
-      rev = "a40a4d16e7836b56a682779c1ac6882739ba6a9b";
-      hash = "sha256-tom9+n6VYTzhf4XlIsUlgZz4yfa8Pe45oSiiwEevrsI=";
-    };
-  });
-in
-
-haskell.lib.compose.justStaticExecutables (
-  haskellPackages.callPackage (
+  # TODO: Remove when hackage2nix is regenerated and `haskellPackages`
+  # contains `hooky`
+  hookyDrv =
     { mkDerivation }:
     mkDerivation {
       pname = "hooky";
@@ -38,7 +30,7 @@ haskell.lib.compose.justStaticExecutables (
         base
         ansi-terminal
         bytestring
-        concurrent-output-fork
+        concurrent-output
         containers
         deepseq
         directory
@@ -81,6 +73,26 @@ haskell.lib.compose.justStaticExecutables (
       maintainers = with lib.maintainers; [ brandonchinn178 ];
       license = lib.licenses.bsd3;
       mainProgram = "hooky";
+    };
+
+  haskellPackagesForHooky = haskellPackages.extend (
+    final: prev: {
+      hooky = final.callPackage hookyDrv { };
+      concurrent-output =
+        let
+          rev = "a40a4d16e7836b56a682779c1ac6882739ba6a9b";
+        in
+        haskell.lib.compose.overrideSrc {
+          version = "${prev.concurrent-output.version}-fork-${rev}";
+          src = fetchFromGitHub {
+            owner = "brandonchinn178";
+            repo = "concurrent-output";
+            inherit rev;
+            hash = "sha256-tom9+n6VYTzhf4XlIsUlgZz4yfa8Pe45oSiiwEevrsI=";
+          };
+        } prev.concurrent-output;
     }
-  ) { }
-)
+  );
+in
+
+haskell.lib.compose.justStaticExecutables haskellPackagesForHooky.hooky
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 072e9eb8da1e..c1ae5e7c0e0c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -181,6 +181,8 @@ package-maintainers:
     - nvfetcher
     - arch-web
     - uusi
+  brandonchinn178:
+    - hooky
   cdepillabout:
     - termonad
   centromere:
