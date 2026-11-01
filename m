From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photocraft: 0.16.0 -> 0.21.0
Date: Sun, 01 Nov 2026 10:17:18 +0000
Message-ID: <581700.patch.06dc1ea19dea@nixpkgs.nixlore.dev>
In-Reply-To: <581700@nixpkgs.nixlore.dev>
References: <581700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581700/commits/06dc1ea19dea20aaa770035a10042a949d40bf05
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 88 ++++++--------------------
 1 file changed, 21 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index 1de6b7e302b3..5e1028746beb 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -2,13 +2,9 @@
   lib,
   stdenv,
   rustPlatform,
-  rustc,
   fetchFromGitHub,
   pkg-config,
-  patchelf,
   makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
   versionCheckHook,
   craft-fonts,
   dbus,
@@ -37,7 +33,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "photocraft";
-  version = "0.16.0";
+  version = "0.21.0";
 
   __structuredAttrs = true;
 
@@ -45,10 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "photocraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uaZmzQb4B1zZ2XrZHjHzI/uEVGdoYRFeh10GHIxzjDA=";
+    hash = "sha256-TjW9nhq234RDe1fbb7oElMZwKwmDY+0UBNZvqUjdgJI=";
   };
 
-  cargoHash = "sha256-O1tUKAWSvLmOEUbpVub8bczHpoXH6XxXKSPGRVkjsHs=";
+  cargoHash = "sha256-u6hM6QTbRwbiuc24hGiQRv2Wsh70Wg07yZM1IQGVyUs=";
 
   cargoBuildFlags = [
     "--package=photocraft"
@@ -56,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    CRAFT_FONTS_DIR = "${craft-fonts}";
+    CRAFT_FONTS_DIR = craft-fonts;
     CRAFT_FONTS_REQUIRED = "1";
   };
 
@@ -65,71 +61,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=photocraft-cli"
   ];
 
+  # The Nix sandbox hides the memory cgroup, so upstream treats available RAM as 0
+  # and refuses PSD imports (PsdImportBudget limit 0).
+  checkFlags = [
+    "--skip=convert_opens_a_raw_at_the_raw_defaults_resolution"
+    "--skip=tiff_output_is_flat_unless_tiff_layers_is_given"
+    "--skip=info_detail_adds_text_runs_and_antialiasing"
+    "--skip=edited_psd_roundtrip_is_checked_and_bad_expectations_fail"
+  ];
+
   nativeBuildInputs = [
     pkg-config
-    patchelf
     makeWrapper
-    copyDesktopItems
   ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "ai.storyteller.photocraft";
-      desktopName = "PhotoCraft";
-      genericName = "Image Editor";
-      comment = "Edit photos and layered PSD documents";
-      exec = "photocraft %F";
-      tryExec = "photocraft";
-      icon = "ai.storyteller.photocraft";
-      terminal = false;
-      startupNotify = false;
-      startupWMClass = "ai.storyteller.photocraft";
-      categories = [
-        "Graphics"
-        "2DGraphics"
-        "RasterGraphics"
-        "Photography"
-      ];
-      keywords = [
-        "photo"
-        "image"
-        "editor"
-        "psd"
-        "layers"
-        "retouch"
-        "paint"
-      ];
-      mimeTypes = [
-        "application/x-krita"
-        "application/x-photocraft"
-        "image/avif"
-        "image/bmp"
-        "image/gif"
-        "image/jpeg"
-        "image/openraster"
-        "image/png"
-        "image/qoi"
-        "image/tiff"
-        "image/vnd.adobe.photoshop"
-        "image/vnd.microsoft.icon"
-        "image/vnd.radiance"
-        "image/webp"
-        "image/x-exr"
-        "image/x-icon"
-        "image/x-paintnet"
-        "image/x-portable-anymap"
-        "image/x-portable-bitmap"
-        "image/x-portable-graymap"
-        "image/x-portable-pixmap"
-        "image/x-psb"
-        "image/x-psd"
-        "image/x-tga"
-      ];
-    })
-  ];
+  # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
+  postPatch = ''
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+  '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/linux/ai.storyteller.photocraft.mime.xml $out/share/mime/packages/ai.storyteller.photocraft.xml
+    install -Dm644 packaging/linux/ai.storyteller.photocraft.desktop \
+      $out/share/applications/ai.storyteller.photocraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.photocraft.mime.xml \
+      $out/share/mime/packages/ai.storyteller.photocraft.xml
     mkdir -p $out/share/icons
     cp -R assets/app-icon/hicolor $out/share/icons/
   '';
@@ -167,6 +122,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ];
     maintainers = with lib.maintainers; [ cleboost ];
     mainProgram = "photocraft";
-    platforms = rustc.meta.platforms;
   };
 })
