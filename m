From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] haskell.compiler.ghc981: drop
Date: Sat, 06 Sep 2025 12:41:14 +0000
Message-ID: <440659.patch.4405a6a81cb9@nixpkgs.nixlore.dev>
In-Reply-To: <440659@nixpkgs.nixlore.dev>
References: <440659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440659/commits/4405a6a81cb939326ba277edef80e7b20531d514
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest 9.8.x minor release is 9.8.4, which is also in Stackage 23.28.

Thus, dropping according to the GHC Deprecation Policy.

(cherry picked from commit 50b634db21784896375bcdbd6fba8009772ed9c8)
---
 pkgs/development/compilers/ghc/9.8.1.nix      |  4 ----
 .../compilers/ghc/common-hadrian.nix          |  1 -
 pkgs/top-level/haskell-packages.nix           | 23 -------------------
 pkgs/top-level/release-haskell.nix            |  1 -
 4 files changed, 29 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.8.1.nix

diff --git a/pkgs/development/compilers/ghc/9.8.1.nix b/pkgs/development/compilers/ghc/9.8.1.nix
deleted file mode 100644
index eed5bd67f511..000000000000
--- a/pkgs/development/compilers/ghc/9.8.1.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.8.1";
-  sha256 = "b2f8ed6b7f733797a92436f4ff6e088a520913149c9a9be90465b40ad1f20751";
-}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 7d652f4f8111..2702953158b9 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -279,7 +279,6 @@
       ++
         lib.optionals
           (lib.elem version [
-            "9.8.1"
             "9.8.2"
           ])
           [
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 79db70d19005..daf5d2d8a631 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -215,24 +215,6 @@ in
         llvmPackages = pkgs.llvmPackages_15;
       };
       ghc96 = compiler.ghc967;
-      ghc981 = callPackage ../development/compilers/ghc/9.8.1.nix {
-        bootPkgs =
-          # For GHC 9.6 no armv7l bindists are available.
-          if stdenv.buildPlatform.isAarch32 then
-            bb.packages.ghc963
-          else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
-            bb.packages.ghc963
-          else
-            bb.packages.ghc963Binary;
-        inherit (buildPackages.python3Packages) sphinx;
-        # Need to use apple's patched xattr until
-        # https://github.com/xattr/xattr/issues/44 and
-        # https://github.com/xattr/xattr/issues/55 are solved.
-        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-        # Support range >= 11 && < 16
-        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
-        llvmPackages = pkgs.llvmPackages_15;
-      };
       ghc982 = callPackage ../development/compilers/ghc/9.8.2.nix {
         bootPkgs =
           # For GHC 9.6 no armv7l bindists are available.
@@ -505,11 +487,6 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.6.x.nix { };
       };
       ghc96 = packages.ghc967;
-      ghc981 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc981;
-        ghc = bh.compiler.ghc981;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
-      };
       ghc982 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc982;
         ghc = bh.compiler.ghc982;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 329f9b448386..269e2c18d16f 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -69,7 +69,6 @@ let
     ghc948
     ghc963
     ghc967
-    ghc981
     ghc982
     ghc983
     ghc984
