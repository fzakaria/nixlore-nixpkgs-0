From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] cabal-install: adjust to 3.14.1.0 -> 3.16.0.0
Date: Mon, 28 Jul 2025 23:02:11 +0000
Message-ID: <429212.patch.a2d5ce7661fe@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/a2d5ce7661fe67d0b258f2e4a829e13681965506
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskellPackages.cabal2nix-unstable stay with Cabal == 3.14.*

This is due to hpack's Cabal < 3.16 constraint.
---
 .../haskell-modules/configuration-common.nix  | 32 ++++++++++++++++---
 .../configuration-hackage2nix/main.yaml       |  6 ++--
 pkgs/top-level/release-haskell.nix            |  1 +
 3 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 91cc3628c136..7051a577a1e0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -82,6 +82,12 @@ with haskellLib;
           }
         )
       );
+  # TODO(@sternenseemann): apply unix bound workaround
+  Cabal_3_16_0_0 = doDistribute (
+    super.Cabal_3_16_0_0.override {
+      Cabal-syntax = self.Cabal-syntax_3_16_0_0;
+    }
+  );
 
   # Needs matching version of Cabal
   Cabal-hooks = super.Cabal-hooks.override {
@@ -100,8 +106,8 @@ with haskellLib;
       let
         # !!! Use cself/csuper inside for the actual overrides
         cabalInstallOverlay = cself: csuper: {
-          Cabal = cself.Cabal_3_14_2_0;
-          Cabal-syntax = cself.Cabal-syntax_3_14_2_0;
+          Cabal = cself.Cabal_3_16_0_0;
+          Cabal-syntax = cself.Cabal-syntax_3_16_0_0;
         };
       in
       {
@@ -142,6 +148,7 @@ with haskellLib;
                       ]
                     )
                     [
+                      # TODO(@sternenseemann): update patch
                       ./patches/cabal-install-3.14.1.1-lift-unix-bound.patch
                     ];
             }
@@ -166,16 +173,31 @@ with haskellLib;
           # May as well…
           (self.generateOptparseApplicativeCompletions [ "guardian" ])
         ];
-
-        cabal2nix-unstable = super.cabal2nix-unstable.overrideScope cabalInstallOverlay;
       }
     )
     cabal-install
     cabal-install-solver
     guardian
-    cabal2nix-unstable
     ;
 
+  # cabal2nix depends on hpack which doesn't support Cabal >= 3.16
+  cabal2nix-unstable = super.cabal2nix-unstable.override (
+    # Manually override the relevant dependencies to reduce rebuild amount
+    let
+      cabalOverride = {
+        Cabal = self.Cabal_3_14_2_0;
+      };
+    in
+    cabalOverride
+    // lib.mapAttrs (_: drv: drv.override cabalOverride) {
+      inherit (self)
+        distribution-nixpkgs
+        hackage-db
+        hpack
+        ;
+    }
+  );
+
   # Expected test output for these accidentally checks the absolute location of the source directory
   # https://github.com/dan-t/cabal-cargs/issues/9
   cabal-cargs = overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index fc9502c34f6e..9a4d5af4380b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -55,12 +55,14 @@ extra-packages:
   - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
   - Cabal == 3.10.*
   - Cabal == 3.12.*
-  - Cabal == 3.14.*                     # version required for cabal-install and other packages
+  - Cabal == 3.14.*
+  - Cabal == 3.16.*                     # version required for cabal-install and other packages
   - Cabal-syntax == 3.6.*               # Dummy package that ensures packages depending on Cabal-syntax can work for Cabal < 3.8
   - Cabal-syntax == 3.8.*               # version required for ormolu and fourmolu on ghc 9.0
   - Cabal-syntax == 3.10.*
   - Cabal-syntax == 3.12.*
-  - Cabal-syntax == 3.14.*              # version required for cabal-install and other packages
+  - Cabal-syntax == 3.14.*
+  - Cabal-syntax == 3.16.*              # version required for cabal-install and other packages
   - commonmark-pandoc < 0.2.3           # 2025-04-06: Needed for pandoc 3.6
   - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
   - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 9b173785237a..2631216ff7c6 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -601,6 +601,7 @@ let
       ] released;
       Cabal_3_12_1_0 = released;
       Cabal_3_14_2_0 = released;
+      Cabal_3_16_0_0 = released;
       cabal2nix = released;
       cabal2nix-unstable = released;
       funcmp = released;
