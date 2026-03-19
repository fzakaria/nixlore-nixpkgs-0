From: "7591yj" <77034308+7591yj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nautilus:_49.4_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 09:12:36 +0000
Message-ID: <501267.patch.33e228922119@nixpkgs.nixlore.dev>
In-Reply-To: <501267@nixpkgs.nixlore.dev>
References: <501267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501267/commits/33e228922119858879910d6398f587ef4ecaf97b
X-GitHub-Login: 7591yj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nautilus/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 0a14b1c36fa7..0cdee3ad73c3 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  blueprint-compiler,
   meson,
   ninja,
   pkg-config,
@@ -23,6 +24,8 @@
   libnotify,
   libexif,
   libjxl,
+  libglycin,
+  libglycin-gtk4,
   libseccomp,
   librsvg,
   webp-pixbuf-loader,
@@ -38,10 +41,9 @@
   gnome-user-share,
   gobject-introspection,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus";
-  version = "49.4";
+  version = "50.0";
 
   outputs = [
     "out"
@@ -51,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-FHbZRZpjyF8OvBjyN7MtErAIrXhgAjdkJJGXJfUOdqg=";
+    hash = "sha256-qVluu0T+EYq20HyQm7ODbWzh7tGNkVIMWoBYldFjM8w=";
   };
 
   patches = [
@@ -60,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    blueprint-compiler
     desktop-file-utils
     gettext
     gobject-introspection
@@ -83,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-base
     gtk4
     libadwaita
+    libglycin
+    libglycin-gtk4
     libportal-gtk4
     libexif
     libnotify
