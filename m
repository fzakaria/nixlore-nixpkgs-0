From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.21.0 -> 0.22.0, fix controller input
Date: Mon, 07 Dec 2026 17:42:43 +0000
Message-ID: <598843.patch.7ae44f0abc80@nixpkgs.nixlore.dev>
In-Reply-To: <598843@nixpkgs.nixlore.dev>
References: <598843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598843/commits/7ae44f0abc804568873f746e95827c73f18ca659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.22.0
Diff: https://github.com/hgaiser/moonshine/compare/v0.21.0...v0.22.0
---
 .../modules/services/networking/moonshine.nix  | 18 ++++++++++++------
 pkgs/by-name/mo/moonshine/package.nix          | 12 ++++++------
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index 816d6a1ccb35..b1d2e53d7650 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -123,17 +123,20 @@ in
     ];
 
     boot.kernelModules = [
-      "uinput"
       "uhid"
       "cuse" # used by Moonshine's uinput proxy
     ];
 
     environment.systemPackages = [ cfg.package ];
 
-    # Make the implicit WSI Vulkan layer available to launched applications.
-    hardware.graphics = {
-      enable = true;
-      extraPackages = [ cfg.package ];
+    hardware = {
+      # Make the implicit WSI Vulkan layer available to launched applications.
+      graphics = {
+        enable = true;
+        extraPackages = [ cfg.package ];
+      };
+
+      uinput.enable = true;
     };
 
     networking.firewall.interfaces = lib.genAttrs cfg.firewallInterfaces (_: {
@@ -174,7 +177,10 @@ in
       groups.moonshine = { };
       users.${cfg.user} = {
         linger = true;
-        extraGroups = [ "input" ];
+        extraGroups = [
+          "input"
+          "uinput"
+        ];
       };
     };
   };
diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index a5ee19c904e3..0039f1042c95 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -40,18 +40,18 @@ let
 
   ferriscope-wsi = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "ferriscope-wsi";
-    version = "0.4.0";
+    version = "0.5.1";
 
     src = fetchFromGitHub {
       owner = "hgaiser";
       repo = "ferriscope";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-TY+ylNiyZwKPeFs1tfgq2hbV72a+41gyyM5eqrx9f4k=";
+      hash = "sha256-HSxNXoUQab5WBqu3769TQzLAANiIeO9aAwpm/pVxLZM=";
     };
 
     __structuredAttrs = true;
 
-    cargoHash = "sha256-ZxqfGRtFpFV2O94CpdGNuj6ROs1FSOmIuafqUbG8Wuw=";
+    cargoHash = "sha256-HT1T/O4Us3PujUlODJ4pQVrNmds5ODlzYBmZiwo48E0=";
 
     nativeBuildInputs = [
       pkg-config
@@ -96,18 +96,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u2qT68DO14XmL37i87YlkIb/oeICV+rGlIQfuWn3Vvs=";
+    hash = "sha256-QWPioiMzNW/v6RN7zaVOf9WqH7mLelYOEY9UZZWe2Rw=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-vHyFOb0cR7GVIJTbVAlXkuzEkTw/PKcp95PJSkJQ/4E=";
+  cargoHash = "sha256-YE7rC2RwF3POOEtuDiL+cEeB6B29kUZSQ4Vuy5pArvk=";
 
   cargoBuildFlags = [
     "-p"
