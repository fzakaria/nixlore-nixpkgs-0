From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.20.0 -> 0.21.0
Date: Sat, 05 Dec 2026 13:36:15 +0000
Message-ID: <597929.patch.c75758373ac7@nixpkgs.nixlore.dev>
In-Reply-To: <597929@nixpkgs.nixlore.dev>
References: <597929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597929/commits/c75758373ac7d3824a32254e319ee2a34f1af1d8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgaiser/moonshine/compare/v0.20.0...v0.21.0

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.21.0
---
 nixos/modules/services/networking/moonshine.nix |  8 +++++---
 pkgs/by-name/mo/moonshine/package.nix           | 14 +++++++-------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index 057f172a1499..816d6a1ccb35 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -29,21 +29,22 @@ in
     settings = lib.mkOption {
       type = tomlFormat.type;
       default = { };
-      example = lib.literalExpression ''
+      example = lib.literalExpression /* nix */ ''
         {
           name = "my-desktop";
           address = "0.0.0.0";
           application = [
             {
               title = "Steam";
-              command = [ "steam" "steam://open/bigpicture" ];
+              command = [ "steam" "-steamos3" "steam://open/bigpicture" ];
+              steam_integration = true;
             }
           ];
           application_scanner = [
             {
               type = "steam";
               library = "$HOME/.local/share/Steam";
-              command = [ "steam" "-bigpicture" "steam://rungameid/{game_id}" ];
+              command = [ "steam" "-steamos3" "-bigpicture" "steam://rungameid/{game_id}" ];
             }
           ];
         }
@@ -124,6 +125,7 @@ in
     boot.kernelModules = [
       "uinput"
       "uhid"
+      "cuse" # used by Moonshine's uinput proxy
     ];
 
     environment.systemPackages = [ cfg.package ];
diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index 5d447ac0940a..a5ee19c904e3 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -40,18 +40,18 @@ let
 
   ferriscope-wsi = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "ferriscope-wsi";
-    version = "0.2.2";
+    version = "0.4.0";
 
     src = fetchFromGitHub {
       owner = "hgaiser";
       repo = "ferriscope";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-f0yhxc3kNgnx2Iklrb+vNoGXS3WIzJEyOkxQjkAQ1Qw=";
+      hash = "sha256-TY+ylNiyZwKPeFs1tfgq2hbV72a+41gyyM5eqrx9f4k=";
     };
 
     __structuredAttrs = true;
 
-    cargoHash = "sha256-hAE3eEX59c0l+nWwhsAXtLFlkqcBCvvJFS+6Bk7aLMs=";
+    cargoHash = "sha256-ZxqfGRtFpFV2O94CpdGNuj6ROs1FSOmIuafqUbG8Wuw=";
 
     nativeBuildInputs = [
       pkg-config
@@ -96,18 +96,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P0VKPqFolIStYrZtWKRH3jUZAeK51jeW1Z2v6ekQRbs=";
+    hash = "sha256-u2qT68DO14XmL37i87YlkIb/oeICV+rGlIQfuWn3Vvs=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-Qwi68mC49O40cvtr9WV5F9+Re98d0Nhxpb3/VqNSFxo=";
+  cargoHash = "sha256-vHyFOb0cR7GVIJTbVAlXkuzEkTw/PKcp95PJSkJQ/4E=";
 
   cargoBuildFlags = [
     "-p"
@@ -144,7 +144,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     }
 
     grep -q 'hgaiser/ferriscope/${ferriscope-wsi.src.tag}' flake.nix || {
-      echo "ERROR: ferriscope-wsi tag needs update (must match flake.lock)"
+      echo "ERROR: ferriscope-wsi tag needs update (must match flake.nix)"
       exit 1
     }
 
