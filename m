From: "llamato" <tguessbacher@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fourmolu: 0.19.0.1 -> 0.21.0.0
Date: Thu, 03 Dec 2026 22:52:39 +0000
Message-ID: <597242.patch.60f2bfd2a461@nixpkgs.nixlore.dev>
In-Reply-To: <597242@nixpkgs.nixlore.dev>
References: <597242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597242/commits/60f2bfd2a4619664d56e6978ecd8c48759d5c6d7
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix     | 16 +++++++---------
 .../haskell-modules/hackage-packages.nix         | 12 ++++++++----
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 448bc7325527..caa54f773199 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -272,14 +272,6 @@ with haskellLib;
       lib.mapAttrs (_: pkg: pkg.overrideScope hls_overlay) (
         super
         // {
-          # Work around test suite not finding executable due to https://github.com/haskell/cabal/issues/11598
-          fourmolu = appendPatches [
-            (pkgs.fetchpatch {
-              name = "fourmolu-absolute-build-tool-paths.patch";
-              url = "https://github.com/fourmolu/fourmolu/commit/9217bc926ab80d20b815f0486be2184db07df4fc.patch";
-              hash = "sha256-ANzuKy5WfWCGZ7HFVBpTtuyUqzFfef/xR/v1KiyJEX4=";
-            })
-          ] super.fourmolu;
 
           haskell-language-server = lib.pipe super.haskell-language-server [
             dontCheck
@@ -296,13 +288,19 @@ with haskellLib;
       )
     )
     hlint
-    fourmolu
     ormolu
     haskell-language-server
     hls-plugin-api
     ghcide
     ;
 
+
+  # fourmolu 0.21 needs Cabal-syntax >=3.16 && <3.17
+  fourmolu = super.fourmolu.override {
+    Cabal-syntax = self.Cabal-syntax_3_16_1_0;
+    ghc-lib-parser = self.ghc-lib-parser_9_14_1_20251220;
+  };
+
   # For -f-auto see cabal.project in haskell-language-server.
   ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser (
     disableCabalFlag "auto" super.ghc-lib-parser-ex
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index da2c34927a80..f3ef5d184248 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -250183,12 +250183,12 @@ self: {
     }:
     mkDerivation {
       pname = "fourmolu";
-      version = "0.19.0.1";
-      sha256 = "1xawjckgf1jsdkdscmfnlqazx0lidbpwy3qjf94by48ld3vpyywm";
-      revision = "1";
-      editedCabalFile = "0lzbxm7qz5yg187mzhw05acpa96fjfln35j1s9skvgs2209zjii3";
+      version = "0.21.0.0";
+      sha256 = "sha256-2zIXFaoI0k+/WCdt1vcFkR1c7QfAA3nprRDAmqoGQHg=";
+
       isLibrary = true;
       isExecutable = true;
+
       libraryHaskellDepends = [
         aeson
         ansi-terminal
@@ -250225,6 +250225,7 @@ self: {
         unliftio
         yaml
       ];
+
       testHaskellDepends = [
         base
         bytestring
@@ -250248,10 +250249,13 @@ self: {
         yaml
       ];
       testToolDepends = [ hspec-discover ];
+      
+      homepage = "https://github.com/fourmolu/fourmolu";
       description = "A formatter for Haskell source code";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
       mainProgram = "fourmolu";
     }
+
   ) { };
 
   fourmolu_0_20_1_0 = callPackage (
