From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hooky: Address feedback
Date: Sat, 21 Nov 2026 00:32:12 +0000
Message-ID: <591097.patch.e22a8d04d728@nixpkgs.nixlore.dev>
In-Reply-To: <591097@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097/commits/e22a8d04d72819a52d8d49ae504626487ae9850d
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix  | 17 +++++++++--------
 pkgs/top-level/release-haskell.nix |  1 +
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index a1cef4252d5d..1c2fc5c6d1dd 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -1,14 +1,11 @@
 {
   lib,
   haskell,
+  haskellPackages,
   fetchFromGitHub,
 }:
 
 let
-  # Explicitly pin hooky to use a fixed GHC version.
-  # Must match the GHC version in stack.yaml
-  haskellPackages = haskell.packages.ghc912;
-
   # TODO: Remove when hackage2nix is regenerated and `haskellPackages`
   # contains `hooky`
   hookyDrv =
@@ -77,9 +74,13 @@ let
       mainProgram = "hooky";
     };
 
-  haskellPackagesForHooky = haskellPackages.extend (
-    final: prev: {
+  haskellPackagesForHooky = haskellPackages.override {
+    overrides = final: prev: {
       hooky = final.callPackage hookyDrv { };
+
+      # Contains a bug fix that is easily triggerable by hooky. Could be used
+      # by other packages too, but kept local to hooky until it's merged
+      # upstream.
       concurrent-output =
         let
           rev = "a40a4d16e7836b56a682779c1ac6882739ba6a9b";
@@ -93,8 +94,8 @@ let
             hash = "sha256-tom9+n6VYTzhf4XlIsUlgZz4yfa8Pe45oSiiwEevrsI=";
           };
         } prev.concurrent-output;
-    }
-  );
+    };
+  };
 in
 
 haskell.lib.compose.justStaticExecutables haskellPackagesForHooky.hooky
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 83096bc16cd0..882f758e1e51 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -282,6 +282,7 @@ let
         hledger-ui
         hledger-web
         hlint
+        hooky
         hpack
         hscolour
         hugs
