From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] haskellPackages.commonmark-pandoc: 0.2.23 -> 0.2.3
Date: Mon, 28 Jul 2025 23:02:12 +0000
Message-ID: <429212.patch.8685c242e002@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/8685c242e002752e8276a9167c1854f9c5aa7d65
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage now tracks the version of this package and we have upgraded to
pandoc >= 3.7.
---
 .../haskell-modules/configuration-common.nix  |  4 ---
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 26 -------------------
 3 files changed, 31 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7051a577a1e0..a148957b80c5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3010,10 +3010,6 @@ with haskellLib;
   # jailbreak to allow deepseq >= 1.5, https://github.com/jumper149/blucontrol/issues/3
   blucontrol = doJailbreak super.blucontrol;
 
-  # Needs to match pandoc, see:
-  # https://github.com/jgm/pandoc/commit/97b36ecb7703b434ed4325cc128402a9eb32418d
-  commonmark-pandoc = doDistribute self.commonmark-pandoc_0_2_2_3;
-
   pandoc = lib.pipe super.pandoc [
     dontCheck # test errors in "jats-writer" possibly fixed in newer release
     # Test output changes with newer version of texmath
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 9a4d5af4380b..cdc142711bce 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -63,7 +63,6 @@ extra-packages:
   - Cabal-syntax == 3.12.*
   - Cabal-syntax == 3.14.*
   - Cabal-syntax == 3.16.*              # version required for cabal-install and other packages
-  - commonmark-pandoc < 0.2.3           # 2025-04-06: Needed for pandoc 3.6
   - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
   - fourmolu == 0.14.0.0                # 2023-11-13: for ghc-lib-parser 9.6 compat
   - fourmolu == 0.16.0.0                # 2025-01-27: for ghc 9.10 compat
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a831f28040d8..29e6a1812e79 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -151021,32 +151021,6 @@ self: {
     }
   ) { };
 
-  "commonmark-pandoc_0_2_2_3" = callPackage (
-    {
-      mkDerivation,
-      base,
-      commonmark,
-      commonmark-extensions,
-      pandoc-types,
-      text,
-    }:
-    mkDerivation {
-      pname = "commonmark-pandoc";
-      version = "0.2.2.3";
-      sha256 = "1jjsagf4gcbvzn89abwrczr8xprqnp0mn7bjw3m5lf34nbnd2dza";
-      libraryHaskellDepends = [
-        base
-        commonmark
-        commonmark-extensions
-        pandoc-types
-        text
-      ];
-      description = "Bridge between commonmark and pandoc AST";
-      license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
   "commonmark-pandoc" = callPackage (
     {
       mkDerivation,
