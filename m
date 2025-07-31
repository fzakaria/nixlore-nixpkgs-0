From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] haskellPackages.extensions: make 0.1.0.2 the default version
Date: Thu, 31 Jul 2025 10:48:20 +0000
Message-ID: <429810.patch.2f420c432036@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/2f420c4320360cc5a610487c5891b9d60b5301df
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 11 +++-
 .../configuration-ghc-9.10.x.nix              |  2 -
 .../configuration-hackage2nix/main.yaml       |  3 +-
 .../haskell-modules/hackage-packages.nix      | 63 -------------------
 4 files changed, 9 insertions(+), 70 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bd4769b9b218..be1735331bc2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -230,12 +230,17 @@ with haskellLib;
     ];
   }) super.cabal-cargs;
 
-  # Extensions wants the latest version of Cabal for its list of Haskell
+  # Extensions wants a specific version of Cabal for its list of Haskell
   # language extensions.
-  # 2025-02-10: jailbreak to allow hspec-hedgehog 0.3.0.0 and hedgehog 1.5
   extensions = doJailbreak (
     super.extensions.override {
-      Cabal = if versionOlder self.ghc.version "9.6" then self.Cabal_3_10_3_0 else null; # use GHC bundled version
+      Cabal =
+        if versionOlder self.ghc.version "9.10" then
+          self.Cabal_3_12_1_0
+        else
+          # use GHC bundled version
+          # N.B. for GHC >= 9.12, extensions needs to be upgraded
+          null;
     }
   );
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 5764690305a8..c62d49e3ab19 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -72,8 +72,6 @@ in
 
   # Upgrade to accommodate new core library versions, where the authors have
   # already made the relevant changes.
-  # 2025-04-09: jailbreak to allow hedgehog >= 1.5, hspec-hedgehog >=0.2
-  extensions = doJailbreak (doDistribute self.extensions_0_1_0_2);
   fourmolu = doDistribute self.fourmolu_0_16_0_0;
   # https://github.com/digital-asset/ghc-lib/issues/600
   ghc-lib = doDistribute self.ghc-lib_9_10_2_20250515;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d89bc02e34f1..6e7fd31f8329 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -28,7 +28,7 @@ default-package-overrides:
   - chs-cabal == 0.1.1.2 # matches Cabal 3.12 (GHC 9.10)
   # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
   - diagrams-input < 0.1.4
-  - extensions < 0.1.0.2 # Incompatible with Cabal < 3.12, the newest extensions version is only needed on ghc 9.10
+  - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
   # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
   - ghc-bignum == 1.0
   # 2025-07-26: HLS doesn't support hiedb >= 0.7 yet
@@ -63,7 +63,6 @@ extra-packages:
   - Cabal-syntax == 3.12.*
   - Cabal-syntax == 3.14.*
   - Cabal-syntax == 3.16.*              # version required for cabal-install and other packages
-  - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
   - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
   - fourmolu == 0.16.0.0                # 2025-01-27: for ghc 9.10 compat
   - fsnotify < 0.4                      # 2024-04-22: required by spago-0.21
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 43690b8a718a..626f9a6cc8fc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -223461,68 +223461,6 @@ self: {
   ) { };
 
   "extensions" = callPackage (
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
-      version = "0.1.0.1";
-      sha256 = "1rf6jhmms6ll7mn9rh81amzb7nd4zjqcnxdzivw50dxcrcfmdiq2";
-      revision = "1";
-      editedCabalFile = "1ixf5bpxy840zdlg3gsl3whzii03fc5j16i591pakprsvprp04hk";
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
-      license = lib.licenses.mpl20;
-      mainProgram = "extensions";
-    }
-  ) { };
-
-  "extensions_0_1_0_2" = callPackage (
     {
       mkDerivation,
       base,
@@ -223580,7 +223518,6 @@ self: {
       ];
       description = "Parse Haskell Language Extensions";
       license = lib.licenses.mpl20;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "extensions";
     }
   ) { };
