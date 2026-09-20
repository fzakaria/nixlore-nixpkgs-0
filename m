From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] komikku: refactor
Date: Sun, 20 Sep 2026 14:33:06 +0000
Message-ID: <565251.patch.9c543ae20cbc@nixpkgs.nixlore.dev>
In-Reply-To: <565251@nixpkgs.nixlore.dev>
References: <565251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565251/commits/9c543ae20cbc4e9c56de0095ab6dff45b54fd5ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e532311c11efadee5ec7db2dd1c4d7d6cf066679)
---
 pkgs/by-name/ko/komikku/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 86a1c3e2f9fd..861f893a26b8 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -1,25 +1,25 @@
 {
   lib,
   fetchFromCodeberg,
+  blueprint-compiler,
   desktop-file-utils,
   gettext,
   glib,
   glib-networking,
+  gnome,
   gobject-introspection,
-  blueprint-compiler,
   gtk4,
   gtksourceview5,
   libadwaita,
   libglycin,
-  webkitgtk_6_0,
+  librsvg,
   meson,
   ninja,
   pkg-config,
   python3,
-  wrapGAppsHook4,
-  librsvg,
-  gnome,
+  webkitgtk_6_0,
   webp-pixbuf-loader,
+  wrapGAppsHook4,
   nix-update-script,
 }:
 
@@ -36,15 +36,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    glib # for glib-compile-resources
+    gobject-introspection
     meson
     ninja
     pkg-config
     wrapGAppsHook4
-    gettext
-    glib # for glib-compile-resources
-    desktop-file-utils
-    gobject-introspection
-    blueprint-compiler
   ];
 
   buildInputs = [
@@ -61,6 +61,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     beautifulsoup4
     brotli
     colorthief
+    curl-cffi
     dateparser
     ebooklib
     emoji
@@ -70,7 +71,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     natsort
     piexif
     pillow
-    curl-cffi
     pygobject3
     pyjwt
     pypdf
