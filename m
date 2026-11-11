From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tiny-wii-backup-manager: modernize
Date: Wed, 11 Nov 2026 15:18:12 +0000
Message-ID: <586767.patch.87403a90b182@nixpkgs.nixlore.dev>
In-Reply-To: <586767@nixpkgs.nixlore.dev>
References: <586767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586767/commits/87403a90b1826fe7460c0e4a9885d0bf66037ec4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ti/tiny-wii-backup-manager/package.nix    | 49 +++++--------------
 1 file changed, 11 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index 1816f7b171ae..6bfb2a3a5f71 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -1,36 +1,31 @@
 {
   lib,
   fetchFromGitHub,
-  rustPlatform,
-  makeWrapper,
-  pkg-config,
-
   aws-lc,
-  dbus,
-  fontconfig,
-  libGL,
   libx11,
   libxcb,
   libxcursor,
-  libxext,
   libxi,
-  libxinerama,
   libxkbcommon,
-  libxrandr,
+  makeBinaryWrapper,
+  nix-update-script,
   openssl,
+  pkg-config,
+  rustPlatform,
   vulkan-loader,
   wayland,
   xdg-utils,
   zenity,
   zstd,
-
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tiny-wii-backup-manager";
   version = "6.2.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "mq1";
     repo = "TinyWiiBackupManager";
@@ -38,32 +33,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-df4MYTBiDDaFNfCakJ68Xjjnvbw23zixoSi9ZW5F7Js=";
   };
 
-  cargoHash = "sha256-ljildHQccDyZlbJyrS38FZLY2bgDomkwHHTAJ6JdHQ4=";
-
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
   ];
 
   buildInputs = [
     aws-lc
-    dbus
-    fontconfig
-    libGL
-    libx11
-    libxcb
-    libxcursor
-    libxext
-    libxi
-    libxinerama
-    libxkbcommon
-    libxrandr
     openssl
-    vulkan-loader
-    wayland
     zstd
   ];
 
+  cargoHash = "sha256-ljildHQccDyZlbJyrS38FZLY2bgDomkwHHTAJ6JdHQ4=";
+
   # Upstream does not currently ship tests.
   doCheck = false;
 
@@ -85,18 +67,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       } \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
-          dbus
-          fontconfig
-          libGL
           libx11
           libxcb
           libxcursor
-          libxext
           libxi
-          libxinerama
           libxkbcommon
-          libxrandr
-          openssl
           vulkan-loader
           wayland
         ]
@@ -105,15 +80,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Tiny game backup and homebrew app manager for the Wii";
     homepage = "https://github.com/mq1/TinyWiiBackupManager";
     changelog = "https://github.com/mq1/TinyWiiBackupManager/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ yisraeldov ];
-    mainProgram = "TinyWiiBackupManager";
     platforms = lib.platforms.linux;
+    mainProgram = "TinyWiiBackupManager";
   };
 })
