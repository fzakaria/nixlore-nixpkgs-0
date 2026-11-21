From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] haskellPackages: adjust to Cabal 3.18.1.0 -> 3.18.2.0
Date: Sat, 21 Nov 2026 12:31:25 +0000
Message-ID: <591265.patch.c866d9005bda@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/c866d9005bda07fd9e2976550bf060de2502df70
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 ++++++------
 pkgs/top-level/release-haskell.nix                   |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d3a6ce78a1d5..832b9bb2f9c9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -73,15 +73,15 @@ with haskellLib;
         )
       );
 
-  Cabal_3_18_1_0 = doDistribute (
-    super.Cabal_3_18_1_0.override {
-      Cabal-syntax = self.Cabal-syntax_3_18_1_0;
+  Cabal_3_18_2_0 = doDistribute (
+    super.Cabal_3_18_2_0.override {
+      Cabal-syntax = self.Cabal-syntax_3_18_2_0;
     }
   );
 
   # Needs matching version of Cabal
   Cabal-hooks = super.Cabal-hooks.override {
-    Cabal = self.Cabal_3_18_1_0;
+    Cabal = self.Cabal_3_18_2_0;
   };
 
   # Needs Cabal>=3.14
@@ -117,8 +117,8 @@ with haskellLib;
         # TODO(@sternenseemann): make conditional once a GHC release ships Cabal 3.18
         # !!! Use cself/csuper inside for the actual overrides
         cabalInstallOverlay = cself: csuper: {
-          Cabal = cself.Cabal_3_18_1_0;
-          Cabal-syntax = cself.Cabal-syntax_3_18_1_0;
+          Cabal = cself.Cabal_3_18_2_0;
+          Cabal-syntax = cself.Cabal-syntax_3_18_2_0;
 
           # Forbids Cabal >= 3.18
           # https://github.com/sol/hpack/issues/653
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index a728d284bca4..337d31e81b68 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -531,7 +531,7 @@ let
         compilerNames.ghc9142
       ] released;
       Cabal_3_16_1_0 = released;
-      Cabal_3_18_1_0 = released;
+      Cabal_3_18_2_0 = released;
       cabal2nix = released;
       cabal2nix-unstable = released;
       funcmp = released;
