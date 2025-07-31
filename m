From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] haskellPackages.pandoc-crossref: 0.3.19 -> 0.3.20
Date: Thu, 31 Jul 2025 10:48:26 +0000
Message-ID: <429810.patch.809f22983b79@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/809f22983b7929c78bed270adae1a838fcaeeb73
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build yet due to constraint issues, but at least is the correct
version for pandoc >= 3.7.
---
 .../haskell-modules/configuration-common.nix  |  5 +-
 .../configuration-hackage2nix/main.yaml       |  2 -
 .../haskell-modules/hackage-packages.nix      | 94 -------------------
 3 files changed, 3 insertions(+), 98 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8b28c5d8f005..5c6cb857b2d1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -815,8 +815,9 @@ with haskellLib;
     sha256 = "sha256-EAyTVkAqCvJ0lRD0+q/htzBJ8iD5qP47j5i2fKhRrlw=";
   }) super.xml-picklers;
 
-  # 2024-05-18: Upstream tests against a different pandoc version
-  pandoc-crossref = dontCheck super.pandoc-crossref;
+  # 2025-08-03: Too strict bounds on open-browser, data-default and containers
+  # https://github.com/lierdakil/pandoc-crossref/issues/478
+  pandoc-crossref = doJailbreak super.pandoc-crossref;
 
   # 2022-01-29: Tests require package to be in ghc-db.
   aeson-schemas = dontCheck super.aeson-schemas;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 63ad87a892e9..985e75fe20b6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -33,8 +33,6 @@ default-package-overrides:
   - hnix-store-remote < 0.7
   # 2025-01-17: need to match stackage version of hosc
   - hsc3 < 0.21
-  # 2025-06-11: last version that supports pandoc == 3.6.* which is prescribed by LTS 23
-  - pandoc-crossref < 0.3.20
 # keep-sorted end
 
 # keep-sorted start skip_lines=1 case=no numeric=yes
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index eb1cf69c091c..c44a610f39a3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -495907,99 +495907,6 @@ self: {
   ) { };
 
   "pandoc-crossref" = callPackage (
-    {
-      mkDerivation,
-      base,
-      containers,
-      criterion,
-      data-default,
-      deepseq,
-      directory,
-      filepath,
-      gitrev,
-      hspec,
-      microlens,
-      microlens-ghc,
-      microlens-mtl,
-      microlens-th,
-      mtl,
-      open-browser,
-      optparse-applicative,
-      pandoc,
-      pandoc-cli,
-      pandoc-types,
-      syb,
-      template-haskell,
-      temporary,
-      text,
-      utility-ht,
-    }:
-    mkDerivation {
-      pname = "pandoc-crossref";
-      version = "0.3.19";
-      sha256 = "0zzdnv8prz1jkksrmfr3gz23483mkbj1vkjpxda97qld3n8zkdhb";
-      isLibrary = true;
-      isExecutable = true;
-      enableSeparateDataOutput = true;
-      libraryHaskellDepends = [
-        base
-        containers
-        data-default
-        directory
-        filepath
-        microlens
-        microlens-ghc
-        microlens-mtl
-        microlens-th
-        mtl
-        pandoc
-        pandoc-types
-        syb
-        template-haskell
-        text
-        utility-ht
-      ];
-      executableHaskellDepends = [
-        base
-        deepseq
-        gitrev
-        open-browser
-        optparse-applicative
-        pandoc
-        pandoc-types
-        template-haskell
-        temporary
-        text
-      ];
-      testHaskellDepends = [
-        base
-        containers
-        data-default
-        directory
-        filepath
-        hspec
-        microlens
-        mtl
-        pandoc
-        pandoc-types
-        text
-      ];
-      testToolDepends = [ pandoc-cli ];
-      benchmarkHaskellDepends = [
-        base
-        criterion
-        pandoc
-        pandoc-types
-        text
-      ];
-      doHaddock = false;
-      description = "Pandoc filter for cross-references";
-      license = lib.licenses.gpl2Only;
-      mainProgram = "pandoc-crossref";
-    }
-  ) { };
-
-  "pandoc-crossref_0_3_20" = callPackage (
     {
       mkDerivation,
       base,
@@ -496088,7 +495995,6 @@ self: {
       doHaddock = false;
       description = "Pandoc filter for cross-references";
       license = lib.licenses.gpl2Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "pandoc-crossref";
     }
   ) { };
