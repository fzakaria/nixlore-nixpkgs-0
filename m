From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Sun, 25 Oct 2026 23:58:30 +0000
Message-ID: <578893.c6405184046@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6405184046
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `maintainers/scripts/haskell/regenerate-hackage-packages.sh` against current master (05d7bc7e064a495671d0e17366fbf29e21dfb436), I get the following diff:

```diff
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 3c0778f58658..32aa368f7780 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -4,50 +4,186 @@
 # depend on a dependency marked as broken.
 dont-distribute-packages:
 
+ - 2captcha
+ - 3d-graphics-examples
+ - 3dmodels
  - 4Blocks
  - a-piece-of-flake
  - a50
+ - AAI
+ - aasam
+ - abacate
  - abcBridge
+ - abcnotation
+ - abeson
(truncated thousands of lines to reduce noise)
  - zwirn
+ - zwirn-core
+ - zxcvbn-dvorak
+ - zydiskell
+ - zyre2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7464813ddf49..b920c08a7727 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -81949,6 +81949,7 @@ self: {
       ];
       description = "Perform refactorings specified by the refact library";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "refactor";
     }
   ) { };
@@ -236126,6 +236127,7 @@ self: {
       ];
       description = "First class accessor labels implemented as lenses";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -446811,7 +446813,7 @@ self: {
     {
       mkDerivation,
       base,
-      lua5_4,
+      lua,
       tasty,
       tasty-hunit,
     }:
@@ -446824,7 +446826,7 @@ self: {
         "-f-use-pkgconfig"
       ];
       libraryHaskellDepends = [ base ];
-      librarySystemDepends = [ lua5_4 ];
+      librarySystemDepends = [ lua ];
       testHaskellDepends = [
         base
         tasty
@@ -446833,7 +446835,7 @@ self: {
       description = "Lua, an embeddable scripting language";
       license = lib.meta.getLicenseFromSpdxId "MIT";
     }
-  ) { inherit (pkgs) lua5_4; };
+  ) { lua = null; };
 
   lua-arbitrary = callPackage (
     {

```
