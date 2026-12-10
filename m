From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: 2.90.1 -> 2.90.2
Date: Thu, 10 Dec 2026 23:30:29 +0000
Message-ID: <600553.patch.f21f35216e86@nixpkgs.nixlore.dev>
In-Reply-To: <600553@nixpkgs.nixlore.dev>
References: <600553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600553/commits/f21f35216e868a4353e2cd5b685044f911c03059
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glib/-/compare/2.90.1...2.90.2
---
 pkgs/by-name/gl/glib/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 703d4c6abb46..286e0f1d269f 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -82,7 +82,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glib";
-  version = "2.90.1";
+  version = "2.90.2";
 
   outputs = [
     "bin"
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-k8lBqhfV6x1T/oODZfKai05TnCIqJW2XTsjzD8QT45Y=";
+    hash = "sha256-7fRztPXucKMdJBBiLuYF3EosjEbbwOxTyau685YCMv0=";
   };
 
   patches =
@@ -154,16 +154,6 @@ stdenv.mkDerivation (finalAttrs: {
       # and by default meson installs in to $out/share/gdb/auto-load
       # which does not help
       ./gdb_script.patch
-
-      # Fix buffer overflow in `g_unix_socket_address_to_native` causing the
-      # `glib:gdbus-server-auth` test to fail.
-      # Upstream issue: https://gitlab.gnome.org/GNOME/glib/-/work_items/4110
-      # Upstream PR: https://gitlab.gnome.org/GNOME/glib/-/merge_requests/5473
-      (fetchpatch {
-        name = "fix-gdbus-server-auth-test.patch";
-        url = "https://gitlab.gnome.org/GNOME/glib/-/commit/e0eb65127608e7935d6951a540520655e5e7b710.patch";
-        hash = "sha256-I/KY73uBfswdTs5gCIC622enQi/gmUERPPJpLR19Lks=";
-      })
     ];
 
   strictDeps = true;
