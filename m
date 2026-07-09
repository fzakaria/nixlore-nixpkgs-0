From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jay: 1.13.0 -> 1.14.0
Date: Thu, 09 Jul 2026 14:56:46 +0000
Message-ID: <540020.patch.d6c525bd7160@nixpkgs.nixlore.dev>
In-Reply-To: <540020@nixpkgs.nixlore.dev>
References: <540020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540020/commits/d6c525bd716043571afe31fd4ff69ad8034938cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mahkoh/jay/releases/tag/v1.14.0
(cherry picked from commit c21cf4ed21951131c9b25ca17e817aeebd80c895)
---
 pkgs/by-name/ja/jay/package.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
index 205581101442..489402e85099 100644
--- a/pkgs/by-name/ja/jay/package.nix
+++ b/pkgs/by-name/ja/jay/package.nix
@@ -2,33 +2,34 @@
   lib,
   stdenv,
   rustPlatform,
+  autoPatchelfHook,
   fetchFromGitHub,
+  installShellFiles,
   libGL,
-  libinput,
-  pkgconf,
-  xkeyboard_config,
   libgbm,
+  libglvnd,
+  libinput,
+  nix-update-script,
   pango,
+  pkgconf,
+  sqlite,
   udev,
-  libglvnd,
   vulkan-loader,
-  autoPatchelfHook,
-  installShellFiles,
-  nix-update-script,
+  xkeyboard_config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jay";
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "mahkoh";
     repo = "jay";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-tC2V1BgUGsUMpZsKXjFSS8Mp28LrNI/QNu761zpgAkc=";
+    sha256 = "sha256-bdvcGO1E9fkmKiXQxc3nvISwjIAegY8g37HmxXolsmU=";
   };
 
-  cargoHash = "sha256-96vCkZR/8dgZH0hJPeKzP7jQZ41W7XTi9yMnxFaIhoY=";
+  cargoHash = "sha256-5yjMPDh7liaa9+KntfdCzUXz4vWzTcAhFmXrnVZ+pjM=";
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -38,16 +39,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libGL
-    xkeyboard_config
     libgbm
+    libinput
     pango
+    sqlite
     udev
-    libinput
+    vulkan-loader
+    xkeyboard_config
   ];
 
   runtimeDependencies = [
     libglvnd
-    vulkan-loader
   ];
 
   checkFlags = [
