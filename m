From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/51] ghc: 9.10 -> 9.12
Date: Sun, 24 May 2026 16:55:19 +0000
Message-ID: <523682.patch.07855b242159@nixpkgs.nixlore.dev>
In-Reply-To: <523682@nixpkgs.nixlore.dev>
References: <523682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523682/commits/07855b242159301f7462a42fc7c4235e9acaf7ce
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the default version of GHC ahead of switching to Stackage
Nightly in the next commits.
---
 .../configuration-ghc-9.12.x.nix              |   9 --
 .../configuration-ghc-9.14.x.nix              |   1 -
 .../transitive-broken.yaml                    |   4 -
 .../haskell-modules/hackage-packages.nix      | 136 ++++++++++--------
 pkgs/top-level/all-packages.nix               |  10 +-
 5 files changed, 83 insertions(+), 77 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 37eec6f9f12a..acb28a86d513 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -87,15 +87,6 @@ with haskellLib;
     '';
   }) super.cpphs;
   cabal-install-parsers = doJailbreak super.cabal-install-parsers; # base, Cabal-syntax, etc.
-  ghc-exactprint_1_12_0_0 = addBuildDepends [
-    # cabal2nix drops conditional block: impl (ghc >= 9.12)
-    self.Diff
-    self.extra
-    self.ghc-paths
-    self.silently
-    self.syb
-    self.HUnit
-  ] super.ghc-exactprint_1_12_0_0;
   timezone-series = doJailbreak super.timezone-series; # time <1.14
   timezone-olson = doJailbreak super.timezone-olson; # time <1.14
   cabal-plan = doJailbreak super.cabal-plan; # base <4.21
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 1946ceb26a0c..4c77db4e6016 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -147,7 +147,6 @@ with haskellLib;
     self.extra
     self.ghc-paths
     self.silently
-    self.syb
     self.HUnit
   ] super.ghc-exactprint_1_14_0_0;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index a4af0c13080c..079e0031f5f4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -649,7 +649,6 @@ dont-distribute-packages:
  - darcswatch
  - darkplaces-demo
  - darkplaces-rcon-util
- - dash-haskell
  - data-basic
  - data-cycle
  - data-default-extra
@@ -1262,7 +1261,6 @@ dont-distribute-packages:
  - hackage2twitter
  - hackmanager
  - haddock
- - haddocset
  - hadoop-tools
  - haggis
  - hails-bin
@@ -1326,7 +1324,6 @@ dont-distribute-packages:
  - haskell-aliyun
  - haskell-bitmex-client
  - haskell-debugger
- - haskell-docs
  - haskell-eigen-util
  - haskell-ftp
  - haskell-lsp
@@ -1435,7 +1432,6 @@ dont-distribute-packages:
  - hdbi-tests
  - hdiff
  - hdirect
- - hdocs
  - hdph
  - heart-app
  - heatitup
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3878eb7cd1cf..47e9503932fb 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -163619,6 +163619,7 @@ self: {
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [
+        aeson
         base
         constraints
         template-haskell
@@ -181566,7 +181567,6 @@ self: {
       ];
       description = "Convert package Haddock to Dash docsets (IDE docs)";
       license = lib.licenses.lgpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "dash-haskell";
     }
   ) { };
@@ -239316,44 +239316,6 @@ self: {
     }
   ) { };
 
-  file-io = callPackage (
-    {
-      mkDerivation,
-      base,
-      bytestring,
-      deepseq,
-      directory,
-      filepath,
-      tasty,
-      tasty-hunit,
-      temporary,
-      unix,
-    }:
-    mkDerivation {
-      pname = "file-io";
-      version = "0.1.6";
-      sha256 = "046plhgvymqjmw7s9irf5b6jvixznapw1ihngb8qg6nzq5nris8a";
-      libraryHaskellDepends = [
-        base
-        bytestring
-        deepseq
-        filepath
-        unix
-      ];
-      testHaskellDepends = [
-        base
-        bytestring
-        directory
-        filepath
-        tasty
-        tasty-hunit
-        temporary
-      ];
-      description = "Basic file IO operations via 'OsPath'";
-      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-    }
-  ) { };
-
   file-io_0_2_0 = callPackage (
     {
       mkDerivation,
@@ -266053,13 +266015,50 @@ self: {
   ) { };
 
   ghc-exactprint_1_12_0_0 = callPackage (
-    { mkDerivation }:
+    {
+      mkDerivation,
+      base,
+      containers,
+      Diff,
+      directory,
+      extra,
+      filepath,
+      ghc,
+      ghc-boot,
+      ghc-paths,
+      HUnit,
+      mtl,
+      silently,
+      syb,
+    }:
     mkDerivation {
       pname = "ghc-exactprint";
       version = "1.12.0.0";
       sha256 = "0z47vx94rkzjwdll3cp6gpdb59wxgh0zc9isqpqcyqis4slyn6bk";
       isLibrary = true;
       isExecutable = true;
+      libraryHaskellDepends = [
+        base
+        containers
+        ghc
+        ghc-boot
+        mtl
+        syb
+      ];
+      testHaskellDepends = [
+        base
+        containers
+        Diff
+        directory
+        extra
+        filepath
+        ghc
+        ghc-boot
+        ghc-paths
+        HUnit
+        silently
+        syb
+      ];
       description = "ExactPrint for GHC";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       hydraPlatforms = lib.platforms.none;
@@ -266067,13 +266066,29 @@ self: {
   ) { };
 
   ghc-exactprint_1_14_0_0 = callPackage (
-    { mkDerivation }:
+    {
+      mkDerivation,
+      base,
+      containers,
+      ghc,
+      ghc-boot,
+      mtl,
+      syb,
+    }:
     mkDerivation {
       pname = "ghc-exactprint";
       version = "1.14.0.0";
       sha256 = "1nw1ddmwxla9ck3x096zfg8gzncy8pwj99rhsvq1nzs9arrprzzf";
       isLibrary = true;
       isExecutable = true;
+      libraryHaskellDepends = [
+        base
+        containers
+        ghc
+        ghc-boot
+        mtl
+        syb
+      ];
       description = "ExactPrint for GHC";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       hydraPlatforms = lib.platforms.none;
@@ -268619,7 +268634,8 @@ self: {
       deepseq,
       directory,
       filepath,
-      ghc-lib,
+      ghc,
+      ghc-boot,
       ghc-paths,
       optparse-applicative,
       process,
@@ -268646,7 +268662,8 @@ self: {
         deepseq
         directory
         filepath
-        ghc-lib
+        ghc
+        ghc-boot
         ghc-paths
         optparse-applicative
         process
@@ -269129,7 +269146,6 @@ self: {
         ghc
         ghc-bignum
         ghc-tcplugins-extra
-        template-haskell
         transformers
       ];
       testHaskellDepends = [
@@ -299993,7 +300009,7 @@ self: {
     }
   ) { };
 
-  haddock-api = callPackage (
+  haddock-api_2_29_1 = callPackage (
     {
       mkDerivation,
       array,
@@ -300120,7 +300136,7 @@ self: {
     }
   ) { };
 
-  haddock-library = callPackage (
+  haddock-library_1_11_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -300166,6 +300182,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Library exposing some functionality of Haddock";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -300290,7 +300307,6 @@ self: {
       ];
       description = "Generate docset of Dash by Haddock haskell documentation tool";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "haddocset";
     }
   ) { };
@@ -311333,7 +311349,6 @@ self: {
       testHaskellDepends = [ base ];
       description = "A program to find and display the docs and type of a name";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "haskell-docs";
     }
   ) { };
@@ -312378,6 +312393,7 @@ self: {
       mkDerivation,
       aeson,
       aeson-pretty,
+      apply-refact,
       array,
       async,
       base,
@@ -312402,11 +312418,14 @@ self: {
       ghc-boot,
       ghc-boot-th,
       ghc-exactprint,
+      ghc-lib-parser,
+      ghc-lib-parser-ex,
       ghcide,
       githash,
       hashable,
       hie-bios,
       hiedb,
+      hlint,
       hls-graph,
       hls-plugin-api,
       hls-test-utils,
@@ -312431,6 +312450,7 @@ self: {
       process-extras,
       QuickCheck,
       random,
+      refact,
       regex-applicative,
       regex-tdfa,
       row-types,
@@ -312439,7 +312459,6 @@ self: {
       shake,
       shake-bench,
       sqlite-simple,
-      stan,
       stm,
       stm-containers,
       string-interpolate,
@@ -312451,11 +312470,11 @@ self: {
       tasty-quickcheck,
       tasty-rerun,
       template-haskell,
+      temporary,
       text,
       text-rope,
       time,
       transformers,
-      trial,
       unix,
       unliftio,
       unliftio-core,
@@ -312472,6 +312491,7 @@ self: {
       libraryHaskellDepends = [
         aeson
         aeson-pretty
+        apply-refact
         array
         async
         base
@@ -312494,11 +312514,14 @@ self: {
         ghc-boot
         ghc-boot-th
         ghc-exactprint
+        ghc-lib-parser
+        ghc-lib-parser-ex
         ghcide
         githash
         hashable
         hie-bios
         hiedb
+        hlint
         hls-graph
         hls-plugin-api
         hls-test-utils
@@ -312518,6 +312541,7 @@ self: {
         prettyprinter
         process
         process-extras
+        refact
         regex-applicative
         regex-tdfa
         row-types
@@ -312525,17 +312549,16 @@ self: {
         semigroupoids
         shake
         sqlite-simple
-        stan
         stm
         stm-containers
         stylish-haskell
         syb
         template-haskell
+        temporary
         text
         text-rope
         time
         transformers
-        trial
         unliftio
         unordered-containers
         vector
@@ -326492,7 +326515,6 @@ self: {
       ];
       description = "Haskell docs tool";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hdocs";
     }
   ) { };
@@ -692670,7 +692692,7 @@ self: {
     {
       mkDerivation,
       base,
-      template-haskell,
+      ghc-internal,
     }:
     mkDerivation {
       pname = "template-haskell-lift";
@@ -692680,7 +692702,7 @@ self: {
       editedCabalFile = "072g7a9b2sp0vc3g48xqbrxfis1rizqakz0b8064hs0cbgj3xkgn";
       libraryHaskellDepends = [
         base
-        template-haskell
+        ghc-internal
       ];
       description = "The 'Lift' typeclass";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
@@ -692718,7 +692740,7 @@ self: {
     {
       mkDerivation,
       base,
-      template-haskell,
+      ghc-internal,
     }:
     mkDerivation {
       pname = "template-haskell-quasiquoter";
@@ -692728,7 +692750,7 @@ self: {
       editedCabalFile = "1bjaz33byxl0x8rj4jvw7dqbjhmysmnx9cgjs29s5c8g5i1pq0ki";
       libraryHaskellDepends = [
         base
-        template-haskell
+        ghc-internal
       ];
       description = "The 'QuasiQuoter' interface";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 893992d7ac21..0cc0be0d45c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4039,14 +4039,13 @@ with pkgs;
 
   haskellPackages = recurseIntoAttrs (
     # Prefer native-bignum to avoid linking issues with gmp;
-    # GHC 9.10 doesn't work too well with iserv-proxy.
     if stdenv.hostPlatform.isStatic then
       haskell.packages.native-bignum.ghc912
     # JS backend can't use gmp
     else if stdenv.hostPlatform.isGhcjs then
-      haskell.packages.native-bignum.ghc910
+      haskell.packages.native-bignum.ghc912
     else
-      haskell.packages.ghc910
+      haskell.packages.ghc912
   );
 
   # haskellPackages.ghc is build->host (it exposes the compiler used to build the
@@ -4060,14 +4059,13 @@ with pkgs;
   ghc =
     targetPackages.haskellPackages.ghc or (
       # Prefer native-bignum to avoid linking issues with gmp;
-      # GHC 9.10 doesn't work too well with iserv-proxy.
       if stdenv.hostPlatform.isStatic then
         haskell.compiler.native-bignum.ghc912
       # JS backend can't use GMP
       else if stdenv.targetPlatform.isGhcjs then
-        haskell.compiler.native-bignum.ghc910
+        haskell.compiler.native-bignum.ghc912
       else
-        haskell.compiler.ghc910
+        haskell.compiler.ghc912
     );
 
   # TODO(@NixOS/haskell): deprecate this alias?
