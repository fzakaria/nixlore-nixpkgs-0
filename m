From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] haskellPackages.chs-cabal: fix build
Date: Sat, 05 Sep 2026 16:27:44 +0000
Message-ID: <560252.patch.ebb10ffb7448@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252/commits/ebb10ffb7448de0c0ca7f7fa1dc190fbbb01bdf0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 24 -------------------
 2 files changed, 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index e9d36f92948e..e73cbc86a508 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -25,7 +25,6 @@
 # not work.
 # keep-sorted start skip_lines=1 case=no numeric=yes
 default-package-overrides:
-  - chs-cabal == 0.1.1.2 # matches Cabal 3.12 (GHC 9.10)
   - clash-lib-hedgehog < 1.9 # needs to match clash-lib from Stackage
   # 2025-12-26: Needs to match egison-pattern-src from Stackage
   - egison-pattern-src-th-mode < 0.2.2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4e3f937e6f6a..09571001e561 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -143204,29 +143204,6 @@ self: {
   ) { };
 
   chs-cabal = callPackage (
-    {
-      mkDerivation,
-      base,
-      Cabal,
-      chs-deps,
-    }:
-    mkDerivation {
-      pname = "chs-cabal";
-      version = "0.1.1.2";
-      sha256 = "1qh234dx3d3l3nxb67alv0ggwqipp1502krq11fgq3hp0jhcm8b8";
-      revision = "1";
-      editedCabalFile = "08p3vj0v1i546m1allza5wl7q038qgqvb4b4p3p501v097yrvh6z";
-      libraryHaskellDepends = [
-        base
-        Cabal
-        chs-deps
-      ];
-      description = "Cabal with c2hs dependencies";
-      license = lib.licenses.bsd3;
-    }
-  ) { };
-
-  chs-cabal_1_0_0_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -143244,7 +143221,6 @@ self: {
       ];
       description = "Cabal with c2hs dependencies";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
