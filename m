From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] sushi: 50.0 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:37 +0000
Message-ID: <559510.patch.8bd87ddb7e75@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/8bd87ddb7e75d66618c2bd4ac441b718a73ab89b
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/sushi/-/compare/50.0...51.rc
---
 pkgs/by-name/su/sushi/package.nix | 45 +++++++++++++++++--------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/su/sushi/package.nix b/pkgs/by-name/su/sushi/package.nix
index 27c77ba1c8bc..028a71755e5e 100644
--- a/pkgs/by-name/su/sushi/package.nix
+++ b/pkgs/by-name/su/sushi/package.nix
@@ -1,36 +1,38 @@
 {
   lib,
   stdenv,
+  blueprint-compiler,
   fetchurl,
   pkg-config,
   meson,
   gettext,
   gobject-introspection,
-  evince,
   glib,
   gnome,
-  gtksourceview4,
+  gtksourceview5,
   gjs,
   libsoup_3,
-  webkitgtk_4_1,
-  icu,
-  wrapGAppsHook3,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
   gst_all_1,
-  gdk-pixbuf,
-  librsvg,
-  gtk3,
+  gtk4,
+  libadwaita,
   harfbuzz,
   ninja,
-  libepoxy,
+  papers,
+  fribidi,
+  libglycin,
+  libglycin-gtk4,
+  glycin-loaders,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sushi";
-  version = "50.0";
+  version = "51.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/sushi/${lib.versions.major finalAttrs.version}/sushi-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qyUXeQjVzMWFaHaageubTzIwZ4bmxzYYGT6/YaEn7gA=";
+    hash = "sha256-QAtBzcKTLj609XMyEfwH0U67T15wKhZ5/ayMItl7Mew=";
   };
 
   nativeBuildInputs = [
@@ -39,22 +41,25 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     gettext
     gobject-introspection
-    wrapGAppsHook3
+    blueprint-compiler
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     glib
-    gtk3
-    evince
-    icu
     harfbuzz
     gjs
-    gtksourceview4
-    gdk-pixbuf
-    librsvg
+    gtk4
+    libglycin
+    libglycin.setupHook
+    libglycin-gtk4
+    glycin-loaders
+    libadwaita
+    gtksourceview5
     libsoup_3
-    webkitgtk_4_1
-    libepoxy
+    webkitgtk_6_0
+    papers
+    fribidi
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
