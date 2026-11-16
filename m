From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 23:34:13 +0000
Message-ID: <589181.c6932652470@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6932652470
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... how about we remove it altogether? I just tried without it and it's seemingly working... Does this work for you?

EDIT: I wonder if we even need the X/libGL/Wayland inputs at all.

``` patch
diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
index 6b2f23ea2f11..42a8abccf0ee 100644
--- a/pkgs/by-name/ra/raphael-xiv/package.nix
+++ b/pkgs/by-name/ra/raphael-xiv/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
   openssl,
   glib,
-  glibc,
   gdk-pixbuf,
   cairo,
   gtk3,
@@ -22,13 +20,14 @@
   vulkan-loader,
   copyDesktopItems,
   makeDesktopItem,
-  makeWrapper,
-  autoPatchelfHook,
+  wrapGAppsHook3,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raphael-xiv";
   version = "0.29.2";

+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "KonaeAkira";
     repo = "raphael-rs";
@@ -41,29 +40,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
-    openssl.dev
-    makeWrapper
-    autoPatchelfHook
+    wrapGAppsHook3
   ];

   buildInputs = [
     glib
-    glibc
     gdk-pixbuf
     cairo
     gtk3
     libsoup_3
+    openssl
     webkitgtk_4_1
     xdotool
     libGL
     libxkbcommon
+    wayland
     libx11
     libxcursor
     libxi
     vulkan-loader
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wayland
   ];

   cargoBuildFlags = [
@@ -78,15 +73,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp assets/favicon-64x64.png "$out/share/icons/hicolor/64x64/apps/raphael-xiv.png"
   '';

-  postFixup = ''
-    wrapProgram $out/bin/raphael-gui \
-      --set XDG_DATA_DIRS "${gtk3}/share/gsettings-schemas/${gtk3.name}/"
-  '';
-
-  __structuredAttrs = true;
-
-  PKG_CONFIG_PATH = "${lib.getDev openssl}/lib/pkgconfig";
-
   desktopItems = [
     (makeDesktopItem {
       name = finalAttrs.pname;
@@ -104,6 +90,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hekazu ];
     mainProgram = "raphael-gui";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
```
