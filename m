From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/73] haskellPackages.clash-lib-hedgehog: pin to 1.8.*
Date: Fri, 17 Apr 2026 12:29:30 +0000
Message-ID: <510883.patch.e2ccc0176666@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/e2ccc0176666dc4c0666636757951af3a22bff5c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to match clash-lib which is tracked by Stackage LTS.
---
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 578df8c43c5b..a24ddc7f296f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -26,6 +26,7 @@
 # keep-sorted start skip_lines=1 case=no numeric=yes
 default-package-overrides:
   - chs-cabal == 0.1.1.2 # matches Cabal 3.12 (GHC 9.10)
+  - clash-lib-hedgehog < 1.9 # needs to match clash-lib from Stackage
   # 2026-01-23: dataframe >= 0.3.3.7 uses random-1.3, which breaks dependency coherence on 25.11, whose default version is random-1.2
   # TODO: when (likely in 25.x) Stackage bumps random to 1.3, review
   - dataframe == 0.3.3.6
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index dbfadb74e4f6..3e66902a6b91 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -144954,6 +144954,53 @@ self: {
   ) { };
 
   clash-lib-hedgehog = callPackage (
+    {
+      mkDerivation,
+      base,
+      clash-lib,
+      containers,
+      data-binary-ieee754,
+      fakedata,
+      ghc,
+      ghc-typelits-knownnat,
+      ghc-typelits-natnormalise,
+      hedgehog,
+      hedgehog-fakedata,
+      mmorph,
+      mtl,
+      pretty-show,
+      primitive,
+      text,
+      transformers,
+    }:
+    mkDerivation {
+      pname = "clash-lib-hedgehog";
+      version = "1.8.5";
+      sha256 = "01zf26hglas4v1hxg6amsv4ckbp09zl6jfw28v65dpwsjzzwwv5g";
+      libraryHaskellDepends = [
+        base
+        clash-lib
+        containers
+        data-binary-ieee754
+        fakedata
+        ghc
+        ghc-typelits-knownnat
+        ghc-typelits-natnormalise
+        hedgehog
+        hedgehog-fakedata
+        mmorph
+        mtl
+        pretty-show
+        primitive
+        text
+        transformers
+      ];
+      description = "Hedgehog Generators for clash-lib";
+      license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
+    }
+  ) { };
+
+  clash-lib-hedgehog_1_10_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -144997,6 +145044,7 @@ self: {
       ];
       description = "Hedgehog Generators for clash-lib";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
