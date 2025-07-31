From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] haskellPackages.htree: drop unnecessary version constraint
Date: Thu, 31 Jul 2025 10:48:21 +0000
Message-ID: <429810.patch.29279dd6fbd1@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/29279dd6fbd1ccd47efac5d51984aadca588fa84
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use the latest version by default now. Note that this will BREAK
htree for GHC < 9.10.
---
 .../configuration-ghc-9.10.x.nix              |  1 -
 .../configuration-ghc-9.12.x.nix              |  1 -
 .../configuration-hackage2nix/main.yaml       |  2 --
 .../haskell-modules/hackage-packages.nix      | 32 -------------------
 4 files changed, 36 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index c62d49e3ab19..be0c60ea5573 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -77,7 +77,6 @@ in
   ghc-lib = doDistribute self.ghc-lib_9_10_2_20250515;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250515;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
-  htree = doDistribute self.htree_0_2_0_0;
   ormolu = doDistribute self.ormolu_0_7_7_0;
   stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 14b04a92bfe6..4e463124bec0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -73,7 +73,6 @@ with haskellLib;
   # Hand pick versions that are compatible with ghc 9.12 and base 4.21
   #
 
-  htree = doDistribute self.htree_0_2_0_0;
   extensions = doDistribute self.extensions_0_1_0_3;
   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 6e7fd31f8329..965eacaccec5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -37,8 +37,6 @@ default-package-overrides:
   - hnix-store-remote < 0.7
   # 2025-01-17: need to match stackage version of hosc
   - hsc3 < 0.21
-  # 2024-12-31: last version that's compatible with GHC < 9.9
-  - htree < 0.2.0.0
   # 2025-06-11: last version that supports pandoc == 3.6.* which is prescribed by LTS 23
   - pandoc-crossref < 0.3.20
 # keep-sorted end
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 626f9a6cc8fc..314e648e704d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -356565,37 +356565,6 @@ self: {
   ) { };
 
   "htree" = callPackage (
-    {
-      mkDerivation,
-      base,
-      containers,
-      hspec,
-      QuickCheck,
-      quickcheck-instances,
-      template-haskell,
-      th-compat,
-    }:
-    mkDerivation {
-      pname = "htree";
-      version = "0.1.1.0";
-      sha256 = "1m95win8gy5h2343pa2zjij9v092az0fdq3xc3qsfycs6f1w06id";
-      libraryHaskellDepends = [ base ];
-      testHaskellDepends = [
-        base
-        containers
-        hspec
-        QuickCheck
-        quickcheck-instances
-        template-haskell
-        th-compat
-      ];
-      description = "a library to build and work with heterogeneous, type level indexed rose trees";
-      license = lib.licenses.agpl3Plus;
-      maintainers = [ lib.maintainers.mangoiv ];
-    }
-  ) { };
-
-  "htree_0_2_0_0" = callPackage (
     {
       mkDerivation,
       base,
@@ -356622,7 +356591,6 @@ self: {
       ];
       description = "a library to build and work with heterogeneous, type level indexed rose trees";
       license = lib.licenses.agpl3Plus;
-      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.mangoiv ];
     }
   ) { };
