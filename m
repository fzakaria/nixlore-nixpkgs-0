From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] haskell.compiler.ghc982: drop
Date: Sat, 06 Sep 2025 12:41:15 +0000
Message-ID: <440659.patch.d5e27faf8e25@nixpkgs.nixlore.dev>
In-Reply-To: <440659@nixpkgs.nixlore.dev>
References: <440659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440659/commits/d5e27faf8e25ef5b0bed36b9b473f849b8f36322
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest 9.8.x minor release is 9.8.4, which is also in Stackage 23.28.

Thus, dropping according to the GHC Deprecation Policy.

(cherry picked from commit 1874b16d387f9009b1ff28d9123b3ad74dcff669)
---
 pkgs/development/compilers/ghc/9.8.2.nix      |  4 ----
 .../compilers/ghc/common-hadrian.nix          | 10 --------
 .../hadrian-9.8.1-allow-Cabal-3.10.patch      | 13 -----------
 pkgs/top-level/haskell-packages.nix           | 23 -------------------
 pkgs/top-level/release-haskell.nix            |  1 -
 5 files changed, 51 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.8.2.nix
 delete mode 100644 pkgs/development/tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch

diff --git a/pkgs/development/compilers/ghc/9.8.2.nix b/pkgs/development/compilers/ghc/9.8.2.nix
deleted file mode 100644
index da29023b2bfa..000000000000
--- a/pkgs/development/compilers/ghc/9.8.2.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.8.2";
-  sha256 = "4vt6fddGEjfSLoNlqD7dnhp30uFdBF85RTloRah3gck=";
-}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 2702953158b9..0cb9ea8b866e 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -274,16 +274,6 @@
             ../../tools/haskell/hadrian/disable-hyperlinked-source-extra-args.patch
         )
       ]
-      # Incorrect bounds on Cabal in hadrian
-      # https://gitlab.haskell.org/ghc/ghc/-/issues/24100
-      ++
-        lib.optionals
-          (lib.elem version [
-            "9.8.2"
-          ])
-          [
-            ../../tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch
-          ]
       ++ lib.optionals (lib.versionAtLeast version "9.8" && lib.versionOlder version "9.12") [
         (fetchpatch {
           name = "enable-ignore-build-platform-mismatch.patch";
diff --git a/pkgs/development/tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch b/pkgs/development/tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch
deleted file mode 100644
index eccf1a987d06..000000000000
--- a/pkgs/development/tools/haskell/hadrian/hadrian-9.8.1-allow-Cabal-3.10.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/hadrian.cabal b/hadrian.cabal
-index 70fded11aa..3893537f05 100644
---- a/hadrian/hadrian.cabal
-+++ b/hadrian/hadrian.cabal
-@@ -150,7 +150,7 @@ executable hadrian
-                        , TypeOperators
-     other-extensions:    MultiParamTypeClasses
-                        , TypeFamilies
--    build-depends:       Cabal                >= 3.2     && < 3.9
-+    build-depends:       Cabal                >= 3.2     && < 3.11
-                        , base                 >= 4.11    && < 5
-                        , bytestring           >= 0.10    && < 0.13
-                        , containers           >= 0.5     && < 0.7
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index daf5d2d8a631..c3a48c1e3b99 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -215,24 +215,6 @@ in
         llvmPackages = pkgs.llvmPackages_15;
       };
       ghc96 = compiler.ghc967;
-      ghc982 = callPackage ../development/compilers/ghc/9.8.2.nix {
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
       ghc983 = callPackage ../development/compilers/ghc/9.8.3.nix {
         bootPkgs =
           # For GHC 9.6 no armv7l bindists are available.
@@ -487,11 +469,6 @@ in
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.6.x.nix { };
       };
       ghc96 = packages.ghc967;
-      ghc982 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc982;
-        ghc = bh.compiler.ghc982;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
-      };
       ghc983 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc983;
         ghc = bh.compiler.ghc983;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 269e2c18d16f..2ff55cefb8a2 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -69,7 +69,6 @@ let
     ghc948
     ghc963
     ghc967
-    ghc982
     ghc983
     ghc984
     ghc9101
