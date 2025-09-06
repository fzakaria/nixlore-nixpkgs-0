From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] haskell.compiler.ghc964: drop
Date: Sat, 06 Sep 2025 12:41:11 +0000
Message-ID: <440659.patch.7b693d97aa4b@nixpkgs.nixlore.dev>
In-Reply-To: <440659@nixpkgs.nixlore.dev>
References: <440659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440659/commits/7b693d97aa4b2597f8e1f5aef7dde9aed9e18be4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest 9.6.x minor release is 9.6.7, which is also in Stackage 22.44.

Thus, dropping according to the GHC Deprecation Policy.

(cherry picked from commit 78f24837ced61196d7b18073b3bf1a7bbf14773f)
---
 pkgs/development/compilers/ghc/9.6.4.nix |  4 ----
 pkgs/top-level/haskell-packages.nix      | 23 -----------------------
 pkgs/top-level/release-haskell.nix       |  1 -
 3 files changed, 28 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.6.4.nix

diff --git a/pkgs/development/compilers/ghc/9.6.4.nix b/pkgs/development/compilers/ghc/9.6.4.nix
deleted file mode 100644
index 40a2261180e2..000000000000
--- a/pkgs/development/compilers/ghc/9.6.4.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.6.4";
-  sha256 = "10bf25b8b07174fdd9868b5c0c56c17c0ef1edcb6247b4b864be933651bfd4c0";
-}
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 0193d81cca4c..20127feb9f89 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -196,24 +196,6 @@ in
         buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
         llvmPackages = pkgs.llvmPackages_15;
       };
-      ghc964 = callPackage ../development/compilers/ghc/9.6.4.nix {
-        bootPkgs =
-          # For GHC 9.2 no armv7l bindists are available.
-          if stdenv.buildPlatform.isAarch32 then
-            bb.packages.ghc928
-          else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
-            bb.packages.ghc928
-          else
-            bb.packages.ghc924Binary;
-        inherit (buildPackages.python3Packages) sphinx;
-        # Need to use apple's patched xattr until
-        # https://github.com/xattr/xattr/issues/44 and
-        # https://github.com/xattr/xattr/issues/55 are solved.
-        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-        # Support range >= 11 && < 16
-        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
-        llvmPackages = pkgs.llvmPackages_15;
-      };
       ghc965 = callPackage ../development/compilers/ghc/9.6.5.nix {
         bootPkgs =
           # For GHC 9.2 no armv7l bindists are available.
@@ -553,11 +535,6 @@ in
         ghc = bh.compiler.ghc963;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.6.x.nix { };
       };
-      ghc964 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc964;
-        ghc = bh.compiler.ghc964;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.6.x.nix { };
-      };
       ghc965 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc965;
         ghc = bh.compiler.ghc965;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index de24217db4c4..7224fa1ce1c4 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -68,7 +68,6 @@ let
     ghc928
     ghc948
     ghc963
-    ghc964
     ghc965
     ghc966
     ghc967
