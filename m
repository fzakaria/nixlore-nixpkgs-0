From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] xapp: 3.2.3 -> 3.4.3
Date: Sun, 15 Nov 2026 05:49:22 +0000
Message-ID: <588480.patch.e9146f8747b3@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/e9146f8747b33da3b40109e777c93d34dccff295
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xapp/compare/3.2.3...3.4.3
---
 pkgs/by-name/xa/xapp/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xapp/package.nix b/pkgs/by-name/xa/xapp/package.nix
index ae316ef397c0..10146537ec94 100644
--- a/pkgs/by-name/xa/xapp/package.nix
+++ b/pkgs/by-name/xa/xapp/package.nix
@@ -3,6 +3,7 @@
   glib,
   gobject-introspection,
   gtk3,
+  gtk-layer-shell,
   libgnomekbd,
   gdk-pixbuf,
   cairo,
@@ -14,6 +15,8 @@
   lib,
   stdenv,
   vala,
+  wayland,
+  wayland-scanner,
   wrapGAppsHook3,
   file,
   inxi,
@@ -24,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xapp";
-  version = "3.2.3";
+  version = "3.4.3";
 
   outputs = [
     "out"
@@ -35,19 +38,24 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "xapp";
     rev = finalAttrs.version;
-    hash = "sha256-WisSymt3l+bt02aUy+SaqDa5S9V+xxgy8mkFQfB+shM=";
+    hash = "sha256-3uBBZ2DZtew/MKwavu5jxqEToK0MIa8SNgxeVAARBek=";
   };
 
   # Recommended by upstream, which enables the build of xapp-debug.
   # https://github.com/linuxmint/xapp/issues/169#issuecomment-1574962071
   mesonBuildType = "debugoptimized";
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     python3
     vala
+    wayland-scanner
     wrapGAppsHook3
     gobject-introspection
   ];
@@ -62,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     libgnomekbd
     gdk-pixbuf
     libxkbfile
+    gtk-layer-shell
+    wayland
     python3.pkgs.pygobject3 # for .pc file
     mate-panel # for gobject-introspection
     dbus
@@ -76,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
+    "-Dgtk-layer-shell=enabled"
     "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
   ];
 
