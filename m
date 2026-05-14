From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskellPackages.liquid-{parallel,prelude,vector}: unbreak
Date: Thu, 14 May 2026 23:01:16 +0000
Message-ID: <520243.patch.37d6b6db2f9d@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243/commits/37d6b6db2f9dc8c930a5ff1c1aec82fca9e6ea9e
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../configuration-hackage2nix/broken.yaml     |  3 --
 .../configuration-hackage2nix/main.yaml       |  8 ++--
 .../haskell-modules/configuration-nix.nix     |  6 +++
 .../haskell-modules/hackage-packages.nix      | 37 ++++++++++++++++---
 4 files changed, 41 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 827d5727eb57..68e3eea3888d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3740,10 +3740,7 @@ broken-packages:
   - liquid # failure in job https://hydra.nixos.org/build/233255883 at 2023-09-02
   - liquid-finfield # failure in job https://hydra.nixos.org/build/321063345 at 2026-02-07
   - liquid-ghc-prim # failure in job https://hydra.nixos.org/build/307520084 at 2025-09-19
-  - liquid-parallel # failure in job https://hydra.nixos.org/build/307520068 at 2025-09-19
   - liquid-platform # retired upstream in https://github.com/ucsd-progsys/liquidhaskell/issues/2266
-  - liquid-prelude # failure in job https://hydra.nixos.org/build/307520076 at 2025-09-19
-  - liquid-vector # failure in job https://hydra.nixos.org/build/307520072 at 2025-09-19
   - liquidhaskell-cabal # failure in job https://hydra.nixos.org/build/233249946 at 2023-09-02
   - Liquorice # failure in job https://hydra.nixos.org/build/233193923 at 2023-09-02
   - list-fusion-probe # failure in job https://hydra.nixos.org/build/307520092 at 2025-09-19
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 5a80aaf9d82d..368debcef238 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -39,11 +39,9 @@ default-package-overrides:
   - hnix-store-remote < 0.7
   # 2025-08-03: need to match stackage version of hosc
   - hsc3 >= 0.21 && < 0.22
-  # liquidhaskell-boot 0.9.10.1.2 requires this specific version of liquid-fixpoint
-  - liquid-fixpoint == 0.9.6.3.2
-  # liquidhaskell(-boot) support one GHC at a time, so we choose the one matching the current GHC (9.10)
-  - liquidhaskell == 0.9.10.*
-  - liquidhaskell-boot == 0.9.10.*
+  # 2026-10-06: needs to match liquidhaskell 0.9.12.* from Stackage;
+  # each liquidhaskell release supports only one GHC major version
+  - liquid-prelude == 0.9.12.*
   # Needs to match microlens == 0.4.* in Stackage
   - microlens-pro < 0.2.0.4
   # We currently use pandoc-crossref with a patch to revert it to pandoc == 3.7.*,
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d1b7512060f4..7ab8119e5845 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1140,6 +1140,12 @@ builtins.intersectAttrs super {
     doHaddock = false;
   }) super.liquidhaskell;
 
+  # The liquid-* packages run the LiquidHaskell plugin while compiling their
+  # library, so they need an SMT solver as well.
+  liquid-parallel = addBuildTool pkgs.z3 super.liquid-parallel;
+  liquid-prelude = addBuildTool pkgs.z3 super.liquid-prelude;
+  liquid-vector = addBuildTool pkgs.z3 super.liquid-vector;
+
   # Break cyclic reference that results in an infinite recursion.
   partial-semigroup = dontCheck super.partial-semigroup;
   colour = dontCheck super.colour;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6b47aebf9a55..5d35e4f90fe6 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -452823,8 +452823,6 @@ self: {
       ];
       description = "LiquidHaskell specs for the parallel package";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -452865,6 +452863,38 @@ self: {
   ) { };
 
   liquid-prelude = callPackage (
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
+      version = "0.9.12.2.1";
+      sha256 = "0gxrdb98ch414ihdvhjrl19khz6amqk4cbcrl1fj3vxj1wh5im2g";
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
+    }
+  ) { };
+
+  liquid-prelude_0_9_14_1 = callPackage (
     {
       mkDerivation,
       base,
@@ -452894,7 +452924,6 @@ self: {
       description = "General utility modules for LiquidHaskell";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -452923,8 +452952,6 @@ self: {
       ];
       description = "LiquidHaskell specs for the vector package";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
