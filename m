From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] haskellPackages.diagrams-input: 0.1.3.1 -> 0.1.5
Date: Thu, 31 Jul 2025 10:48:23 +0000
Message-ID: <429810.patch.84ece926a657@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/84ece926a6577cc97a9f9897d217b80e73626417
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The necessary data-default version is now part of Stackage.
---
 .../configuration-hackage2nix/main.yaml       |  2 -
 .../haskell-modules/hackage-packages.nix      | 72 -------------------
 2 files changed, 74 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 965eacaccec5..943c5101761d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -26,8 +26,6 @@
 # keep-sorted start skip_lines=1 case=no numeric=yes
 default-package-overrides:
   - chs-cabal == 0.1.1.2 # matches Cabal 3.12 (GHC 9.10)
-  # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
-  - diagrams-input < 0.1.4
   - extensions == 0.1.0.2 # matches Cabal 3.12 (GHC 9.10)
   # 2021-11-09: ghc-bignum is bundled starting with 9.0.1; only 1.0 builds with GHCs prior to 9.2.1
   - ghc-bignum == 1.0
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 314e648e704d..cf9c458220e1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -190345,77 +190345,6 @@ self: {
   ) { };
 
   "diagrams-input" = callPackage (
-    {
-      mkDerivation,
-      attoparsec,
-      base,
-      base64-bytestring,
-      blaze-builder,
-      blaze-markup,
-      bytestring,
-      colour,
-      conduit,
-      conduit-extra,
-      containers,
-      css-text,
-      data-default,
-      diagrams-core,
-      diagrams-lib,
-      digits,
-      either,
-      JuicyPixels,
-      linear,
-      resourcet,
-      semigroups,
-      split,
-      system-filepath,
-      text,
-      transformers,
-      unordered-containers,
-      vector,
-      xml-conduit,
-      xml-types,
-    }:
-    mkDerivation {
-      pname = "diagrams-input";
-      version = "0.1.3.1";
-      sha256 = "1xnpgw1dkfa28l03g5cp24khzmb96vv6ws985sxi472ig76ygfwd";
-      libraryHaskellDepends = [
-        attoparsec
-        base
-        base64-bytestring
-        blaze-builder
-        blaze-markup
-        bytestring
-        colour
-        conduit
-        conduit-extra
-        containers
-        css-text
-        data-default
-        diagrams-core
-        diagrams-lib
-        digits
-        either
-        JuicyPixels
-        linear
-        resourcet
-        semigroups
-        split
-        system-filepath
-        text
-        transformers
-        unordered-containers
-        vector
-        xml-conduit
-        xml-types
-      ];
-      description = "Parse raster and SVG files for diagrams";
-      license = lib.licenses.bsd3;
-    }
-  ) { };
-
-  "diagrams-input_0_1_5" = callPackage (
     {
       mkDerivation,
       attoparsec,
@@ -190483,7 +190412,6 @@ self: {
       ];
       description = "Parse raster and SVG files for diagrams";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
