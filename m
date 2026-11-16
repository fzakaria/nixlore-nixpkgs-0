From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 23:18:17 +0000
Message-ID: <589181.r5929630900@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#pullrequestreview-5929630900
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you apply these changes? Seems to launch and work properly, but I can't verify for sure.

- `wrapGAppsHook3` does what [`af32cf6` (this PR)](https://github.com/NixOS/nixpkgs/pull/589181/changes/af32cf6eeb22329989c6647cf342c5844527ab56) does
- Removed unneeded inputs. They're brought in already.
- Using patchelf instead of wrapProgram.

``` patch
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
@@ -22,13 +20,25 @@
   vulkan-loader,
   copyDesktopItems,
   makeDesktopItem,
-  makeWrapper,
-  autoPatchelfHook,
+  wrapGAppsHook3,
 }:
+let
+  rpathLibs = [
+    libGL
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    vulkan-loader
+  ];
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raphael-xiv";
   version = "0.29.2";

+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "KonaeAkira";
     repo = "raphael-rs";
@@ -41,30 +51,20 @@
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
-    libGL
-    libxkbcommon
-    libx11
-    libxcursor
-    libxi
-    vulkan-loader
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wayland
-  ];
+  ++ rpathLibs;

   cargoBuildFlags = [
     "--package"
@@ -78,14 +78,11 @@
     cp assets/favicon-64x64.png "$out/share/icons/hicolor/64x64/apps/raphael-xiv.png"
   '';

-  postFixup = ''
-    wrapProgram $out/bin/raphael-gui \
-      --set XDG_DATA_DIRS "${gtk3}/share/gsettings-schemas/${gtk3.name}/"
+  postInstall = ''
+    patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/raphael-gui
   '';

-  __structuredAttrs = true;
-
-  PKG_CONFIG_PATH = "${lib.getDev openssl}/lib/pkgconfig";
+  dontPatchELF = true;

   desktopItems = [
     (makeDesktopItem {
@@ -104,6 +101,6 @@
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hekazu ];
     mainProgram = "raphael-gui";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
```
