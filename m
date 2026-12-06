From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] haskellPackages.clash-lib-hedgehog: remove obsolete pin
Date: Sun, 06 Dec 2026 17:00:10 +0000
Message-ID: <598371.patch.59665c74c86b@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/59665c74c86be0c23a8abb948ce602775ac73c9d
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 48 -------------------
 2 files changed, 49 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 5a80aaf9d82d..8f17755d5a5b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -27,7 +27,6 @@
 default-package-overrides:
   # 2026-10-25: 0.7 needs Cabal-syntax 3.18, expected with GHC 10.0
   - cabal-install-parsers < 0.7
-  - clash-lib-hedgehog < 1.9 # needs to match clash-lib from Stackage
   # 2025-12-26: Needs to match egison-pattern-src from Stackage
   - egison-pattern-src-th-mode < 0.2.2
   # 2026-09-19: needs to match futhark-0.27.1
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21798ef04aec..5704ffe1786e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -148131,54 +148131,6 @@ self: {
   ) { };
 
   clash-lib-hedgehog = callPackage (
-    {
-      mkDerivation,
-      base,
-      clash-lib,
-      containers,
-      data-binary-ieee754,
-      fakedata,
-      ghc,
-      ghc-typelits-knownnat,
-      ghc-typelits-natnormalise,
-      hedgehog,
-      hedgehog-fakedata,
-      mmorph,
-      mtl,
-      pretty-show,
-      primitive,
-      text,
-      transformers,
-    }:
-    mkDerivation {
-      pname = "clash-lib-hedgehog";
-      version = "1.8.5";
-      sha256 = "01zf26hglas4v1hxg6amsv4ckbp09zl6jfw28v65dpwsjzzwwv5g";
-      libraryHaskellDepends = [
-        base
-        clash-lib
-        containers
-        data-binary-ieee754
-        fakedata
-        ghc
-        ghc-typelits-knownnat
-        ghc-typelits-natnormalise
-        hedgehog
-        hedgehog-fakedata
-        mmorph
-        mtl
-        pretty-show
-        primitive
-        text
-        transformers
-      ];
-      description = "Hedgehog Generators for clash-lib";
-      license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
-    }
-  ) { };
-
-  clash-lib-hedgehog_1_10_4 = callPackage (
     {
       mkDerivation,
       base,
