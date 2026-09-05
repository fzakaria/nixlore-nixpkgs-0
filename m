From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] haskellPackages: remove obsolete extra-packages
Date: Sat, 05 Sep 2026 16:27:46 +0000
Message-ID: <560252.patch.c7456156719b@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/c7456156719bfd97997bdf9f542c7ae27431693e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not referenced anymore.
---
 .../configuration-hackage2nix/main.yaml       |   8 -
 .../haskell-modules/configuration-nix.nix     |  15 -
 .../haskell-modules/hackage-packages.nix      | 599 ------------------
 3 files changed, 622 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index ff4441663d4f..9e4197b988f0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -53,8 +53,6 @@ default-package-overrides:
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
 extra-packages:
-  - ansi-wl-pprint >= 0.6 && < 0.7      # 2025-07-07: used by gren <= 0.5.4
-  - attoparsec == 0.13.*                # 2022-02-23: Needed to compile elm for now
   - Cabal == 3.10.*
   - Cabal == 3.12.*
   - Cabal == 3.14.*
@@ -68,7 +66,6 @@ extra-packages:
   - Cabal-syntax == 3.14.*
   - Cabal-syntax == 3.16.*              # version required for cabal-install and other packages
   - extensions == 0.1.0.1               # 2025-09-21: needed for Cabal 3.10 (fourmolo/ormolu with ghc 9.8)
-  - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
   - fourmolu == 0.15.0.0                # 2025-09-21: for ghc-lib-parser 9.8 compat
   - fuzzyset == 0.2.4                   # 2023-12-20: Needed for building postgrest > 10
   - ghc-exactprint == 1.6.*             # 2023-03-30: needed for GHC == 9.4
@@ -96,19 +93,14 @@ extra-packages:
   - hasql-transaction < 1.1.1           # 2025-01-19: Needed for building postgrest
   - hlint == 3.6.*                      # 2025-04-14: needed for hls with ghc-lib-parser 9.6
   - hlint == 3.8.*                      # 2025-09-21: needed for hls with ghc-lib-parser 9.8
-  - hpack == 0.39.1                     # 2026-03-15: to match upstream stack-3.9.3
   - insert-ordered-containers < 0.3     # 2026-05-25: Needed for building postgrest
   - language-javascript == 0.7.0.0      # required by purescript
   - lawful-conversions < 0.2            # 2026-05-25: Needed for building postgrest
-  - network-run == 0.4.0                # 2024-10-20: for GHC 9.10/network == 3.1.*
-  - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
   - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
   - semaphore-compat == 1.0.*           # 2026-07-26: required to build cabal-install 3.14
-  - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
   - ShellCheck == 0.10.0                # 2026-05-30: pinned by haskell-ci
   - simple-get-opt < 0.5                # 2025-05-01: for crux-0.7.2
-  - stylish-haskell == 0.14.5.0         # 2025-04-14: needed for hls with ghc-lib 9.6
   - stylish-haskell == 0.14.6.0         # 2025-09-21: needed for hls with ghc-lib 9.8
   - stylish-haskell == 0.15.0.1         # 2025-04-14: needed for hls with ghc-lib 9.10
   - swagger2 < 2.9                      # 2026-05-25: Needed for building postgrest
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e9719c02d712..86eee99695e1 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -628,17 +628,6 @@ builtins.intersectAttrs super {
     '';
   }) super.cryptol;
 
-  # Some test cases require network access
-  hpack_0_39_1 = doDistribute (
-    overrideCabal (drv: {
-      testFlags = drv.testFlags or [ ] ++ [
-        "--skip=/EndToEnd/hpack/defaults/fails if defaults don't exist/"
-        "--skip=/Hpack.Defaults/ensureFile/downloads file if missing/"
-        "--skip=/Hpack.Defaults/ensureFile/with 404/does not create any files/"
-      ];
-    }) super.hpack_0_39_1
-  );
-
   # Tries accessing the GitHub API
   github-app-token = dontCheck super.github-app-token;
 
@@ -2002,9 +1991,6 @@ builtins.intersectAttrs super {
       builtins.mapAttrs (_: fourmoluTestFix) super
     )
     fourmolu
-    fourmolu_0_14_0_0
-    fourmolu_0_16_0_0
-    fourmolu_0_18_0_0
     ;
 
   # Test suite needs to execute 'disco' binary
@@ -2322,7 +2308,6 @@ builtins.intersectAttrs super {
       })
     ) super)
     hpack
-    hpack_0_38_1
     ;
 
   doctest = overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 631e857c3913..779d6d08b929 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -78495,30 +78495,6 @@ self: {
     }
   ) { };
 
-  ansi-wl-pprint_0_6_9 = callPackage (
-    {
-      mkDerivation,
-      ansi-terminal,
-      base,
-    }:
-    mkDerivation {
-      pname = "ansi-wl-pprint";
-      version = "0.6.9";
-      sha256 = "1b2fg8px98dzbaqyns10kvs8kn6cl1hdq5wb9saz40izrpkyicm7";
-      revision = "4";
-      editedCabalFile = "04ljsk64bzwsczh0zc5w3r98qr1zlzbwwm2xb6nk9vradv4pnwzv";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        ansi-terminal
-        base
-      ];
-      description = "The Wadler/Leijen Pretty Printer for colored ANSI terminal output";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   ansi-wl-pprint = callPackage (
     {
       mkDerivation,
@@ -90821,87 +90797,6 @@ self: {
     }
   ) { };
 
-  attoparsec_0_13_2_5 = callPackage (
-    {
-      mkDerivation,
-      array,
-      base,
-      bytestring,
-      case-insensitive,
-      containers,
-      criterion,
-      deepseq,
-      directory,
-      filepath,
-      ghc-prim,
-      http-types,
-      parsec,
-      QuickCheck,
-      quickcheck-unicode,
-      scientific,
-      tasty,
-      tasty-quickcheck,
-      text,
-      transformers,
-      unordered-containers,
-      vector,
-    }:
-    mkDerivation {
-      pname = "attoparsec";
-      version = "0.13.2.5";
-      sha256 = "0vv88m5m7ynjrg114psp4j4s69f1a5va3bvn293vymqrma7g7q11";
-      revision = "2";
-      editedCabalFile = "1syz7hf2h8c8vwqniymblnyciwqh4hvflfp1h0ywg7ad8q4gqr0v";
-      libraryHaskellDepends = [
-        array
-        base
-        bytestring
-        containers
-        deepseq
-        ghc-prim
-        scientific
-        text
-        transformers
-      ];
-      testHaskellDepends = [
-        array
-        base
-        bytestring
-        deepseq
-        QuickCheck
-        quickcheck-unicode
-        scientific
-        tasty
-        tasty-quickcheck
-        text
-        transformers
-        vector
-      ];
-      benchmarkHaskellDepends = [
-        array
-        base
-        bytestring
-        case-insensitive
-        containers
-        criterion
-        deepseq
-        directory
-        filepath
-        ghc-prim
-        http-types
-        parsec
-        scientific
-        text
-        transformers
-        unordered-containers
-        vector
-      ];
-      description = "Fast combinator parsing for bytestrings and text";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   attoparsec = callPackage (
     {
       mkDerivation,
@@ -249565,112 +249460,6 @@ self: {
     }
   ) { };
 
-  fourmolu_0_14_0_0 = callPackage (
-    {
-      mkDerivation,
-      aeson,
-      ansi-terminal,
-      array,
-      base,
-      binary,
-      bytestring,
-      Cabal-syntax,
-      containers,
-      deepseq,
-      Diff,
-      directory,
-      file-embed,
-      filepath,
-      ghc-lib-parser,
-      hspec,
-      hspec-discover,
-      hspec-megaparsec,
-      megaparsec,
-      MemoTrie,
-      mtl,
-      optparse-applicative,
-      path,
-      path-io,
-      pretty,
-      process,
-      QuickCheck,
-      scientific,
-      syb,
-      temporary,
-      text,
-      th-env,
-      yaml,
-    }:
-    mkDerivation {
-      pname = "fourmolu";
-      version = "0.14.0.0";
-      sha256 = "1mnszw3lak3vmjcgp40xskjmzd526rw5rs06mnix2fahz8nkrrys";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        aeson
-        ansi-terminal
-        array
-        base
-        binary
-        bytestring
-        Cabal-syntax
-        containers
-        deepseq
-        Diff
-        directory
-        file-embed
-        filepath
-        ghc-lib-parser
-        megaparsec
-        MemoTrie
-        mtl
-        scientific
-        syb
-        text
-        yaml
-      ];
-      executableHaskellDepends = [
-        base
-        Cabal-syntax
-        containers
-        directory
-        filepath
-        ghc-lib-parser
-        optparse-applicative
-        text
-        th-env
-        yaml
-      ];
-      testHaskellDepends = [
-        base
-        bytestring
-        Cabal-syntax
-        containers
-        Diff
-        directory
-        filepath
-        ghc-lib-parser
-        hspec
-        hspec-megaparsec
-        megaparsec
-        path
-        path-io
-        pretty
-        process
-        QuickCheck
-        temporary
-        text
-        yaml
-      ];
-      testToolDepends = [ hspec-discover ];
-      description = "A formatter for Haskell source code";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      mainProgram = "fourmolu";
-    }
-  ) { };
-
   fourmolu_0_15_0_0 = callPackage (
     {
       mkDerivation,
@@ -353994,141 +353783,6 @@ self: {
     }
   ) { };
 
-  hpack_0_39_1 = callPackage (
-    {
-      mkDerivation,
-      aeson,
-      base,
-      bifunctors,
-      bytestring,
-      Cabal,
-      containers,
-      crypton,
-      deepseq,
-      directory,
-      filepath,
-      Glob,
-      hspec,
-      hspec-discover,
-      http-client,
-      http-client-tls,
-      http-types,
-      HUnit,
-      infer-license,
-      interpolate,
-      mockery,
-      mtl,
-      pretty,
-      QuickCheck,
-      scientific,
-      template-haskell,
-      temporary,
-      text,
-      transformers,
-      unordered-containers,
-      vcr,
-      vector,
-      yaml,
-    }:
-    mkDerivation {
-      pname = "hpack";
-      version = "0.39.1";
-      sha256 = "1brb4cw8746djnaisc6qjsphdylbyc8z7ym9hzzpxqqj0frx9hlr";
-      revision = "1";
-      editedCabalFile = "1z7qrcfimfjannf1s89p8ff4ri34b2ycmrd63cvqla2x3rbbq2q2";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        aeson
-        base
-        bifunctors
-        bytestring
-        Cabal
-        containers
-        crypton
-        deepseq
-        directory
-        filepath
-        Glob
-        http-client
-        http-client-tls
-        http-types
-        infer-license
-        mtl
-        pretty
-        scientific
-        text
-        transformers
-        unordered-containers
-        vector
-        yaml
-      ];
-      executableHaskellDepends = [
-        aeson
-        base
-        bifunctors
-        bytestring
-        Cabal
-        containers
-        crypton
-        deepseq
-        directory
-        filepath
-        Glob
-        http-client
-        http-client-tls
-        http-types
-        infer-license
-        mtl
-        pretty
-        scientific
-        text
-        transformers
-        unordered-containers
-        vector
-        yaml
-      ];
-      testHaskellDepends = [
-        aeson
-        base
-        bifunctors
-        bytestring
-        Cabal
-        containers
-        crypton
-        deepseq
-        directory
-        filepath
-        Glob
-        hspec
-        http-client
-        http-client-tls
-        http-types
-        HUnit
-        infer-license
-        interpolate
-        mockery
-        mtl
-        pretty
-        QuickCheck
-        scientific
-        template-haskell
-        temporary
-        text
-        transformers
-        unordered-containers
-        vcr
-        vector
-        yaml
-      ];
-      testToolDepends = [ hspec-discover ];
-      description = "A modern format for Haskell packages";
-      license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      mainProgram = "hpack";
-    }
-  ) { };
-
   hpack = callPackage (
     {
       mkDerivation,
@@ -497550,30 +497204,6 @@ self: {
     }
   ) { };
 
-  network-run_0_4_0 = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      network,
-      time-manager,
-    }:
-    mkDerivation {
-      pname = "network-run";
-      version = "0.4.0";
-      sha256 = "07ndlpmsbzhd8sfk8rv1xm543g7v111rilysb9fl0llgzas8hra8";
-      libraryHaskellDepends = [
-        base
-        bytestring
-        network
-        time-manager
-      ];
-      description = "Simple network runner library";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   network-run = callPackage (
     {
       mkDerivation,
@@ -518981,98 +518611,6 @@ self: {
     }
   ) { };
 
-  ormolu_0_7_2_0 = callPackage (
-    {
-      mkDerivation,
-      ansi-terminal,
-      array,
-      base,
-      binary,
-      bytestring,
-      Cabal-syntax,
-      containers,
-      deepseq,
-      Diff,
-      directory,
-      file-embed,
-      filepath,
-      ghc-lib-parser,
-      hspec,
-      hspec-discover,
-      hspec-megaparsec,
-      megaparsec,
-      MemoTrie,
-      mtl,
-      optparse-applicative,
-      path,
-      path-io,
-      QuickCheck,
-      syb,
-      temporary,
-      text,
-      th-env,
-    }:
-    mkDerivation {
-      pname = "ormolu";
-      version = "0.7.2.0";
-      sha256 = "1nbgm12fif9yzmkrbsqsgfsbgbgdkc5xnhwp5dy35zpgbyx9bz81";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        ansi-terminal
-        array
-        base
-        binary
-        bytestring
-        Cabal-syntax
-        containers
-        deepseq
-        Diff
-        directory
-        file-embed
-        filepath
-        ghc-lib-parser
-        megaparsec
-        MemoTrie
-        mtl
-        syb
-        text
-      ];
-      executableHaskellDepends = [
-        base
-        Cabal-syntax
-        containers
-        directory
-        filepath
-        ghc-lib-parser
-        optparse-applicative
-        text
-        th-env
-      ];
-      testHaskellDepends = [
-        base
-        Cabal-syntax
-        containers
-        directory
-        filepath
-        ghc-lib-parser
-        hspec
-        hspec-megaparsec
-        megaparsec
-        path
-        path-io
-        QuickCheck
-        temporary
-        text
-      ];
-      testToolDepends = [ hspec-discover ];
-      description = "A formatter for Haskell source code";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      mainProgram = "ormolu";
-    }
-  ) { };
-
   ormolu_0_7_4_0 = callPackage (
     {
       mkDerivation,
@@ -634731,42 +634269,6 @@ self: {
     }
   ) { };
 
-  shake-cabal_0_2_2_2 = callPackage (
-    {
-      mkDerivation,
-      base,
-      binary,
-      Cabal,
-      composition-prelude,
-      deepseq,
-      directory,
-      filepath,
-      hashable,
-      shake,
-    }:
-    mkDerivation {
-      pname = "shake-cabal";
-      version = "0.2.2.2";
-      sha256 = "1z1l4mah7nmpa6ycx9f5ynr9rn24irs1w44nq1j3ck25b408g460";
-      revision = "1";
-      editedCabalFile = "0r2b00d0r2i73sw4h5sksdck70924k0485ayai22n3ybdj8h6xwx";
-      libraryHaskellDepends = [
-        base
-        binary
-        Cabal
-        composition-prelude
-        deepseq
-        directory
-        filepath
-        hashable
-        shake
-      ];
-      description = "Shake library for use with cabal";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   shake-cabal = callPackage (
     {
       mkDerivation,
@@ -681448,107 +680950,6 @@ self: {
     }
   ) { };
 
-  stylish-haskell_0_14_5_0 = callPackage (
-    {
-      mkDerivation,
-      aeson,
-      base,
-      bytestring,
-      Cabal,
-      containers,
-      directory,
-      file-embed,
-      filepath,
-      ghc-lib-parser,
-      ghc-lib-parser-ex,
-      HsYAML,
-      HsYAML-aeson,
-      HUnit,
-      mtl,
-      optparse-applicative,
-      random,
-      regex-tdfa,
-      strict,
-      syb,
-      test-framework,
-      test-framework-hunit,
-      text,
-    }:
-    mkDerivation {
-      pname = "stylish-haskell";
-      version = "0.14.5.0";
-      sha256 = "07f0cn7xy8yg1rm0yvkjx27xqv9xc3n1c5s4fqq3yrqyi5szdhbw";
-      revision = "1";
-      editedCabalFile = "0q4k40ys5k2grmbzk14sqnqw9bpq59cq9b7z41cdmbdpdvgbpcsc";
-      isLibrary = true;
-      isExecutable = true;
-      libraryHaskellDepends = [
-        aeson
-        base
-        bytestring
-        Cabal
-        containers
-        directory
-        file-embed
-        filepath
-        ghc-lib-parser
-        ghc-lib-parser-ex
-        HsYAML
-        HsYAML-aeson
-        mtl
-        regex-tdfa
-        syb
-        text
-      ];
-      executableHaskellDepends = [
-        aeson
-        base
-        bytestring
-        Cabal
-        containers
-        directory
-        file-embed
-        filepath
-        ghc-lib-parser
-        ghc-lib-parser-ex
-        HsYAML
-        HsYAML-aeson
-        mtl
-        optparse-applicative
-        regex-tdfa
-        strict
-        syb
-        text
-      ];
-      testHaskellDepends = [
-        aeson
-        base
-        bytestring
-        Cabal
-        containers
-        directory
-        file-embed
-        filepath
-        ghc-lib-parser
-        ghc-lib-parser-ex
-        HsYAML
-        HsYAML-aeson
-        HUnit
-        mtl
-        random
-        regex-tdfa
-        syb
-        test-framework
-        test-framework-hunit
-        text
-      ];
-      description = "Haskell code prettifier";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      mainProgram = "stylish-haskell";
-    }
-  ) { };
-
   stylish-haskell_0_14_6_0 = callPackage (
     {
       mkDerivation,
