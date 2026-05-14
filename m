From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] haskell.packages.ghc910.liquid*: use versions for GHC 9.10
Date: Thu, 14 May 2026 23:01:19 +0000
Message-ID: <520243.patch.ba9acda69c7c@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243/commits/ba9acda69c7c98a8c5c4a45ae67c6c6725377f49
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  |  18 +
 .../configuration-ghc-9.10.x.nix              |  15 +
 .../configuration-hackage2nix/main.yaml       |   4 +
 .../haskell-modules/configuration-nix.nix     |  33 ++
 .../haskell-modules/hackage-packages.nix      | 310 ++++++++++++++++++
 5 files changed, 380 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e7cf89829303..70429bf1d9f7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3273,6 +3273,7 @@ with haskellLib;
   # i.e. tests assume existence of .git and also fail for some versions of CVC5,
   # including the current one in nixpkgs.
   liquid-fixpoint = dontCheck super.liquid-fixpoint;
+  liquid-fixpoint_0_9_6_3_2 = dontCheck super.liquid-fixpoint_0_9_6_3_2; # GHC 9.10 LiquidHaskell stack
 
   # Parser test expectations for megaparsec >= 9.8.2; the second patch undoes
   # the first one's change to the "Missing |" test
@@ -3309,6 +3310,23 @@ with haskellLib;
       hash = "sha256-O2kRrm2/NQlhKEGcbMy/Xkd6hSsOKtlVD5EtdFDmPks=";
     })
   ] super.liquidhaskell-boot_0_9_14_1_1;
+  # Same as liquidhaskell-boot above, for the GHC 9.10 LiquidHaskell stack
+  liquidhaskell-boot_0_9_10_1_2 = appendPatches [
+    (fetchpatch {
+      name = "liquidhaskell-boot-megaparsec-9.8-tests.patch";
+      url = "https://github.com/ucsd-progsys/liquidhaskell/commit/f94a5a8e314409c45ca8cef8b727728b2c548047.patch";
+      relative = "liquidhaskell-boot";
+      includes = [ "tests/Parser.hs" ];
+      hash = "sha256-zz+dzDbtyni7g9ge6xho8GWIGqDxsZMm/XTopvq0zPs=";
+    })
+    (fetchpatch {
+      name = "liquidhaskell-boot-megaparsec-9.8.2-tests.patch";
+      url = "https://github.com/ucsd-progsys/liquidhaskell/commit/8f0200db38dc296850b9d146b1b634645c150317.patch";
+      relative = "liquidhaskell-boot";
+      includes = [ "tests/Parser.hs" ];
+      hash = "sha256-O2kRrm2/NQlhKEGcbMy/Xkd6hSsOKtlVD5EtdFDmPks=";
+    })
+  ] super.liquidhaskell-boot_0_9_10_1_2;
 
   # 2025-8-26: Too strict bounds on containers and text, see: https://github.com/stackbuilders/inflections-hs/pull/83
   inflections = doJailbreak super.inflections;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index d90ee7485e54..7c5a92bf2955 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -72,6 +72,21 @@ in
 
   ghc-exactprint = doDistribute self.ghc-exactprint_1_10_0_0;
 
+  # Each LiquidHaskell release supports only one GHC major version
+  liquid-fixpoint = doDistribute self.liquid-fixpoint_0_9_6_3_2;
+  # LiquidHaskell 0.9.10 turns itself off when a library is compiled with -haddock
+  liquid-parallel = overrideCabal (drv: {
+    doHaddockInterfaces = false;
+  }) super.liquid-parallel;
+  liquid-prelude = overrideCabal (drv: {
+    doHaddockInterfaces = false;
+  }) (doDistribute self.liquid-prelude_0_9_10_1_2);
+  # liquid-vector 0.13.1.0.2 needs liquidhaskell >= 0.9.12.2.1, and LiquidHaskell 0.9.10
+  # can't parse its specs
+  liquid-vector = markBroken super.liquid-vector;
+  liquidhaskell = doDistribute self.liquidhaskell_0_9_10_1_2;
+  liquidhaskell-boot = doDistribute self.liquidhaskell-boot_0_9_10_1_2;
+
   # “Unfortunately we are unable to support GHC 9.10.”
   apply-refact = dontDistribute (markBroken super.apply-refact);
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 1342c6b3c9f5..f23a2d7eea64 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -97,9 +97,13 @@ extra-packages:
   - hlint == 3.8.*                      # 2025-09-21: needed for hls with ghc-lib-parser 9.8
   - insert-ordered-containers < 0.3     # 2026-05-25: Needed for building postgrest
   - language-javascript == 0.7.0.0      # required by purescript
+  - liquid-fixpoint == 0.9.6.3.2        # 2026-11-09: for liquidhaskell-boot 0.9.10.* (GHC 9.10)
   - liquid-fixpoint == 0.9.6.3.7        # 2026-10-06: for liquidhaskell-boot 0.9.14.* (GHC 9.14)
+  - liquid-prelude == 0.9.10.*          # 2026-11-09: for liquidhaskell 0.9.10.* (GHC 9.10)
   - liquid-prelude == 0.9.14.*          # 2026-10-06: for liquidhaskell 0.9.14.* (GHC 9.14)
+  - liquidhaskell == 0.9.10.*           # 2026-11-09: for GHC 9.10
   - liquidhaskell == 0.9.14.*           # 2026-10-06: for GHC 9.14
+  - liquidhaskell-boot == 0.9.10.*      # 2026-11-09: for GHC 9.10
   - liquidhaskell-boot == 0.9.14.*      # 2026-10-06: for GHC 9.14
   - magic <= 1.1                        # 2026-09-10: Needed for building git-annex
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 51dcb41bb086..110e144a19f6 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1161,6 +1161,28 @@ builtins.intersectAttrs super {
     '';
   }) super.liquid-fixpoint_0_9_6_3_7;
 
+  # Same as liquid-fixpoint above, for the GHC 9.10 LiquidHaskell stack
+  liquid-fixpoint_0_9_6_3_2 = overrideCabal (drv: {
+    preCheck = ''
+      export PATH=$PWD/dist/build/fixpoint:$PATH
+    ''
+    + (drv.preCheck or "");
+    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [
+      pkgs.cvc5
+      pkgs.z3
+    ];
+    buildTools = (drv.buildTools or [ ]) ++ [ pkgs.buildPackages.makeWrapper ];
+    postInstall = (drv.postInstall or "") + ''
+      wrapProgram $out/bin/fixpoint \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            pkgs.cvc5
+            pkgs.z3
+          ]
+        }"
+    '';
+  }) super.liquid-fixpoint_0_9_6_3_2;
+
   # overrideCabal because
   # - tests need to execute the built executable "liquid"
   # - LiquidHaskell needs an SMT solver. We use Z3.
@@ -1184,10 +1206,21 @@ builtins.intersectAttrs super {
     doHaddock = false;
   }) super.liquidhaskell_0_9_14_1_1;
 
+  # Same as liquidhaskell above, for the GHC 9.10 LiquidHaskell stack
+  liquidhaskell_0_9_10_1_2 = overrideCabal (drv: {
+    preCheck = ''
+      export PATH=$PWD/dist/build/liquid:$PATH
+    ''
+    + (drv.preCheck or "");
+    libraryToolDepends = (drv.libraryToolDepends or [ ]) ++ [ pkgs.z3 ];
+    doHaddock = false;
+  }) super.liquidhaskell_0_9_10_1_2;
+
   # The liquid-* packages run the LiquidHaskell plugin while compiling their
   # library, so they need an SMT solver as well.
   liquid-parallel = addBuildTool pkgs.z3 super.liquid-parallel;
   liquid-prelude = addBuildTool pkgs.z3 super.liquid-prelude;
+  liquid-prelude_0_9_10_1_2 = addBuildTool pkgs.z3 super.liquid-prelude_0_9_10_1_2;
   liquid-prelude_0_9_14_1 = addBuildTool pkgs.z3 super.liquid-prelude_0_9_14_1;
   liquid-vector = addBuildTool pkgs.z3 super.liquid-vector;
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5d35e4f90fe6..ca30d22c65b0 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -452524,6 +452524,126 @@ self: {
     }
   ) { };
 
+  liquid-fixpoint_0_9_6_3_2 = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      ansi-terminal,
+      array,
+      ascii-progress,
+      async,
+      attoparsec,
+      base,
+      binary,
+      boxes,
+      bytestring,
+      cereal,
+      cmdargs,
+      containers,
+      deepseq,
+      directory,
+      fgl,
+      filepath,
+      hashable,
+      intern,
+      lens-family,
+      megaparsec,
+      mtl,
+      optparse-applicative,
+      parallel,
+      parser-combinators,
+      pretty,
+      process,
+      rest-rewrite,
+      smtlib-backends,
+      smtlib-backends-process,
+      stm,
+      store,
+      syb,
+      tagged,
+      tasty,
+      tasty-ant-xml,
+      tasty-hunit,
+      tasty-quickcheck,
+      tasty-rerun,
+      text,
+      transformers,
+      unordered-containers,
+      vector,
+    }:
+    mkDerivation {
+      pname = "liquid-fixpoint";
+      version = "0.9.6.3.2";
+      sha256 = "1anf30y3xvlhwbph2wy0iysgr28044q99knz5fzqa7hfzi9vy62n";
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = [
+        aeson
+        ansi-terminal
+        array
+        ascii-progress
+        async
+        attoparsec
+        base
+        binary
+        boxes
+        bytestring
+        cereal
+        cmdargs
+        containers
+        deepseq
+        directory
+        fgl
+        filepath
+        hashable
+        intern
+        lens-family
+        megaparsec
+        mtl
+        parallel
+        parser-combinators
+        pretty
+        process
+        rest-rewrite
+        smtlib-backends
+        smtlib-backends-process
+        stm
+        store
+        syb
+        text
+        transformers
+        unordered-containers
+        vector
+      ];
+      executableHaskellDepends = [ base ];
+      testHaskellDepends = [
+        base
+        containers
+        directory
+        filepath
+        hashable
+        mtl
+        optparse-applicative
+        process
+        stm
+        tagged
+        tasty
+        tasty-ant-xml
+        tasty-hunit
+        tasty-quickcheck
+        tasty-rerun
+        text
+        transformers
+        unordered-containers
+      ];
+      description = "Predicate Abstraction-based Horn-Clause/Implication Constraint Solver";
+      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
+      mainProgram = "fixpoint";
+      maintainers = [ lib.maintainers.artem ];
+    }
+  ) { };
+
   liquid-fixpoint = callPackage (
     {
       mkDerivation,
@@ -452862,6 +452982,39 @@ self: {
     }
   ) { };
 
+  liquid-prelude_0_9_10_1_2 = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      Cabal,
+      containers,
+      ghc-prim,
+      liquidhaskell,
+      liquidhaskell-boot,
+    }:
+    mkDerivation {
+      pname = "liquid-prelude";
+      version = "0.9.10.1.2";
+      sha256 = "07a9zpp3q2albipasag02jjzcws9fcz40cja6za1555n9qhqzy96";
+      setupHaskellDepends = [
+        base
+        Cabal
+        liquidhaskell-boot
+      ];
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        ghc-prim
+        liquidhaskell
+      ];
+      description = "General utility modules for LiquidHaskell";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   liquid-prelude = callPackage (
     {
       mkDerivation,
@@ -452955,6 +453108,43 @@ self: {
     }
   ) { };
 
+  liquidhaskell_0_9_10_1_2 = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      Cabal,
+      containers,
+      ghc-prim,
+      liquidhaskell-boot,
+      z3,
+    }:
+    mkDerivation {
+      pname = "liquidhaskell";
+      version = "0.9.10.1.2";
+      sha256 = "16bv11zi54z5c6lh8ynpmlcdhp4v1qdpi90hlg15m4926p2cbna5";
+      revision = "1";
+      editedCabalFile = "115rawks2y1w2bk5qdd6yb8a5slm5ks19w0kj4smcp915hgq68qp";
+      setupHaskellDepends = [
+        base
+        Cabal
+        liquidhaskell-boot
+      ];
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        ghc-prim
+        liquidhaskell-boot
+      ];
+      testSystemDepends = [ z3 ];
+      description = "Liquid Types for Haskell";
+      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
+      maintainers = [ lib.maintainers.artem ];
+    }
+  ) { inherit (pkgs) z3; };
+
   liquidhaskell = callPackage (
     {
       mkDerivation,
@@ -453024,6 +453214,126 @@ self: {
     }
   ) { inherit (pkgs) z3; };
 
+  liquidhaskell-boot_0_9_10_1_2 = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      array,
+      base,
+      binary,
+      bytestring,
+      Cabal,
+      cereal,
+      cmdargs,
+      containers,
+      deepseq,
+      Diff,
+      directory,
+      exceptions,
+      extra,
+      filepath,
+      fingertree,
+      free,
+      ghc,
+      ghc-boot,
+      ghc-internal,
+      ghc-paths,
+      ghc-prim,
+      githash,
+      gitrev,
+      hashable,
+      hscolour,
+      liquid-fixpoint,
+      megaparsec,
+      mtl,
+      optparse-applicative,
+      pretty,
+      split,
+      syb,
+      tasty,
+      tasty-ant-xml,
+      tasty-hunit,
+      template-haskell,
+      temporary,
+      text,
+      th-compat,
+      time,
+      transformers,
+      unordered-containers,
+      vector,
+    }:
+    mkDerivation {
+      pname = "liquidhaskell-boot";
+      version = "0.9.10.1.2";
+      sha256 = "0kckh95w3y1gjfhy8k2fyg9mmqq3vq8gcbacyywwsmr2mx752k5z";
+      revision = "1";
+      editedCabalFile = "00yxwj9x4fi4yxvv87l1fqz2wnpihvdaakv79d885vsfi9nfqxk1";
+      libraryHaskellDepends = [
+        aeson
+        array
+        base
+        binary
+        bytestring
+        Cabal
+        cereal
+        cmdargs
+        containers
+        deepseq
+        Diff
+        directory
+        exceptions
+        extra
+        filepath
+        fingertree
+        free
+        ghc
+        ghc-boot
+        ghc-prim
+        githash
+        gitrev
+        hashable
+        hscolour
+        liquid-fixpoint
+        megaparsec
+        mtl
+        optparse-applicative
+        pretty
+        split
+        syb
+        template-haskell
+        temporary
+        text
+        th-compat
+        time
+        transformers
+        unordered-containers
+        vector
+      ];
+      testHaskellDepends = [
+        base
+        directory
+        filepath
+        ghc
+        ghc-internal
+        ghc-paths
+        ghc-prim
+        liquid-fixpoint
+        megaparsec
+        syb
+        tasty
+        tasty-ant-xml
+        tasty-hunit
+        template-haskell
+        time
+        unordered-containers
+      ];
+      description = "Liquid Types for Haskell";
+      license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
+      maintainers = [ lib.maintainers.artem ];
+    }
+  ) { };
+
   liquidhaskell-boot = callPackage (
     {
       mkDerivation,
