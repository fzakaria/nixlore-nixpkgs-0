From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] haskellPackages.extensions: default to GHC 9.12 compatible version
Date: Sun, 17 May 2026 14:04:08 +0000
Message-ID: <521260.patch.667abdf0a6f7@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/667abdf0a6f74ec7226b608d8ef7f7515f17e286
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  7 +--
 .../configuration-ghc-9.12.x.nix              |  6 --
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 63 -------------------
 4 files changed, 3 insertions(+), 74 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bd02024fa281..6c2d0d449814 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -185,12 +185,11 @@ with haskellLib;
   # language extensions.
   extensions = doJailbreak (
     super.extensions.override {
-      Cabal =
-        if versionOlder self.ghc.version "9.10" then
-          self.Cabal_3_12_1_0
+      Cabal-syntax =
+        if versionOlder self.ghc.version "9.12" then
+          self.Cabal-syntax_3_14_2_0
         else
           # use GHC bundled version
-          # N.B. for GHC >= 9.12, extensions needs to be upgraded
           null;
     }
   );
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 6c66313617f8..a1a781b5fb4c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -68,12 +68,6 @@ with haskellLib;
   xhtml = null;
   Win32 = null;
 
-  #
-  # Hand pick versions that are compatible with ghc 9.12 and base 4.21
-  #
-
-  extensions = doDistribute self.extensions_0_1_1_0;
-
   #
   # Jailbreaks
   #
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 428ba754b74c..f9d16b3036fb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -29,7 +29,6 @@ default-package-overrides:
   - clash-lib-hedgehog < 1.9 # needs to match clash-lib from Stackage
   # 2025-12-26: Needs to match egison-pattern-src from Stackage LTS
   - egison-pattern-src-th-mode < 0.2.2
-  - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
   # 2026-06-29: needs to match futhark-0.26.3
   - futhark-manifest == 1.8.0.0
   # 2026-01-30: Needs to match hasql from Stackage LTS 24
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 489463d4b8c5..a7df8a22d5fd 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -233120,68 +233120,6 @@ self: {
   ) { };
 
   extensions = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      Cabal,
-      colourista,
-      containers,
-      directory,
-      filepath,
-      ghc-boot-th,
-      hedgehog,
-      hspec,
-      hspec-hedgehog,
-      optparse-applicative,
-      parsec,
-      text,
-    }:
-    mkDerivation {
-      pname = "extensions";
-      version = "0.1.0.2";
-      sha256 = "1ra1qfrsc3icv6lgm06pgrhv77shwb8r7ci2whgnj3hs692ld7gd";
-      revision = "5";
-      editedCabalFile = "04plmhvz94p8dhy5qfykv5p2z9g25mqjrmcdyz6fj3x2p9pfrscd";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        base
-        bytestring
-        Cabal
-        containers
-        directory
-        filepath
-        ghc-boot-th
-        parsec
-        text
-      ];
-      executableHaskellDepends = [
-        base
-        colourista
-        containers
-        directory
-        filepath
-        optparse-applicative
-        text
-      ];
-      testHaskellDepends = [
-        base
-        bytestring
-        containers
-        ghc-boot-th
-        hedgehog
-        hspec
-        hspec-hedgehog
-        text
-      ];
-      description = "Parse Haskell Language Extensions";
-      license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
-      mainProgram = "extensions";
-    }
-  ) { };
-
-  extensions_0_1_1_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -233239,7 +233177,6 @@ self: {
       ];
       description = "Parse Haskell Language Extensions";
       license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "extensions";
     }
   ) { };
