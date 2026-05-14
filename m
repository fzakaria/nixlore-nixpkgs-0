From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskell.packages.ghc914.liquid*: use versions for GHC 9.14
Date: Thu, 14 May 2026 23:01:18 +0000
Message-ID: <520243.patch.93ff3a069f8b@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243/commits/93ff3a069f8bba481a01ba8fa5fee21a2ae3f208
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  | 17 ++++++++++
 .../configuration-ghc-9.14.x.nix              |  6 ++++
 .../configuration-hackage2nix/main.yaml       |  4 +++
 .../haskell-modules/configuration-nix.nix     | 33 +++++++++++++++++++
 4 files changed, 60 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2300fb23c2d6..e7cf89829303 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3292,6 +3292,23 @@ with haskellLib;
       hash = "sha256-O2kRrm2/NQlhKEGcbMy/Xkd6hSsOKtlVD5EtdFDmPks=";
     })
   ] super.liquidhaskell-boot;
+  # Same as liquidhaskell-boot above, for the GHC 9.14 LiquidHaskell stack
+  liquidhaskell-boot_0_9_14_1_1 = appendPatches [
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
+  ] super.liquidhaskell-boot_0_9_14_1_1;
 
   # 2025-8-26: Too strict bounds on containers and text, see: https://github.com/stackbuilders/inflections-hs/pull/83
   inflections = doJailbreak super.inflections;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 68e40f7456aa..7042f4344ba8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -153,6 +153,12 @@ with haskellLib;
   ormolu = doDistribute self.ormolu_0_9_0_0;
   fourmolu = doDistribute self.fourmolu_0_21_0_0;
 
+  # Each LiquidHaskell release supports only one GHC major version
+  liquid-fixpoint = doDistribute self.liquid-fixpoint_0_9_6_3_7;
+  liquid-prelude = doDistribute self.liquid-prelude_0_9_14_1;
+  liquidhaskell = doDistribute self.liquidhaskell_0_9_14_1_1;
+  liquidhaskell-boot = doDistribute self.liquidhaskell-boot_0_9_14_1_1;
+
   inherit
     (
       let
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 368debcef238..1342c6b3c9f5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -97,6 +97,10 @@ extra-packages:
   - hlint == 3.8.*                      # 2025-09-21: needed for hls with ghc-lib-parser 9.8
   - insert-ordered-containers < 0.3     # 2026-05-25: Needed for building postgrest
   - language-javascript == 0.7.0.0      # required by purescript
+  - liquid-fixpoint == 0.9.6.3.7        # 2026-10-06: for liquidhaskell-boot 0.9.14.* (GHC 9.14)
+  - liquid-prelude == 0.9.14.*          # 2026-10-06: for liquidhaskell 0.9.14.* (GHC 9.14)
+  - liquidhaskell == 0.9.14.*           # 2026-10-06: for GHC 9.14
+  - liquidhaskell-boot == 0.9.14.*      # 2026-10-06: for GHC 9.14
   - magic <= 1.1                        # 2026-09-10: Needed for building git-annex
   - ormolu == 0.7.4.0                   # 2023-09-21: for ghc-lib-parser 9.8 compat
   - postgresql-binary < 0.15            # 2026-09-05: Needed for building postgrest
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 81538bea3b43..51dcb41bb086 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1139,6 +1139,28 @@ builtins.intersectAttrs super {
     '';
   }) super.liquid-fixpoint;
 
+  # Same as liquid-fixpoint above, for the GHC 9.14 LiquidHaskell stack
+  liquid-fixpoint_0_9_6_3_7 = overrideCabal (drv: {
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
+  }) super.liquid-fixpoint_0_9_6_3_7;
+
   # overrideCabal because
   # - tests need to execute the built executable "liquid"
   # - LiquidHaskell needs an SMT solver. We use Z3.
@@ -1152,10 +1174,21 @@ builtins.intersectAttrs super {
     doHaddock = false;
   }) super.liquidhaskell;
 
+  # Same as liquidhaskell above, for the GHC 9.14 LiquidHaskell stack
+  liquidhaskell_0_9_14_1_1 = overrideCabal (drv: {
+    preCheck = ''
+      export PATH=$PWD/dist/build/liquid:$PATH
+    ''
+    + (drv.preCheck or "");
+    libraryToolDepends = (drv.libraryToolDepends or [ ]) ++ [ pkgs.z3 ];
+    doHaddock = false;
+  }) super.liquidhaskell_0_9_14_1_1;
+
   # The liquid-* packages run the LiquidHaskell plugin while compiling their
   # library, so they need an SMT solver as well.
   liquid-parallel = addBuildTool pkgs.z3 super.liquid-parallel;
   liquid-prelude = addBuildTool pkgs.z3 super.liquid-prelude;
+  liquid-prelude_0_9_14_1 = addBuildTool pkgs.z3 super.liquid-prelude_0_9_14_1;
   liquid-vector = addBuildTool pkgs.z3 super.liquid-vector;
 
   # Break cyclic reference that results in an infinite recursion.
