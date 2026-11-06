From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: 2.90.0 -> 2.90.1
Date: Fri, 06 Nov 2026 15:25:49 +0000
Message-ID: <584049.patch.36bbe26c98d2@nixpkgs.nixlore.dev>
In-Reply-To: <584049@nixpkgs.nixlore.dev>
References: <584049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584049/commits/36bbe26c98d2e588d983e5e16f403477700b7c1b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glib/-/compare/2.90.0...2.90.1
---
 pkgs/by-name/gl/glib/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 1d6b21a8d5ad..ff82a4d90f7b 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   gettext,
   meson,
   ninja,
@@ -81,7 +82,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib";
-  version = "2.90.0";
+  version = "2.90.1";
 
   outputs = [
     "bin"
@@ -94,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-F9FcrCr4CjMnESdAjgq8J0jrKXxZXComQJ6B4U59G48=";
+    hash = "sha256-k8lBqhfV6x1T/oODZfKai05TnCIqJW2XTsjzD8QT45Y=";
   };
 
   patches =
@@ -153,6 +154,16 @@ stdenv.mkDerivation (finalAttrs: {
       # and by default meson installs in to $out/share/gdb/auto-load
       # which does not help
       ./gdb_script.patch
+
+      # Fix buffer overflow in `g_unix_socket_address_to_native` causing the
+      # `glib:gdbus-server-auth` test to fail.
+      # Upstream issue: https://gitlab.gnome.org/GNOME/glib/-/work_items/4110
+      # Upstream PR: https://gitlab.gnome.org/GNOME/glib/-/merge_requests/5473
+      (fetchpatch {
+        name = "fix-gdbus-server-auth-test.patch";
+        url = "https://gitlab.gnome.org/GNOME/glib/-/commit/e0eb65127608e7935d6951a540520655e5e7b710.patch";
+        hash = "sha256-I/KY73uBfswdTs5gCIC622enQi/gmUERPPJpLR19Lks=";
+      })
     ];
 
   strictDeps = true;
