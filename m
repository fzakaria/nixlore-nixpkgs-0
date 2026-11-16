From: "Henri Peurasaari" <henri.peurasaari@alumni.helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 21:24:41 +0000
Message-ID: <589181.patch.760b3431df9d@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181/commits/760b3431df9d71e4234a6e80b1c16b9a91408337
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Underlying UI library was changed in 0.29.0, which caused a change in
dependencies. Two less impactful patch versions were released soon
after. GUI patching was also moved to `wrapGAppsHook3` now that it is
applicable to use with the program.

https://github.com/KonaeAkira/raphael-rs/releases/tag/v0.29.0
---
 pkgs/by-name/ra/raphael-xiv/package.nix | 55 ++++++++++++-------------
 1 file changed, 27 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
index e4469a5230f1..b5d809d3556a 100644
--- a/pkgs/by-name/ra/raphael-xiv/package.nix
+++ b/pkgs/by-name/ra/raphael-xiv/package.nix
@@ -1,50 +1,55 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
-  libGL,
-  libxkbcommon,
-  wayland,
+  pkg-config,
+  openssl,
+  glib,
+  gdk-pixbuf,
+  cairo,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
+  xdotool,
   libx11,
-  libxcursor,
-  libxi,
-  vulkan-loader,
   copyDesktopItems,
   makeDesktopItem,
+  wrapGAppsHook3,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raphael-xiv";
-  version = "0.28.6";
+  version = "0.29.2";
 
   src = fetchFromGitHub {
     owner = "KonaeAkira";
     repo = "raphael-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YsHOakC1lSwozEO3I5RqPIYuoxNFOvoOrb81dexv9qc=";
+    hash = "sha256-NYxm/Yzjk25wDs+BniknOjT4g5E9hEcH3C3PLYzWHtM=";
   };
 
-  cargoHash = "sha256-CRGBPDt3fCDfmSTY6sPzBU9YocJ5G5wewQ5P6eFZlV0=";
+  cargoHash = "sha256-FjmKmC6yggzSXGY9ykojFoat9jd5ZPXDoM9uOEC3gTg=";
 
   nativeBuildInputs = [
     copyDesktopItems
+    pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
-    libGL
-    libxkbcommon
+    glib
+    gdk-pixbuf
+    cairo
+    gtk3
+    libsoup_3
+    webkitgtk_4_1
+    openssl
+    xdotool
     libx11
-    libxcursor
-    libxi
-    vulkan-loader
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wayland
   ];
 
   cargoBuildFlags = [
     "--package"
-    "raphael-xiv"
+    "raphael-gui"
     "--package"
     "raphael-cli"
   ];
@@ -54,18 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp assets/favicon-64x64.png "$out/share/icons/hicolor/64x64/apps/raphael-xiv.png"
   '';
 
-  # The GUI application needs most of the buildInputs at runtime, with the exception of libGL
-  postFixup = ''
-    patchelf --set-rpath "${lib.makeLibraryPath (lib.lists.remove libGL finalAttrs.buildInputs)}" \
-      "$out/bin/raphael-xiv"
-  '';
-
   __structuredAttrs = true;
 
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.pname;
-      exec = "raphael-xiv";
+      exec = "raphael-gui";
       icon = "raphael-xiv";
       desktopName = "Raphael XIV";
       comment = finalAttrs.meta.description;
@@ -78,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/KonaeAkira/raphael-rs/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hekazu ];
-    mainProgram = "raphael-xiv";
-    platforms = lib.platforms.all;
+    mainProgram = "raphael-gui";
+    platforms = lib.platforms.linux;
   };
 })
