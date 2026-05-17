From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] haskell.packages.ghc94.haskell-language-server: remove left-over deps
Date: Sun, 17 May 2026 14:04:18 +0000
Message-ID: <521260.patch.8597ae6ab7fc@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/8597ae6ab7fcc22960606e397baa6ffe5546212f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.4.x.nix               |   2 -
 .../configuration-hackage2nix/main.yaml       |   2 -
 .../haskell-modules/hackage-packages.nix      | 115 ------------------
 3 files changed, 119 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index dbe2b0a2a781..e2fb10171718 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -142,8 +142,6 @@ self: super: {
   # https://github.com/kowainik/relude/issues/436
   relude = dontCheck super.relude;
 
-  path = self.path_0_9_5;
-
   haskell-language-server =
     lib.throwIf pkgs.config.allowAliases
       "haskell-language-server has dropped support for ghc 9.4 in version 2.12.0.0, please use a newer ghc version or an older nixpkgs"
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index e89b8b63dc3f..2cc083deb5e3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -72,7 +72,6 @@ extra-packages:
   - Cabal == 3.12.*
   - Cabal == 3.14.*
   - Cabal == 3.16.*                     # version required for cabal-install and other packages
-  - cabal-add == 0.1                    # 2025-09-09: Only needed for hls 2.11 can be removed once we are past it.
   - cabal-install == 3.14.*             # 2026-07-26: required to match Cabal used when building HLS
   - cabal-install-solver == 3.14.*      # 2026-07-26: required to build cabal-install 3.14
   - Cabal-syntax == 3.6.*               # required for the GHC 9.0.2 package set
@@ -116,7 +115,6 @@ extra-packages:
   - network-run == 0.4.0                # 2024-10-20: for GHC 9.10/network == 3.1.*
   - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
-  - path == 0.9.5                       # 2025-09-21: Pin for hls on ghc 9.4
   - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
   - semaphore-compat == 1.0.*           # 2026-07-26: required to build cabal-install 3.14
   - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2506bf4e84c7..da3bd0a30445 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -126754,67 +126754,6 @@ self: {
     }
   ) { youProbablyWantCapitalCabal = null; };
 
-  cabal-add_0_1 = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      Cabal,
-      cabal-install-parsers,
-      Cabal-syntax,
-      containers,
-      Diff,
-      directory,
-      filepath,
-      mtl,
-      optparse-applicative,
-      process,
-      string-qq,
-      tasty,
-      temporary,
-    }:
-    mkDerivation {
-      pname = "cabal-add";
-      version = "0.1";
-      sha256 = "1szbi0z8yf98641rwnj856gcfsvvflxwrfxraxy6rl60m7i0mab1";
-      revision = "3";
-      editedCabalFile = "0siv5ajqxcbs9c0ky94p5qk51w6cgf1zyc3rckxvlc25f4kygw4v";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        base
-        bytestring
-        Cabal
-        Cabal-syntax
-        containers
-        mtl
-      ];
-      executableHaskellDepends = [
-        base
-        bytestring
-        Cabal
-        cabal-install-parsers
-        directory
-        filepath
-        optparse-applicative
-        process
-      ];
-      testHaskellDepends = [
-        base
-        Diff
-        directory
-        process
-        string-qq
-        tasty
-        temporary
-      ];
-      description = "Extend Cabal build-depends from the command line";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      mainProgram = "cabal-add";
-    }
-  ) { };
-
   cabal-add = callPackage (
     {
       mkDerivation,
@@ -530710,60 +530649,6 @@ self: {
     }
   ) { };
 
-  path_0_9_5 = callPackage (
-    {
-      mkDerivation,
-      aeson,
-      base,
-      bytestring,
-      deepseq,
-      exceptions,
-      filepath,
-      genvalidity,
-      genvalidity-hspec,
-      genvalidity-property,
-      hashable,
-      hspec,
-      mtl,
-      QuickCheck,
-      template-haskell,
-      text,
-      validity,
-    }:
-    mkDerivation {
-      pname = "path";
-      version = "0.9.5";
-      sha256 = "0cy4vilmhzhi5nfh4v2kyvizhjzjpjib3bvgm1sgmvjzj40dfgrd";
-      libraryHaskellDepends = [
-        aeson
-        base
-        deepseq
-        exceptions
-        filepath
-        hashable
-        template-haskell
-        text
-      ];
-      testHaskellDepends = [
-        aeson
-        base
-        bytestring
-        filepath
-        genvalidity
-        genvalidity-hspec
-        genvalidity-property
-        hspec
-        mtl
-        QuickCheck
-        template-haskell
-        validity
-      ];
-      description = "Support for well-typed paths";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   path = callPackage (
     {
       mkDerivation,
