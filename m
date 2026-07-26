From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.cabal-install-parsers: jailbreak in -common.nix
Date: Sun, 26 Jul 2026 22:36:08 +0000
Message-ID: <546105.patch.8175001f588f@nixpkgs.nixlore.dev>
In-Reply-To: <546105@nixpkgs.nixlore.dev>
References: <546105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546105/commits/8175001f588fbaca042a5e27b01ddc827c0cf464
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix     | 3 +++
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 -
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix  | 2 --
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix  | 2 --
 4 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 549e248debf4..82f88ed50130 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -150,6 +150,9 @@ with haskellLib;
     hackage-db-unstable
     ;
 
+  # 2026-09-01: tar < 0.7; also Cabal-syntax etc. for other GHC versions
+  cabal-install-parsers = doJailbreak super.cabal-install-parsers;
+
   stack =
     appendPatches
       [
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index a1a781b5fb4c..fabbd28dac73 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -79,7 +79,6 @@ with haskellLib;
       sed -i 's/time >=1.5 \&\& <1.13/time >=1.5 \&\& <=1.14/g' cpphs.cabal
     '';
   }) super.cpphs;
-  cabal-install-parsers = doJailbreak super.cabal-install-parsers; # base, Cabal-syntax, etc.
   timezone-series = doJailbreak super.timezone-series; # time <1.14
   timezone-olson = doJailbreak super.timezone-olson; # time <1.14
   cabal-plan = doJailbreak super.cabal-plan; # base <4.21
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index df5f80f44fbf..5aa5620dfbd3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -218,8 +218,6 @@ in
           Cabal = lself.Cabal_3_10_3_0;
           # Test suite can't find executable due to https://github.com/haskell/cabal/issues/11598
           cabal-add = dontCheck lsuper.cabal-add_0_2;
-          # Cabal-syntax >=3.14.2.0, tar <0.7
-          cabal-install-parsers = doJailbreak lsuper.cabal-install-parsers;
           extensions = dontCheck (doJailbreak lself.extensions_0_1_0_1);
         };
       in
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 91d3fd21297f..dd24ed967828 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -122,8 +122,6 @@ in
           Cabal = lself.Cabal_3_10_3_0;
           # Test suite can't find executable due to https://github.com/haskell/cabal/issues/11598
           cabal-add = dontCheck lsuper.cabal-add_0_2;
-          # Cabal-syntax >=3.14.2.0, tar <0.7
-          cabal-install-parsers = doJailbreak lsuper.cabal-install-parsers;
           extensions = dontCheck (doJailbreak lself.extensions_0_1_0_1);
         };
       in
