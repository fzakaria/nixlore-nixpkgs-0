From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludusavi: cleanup system dependencies
Date: Fri, 06 Nov 2026 19:01:48 +0000
Message-ID: <584124.patch.b3c441560b22@nixpkgs.nixlore.dev>
In-Reply-To: <584124@nixpkgs.nixlore.dev>
References: <584124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584124/commits/b3c441560b22a6ecd4cf15532ddffcbe7fdc2674
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 54 ++++++++--------------------
 1 file changed, 14 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 31a1c9317077..bada8d4d957d 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -9,26 +9,19 @@
   makeWrapper,
   wrapGAppsHook3,
   bzip2,
-  fontconfig,
-  freetype,
   libGL,
   libx11,
+  libxkbcommon,
   libxcursor,
-  libxrandr,
   libxi,
-  libxkbcommon,
+  libxcb,
   vulkan-loader,
   wayland,
-  zenity,
-  kdePackages,
-  cairo,
-  pango,
-  atkmm,
-  gdk-pixbuf,
-  dbus-glib,
   gtk3,
   glib,
   rclone,
+  sqlite,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -55,17 +48,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    fontconfig
-    freetype
-    libx11
-    libxcursor
-    libxrandr
-    libxi
-    cairo
-    pango
-    atkmm
-    gdk-pixbuf
     gtk3
+    bzip2
+    glib
+    sqlite
+    zstd
   ];
 
   postInstall = ''
@@ -90,31 +77,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     let
       libPath = lib.makeLibraryPath [
         libGL
-        bzip2
-        fontconfig
-        freetype
+        vulkan-loader
         libx11
-        libxcursor
-        libxrandr
-        libxi
         libxkbcommon
-        vulkan-loader
         wayland
-        gtk3
-        dbus-glib
-        glib
+        libxcursor
+        libxi
+        libxcb
       ];
     in
     ''
-      patchelf --set-rpath "${libPath}" "$out/bin/ludusavi"
-      wrapProgram $out/bin/ludusavi --prefix PATH : ${
-        lib.makeBinPath [
-          rclone
-          zenity
-          kdePackages.kdialog
-        ]
-      } \
-        "''${gappsWrapperArgs[@]}"
+      patchelf --add-rpath "${libPath}" "$out/bin/ludusavi"
+      wrapProgram $out/bin/ludusavi --prefix PATH : ${lib.makeBinPath [ rclone ]} "''${gappsWrapperArgs[@]}"
     '';
 
   meta = {
