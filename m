From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: 2.88.3 -> 2.88.4
Date: Sun, 18 Oct 2026 20:56:13 +0000
Message-ID: <575749.patch.bfd6e022c943@nixpkgs.nixlore.dev>
In-Reply-To: <575749@nixpkgs.nixlore.dev>
References: <575749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575749/commits/bfd6e022c94363e9ba1c987c15b8783f5c7c4f1e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glib/-/compare/2.88.3...2.88.4

Not-cherry-picked-because: GNOME 50.6 will only reach stable
---
 pkgs/by-name/gl/glib/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 4e15ef3f790c..e9f0178647df 100644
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
@@ -82,7 +83,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib";
-  version = "2.88.3";
+  version = "2.88.4";
 
   outputs = [
     "bin"
@@ -95,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qyTSTmmN+h5Ai3vNtQj0qvyQYYWouM5y/febu9ybODs=";
+    hash = "sha256-Jf0Wnzsvkf4jka0peIPOD88wxp/Hif/RyWctEzKxxag=";
   };
 
   patches =
@@ -157,6 +158,16 @@ stdenv.mkDerivation (finalAttrs: {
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
