From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_084/100]_rygel:_0.44.2_=E2=86=92_45.rc?=
Date: Sat, 06 Sep 2025 17:35:48 +0000
Message-ID: <440720.patch.813af585cfe1@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/813af585cfe13bb3d56c659be5e60f122afc4b4f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/rygel/-/compare/rygel-0.44.2...45.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/ry/rygel/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index ee3bb60d9310..efabb63ef3eb 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -11,7 +11,7 @@
   libxml2,
   libxslt,
   gobject-introspection,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   wrapGAppsNoGuiHook,
   python3,
   gdk-pixbuf,
@@ -25,7 +25,7 @@
   libsoup_3,
   libX11,
   withGtk ? true,
-  gtk3,
+  gtk4,
   libmediaart,
   pipewire,
   sqlite,
@@ -38,7 +38,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rygel";
-  version = "0.44.2";
+  version = "45.rc";
 
   # TODO: split out lib
   outputs = [
@@ -47,8 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/rygel/${lib.versions.majorMinor finalAttrs.version}/rygel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-eW7uSUzfYNwr+CsAuPmaFLocfPQNKUSBf/DBqmBz1aA=";
+    url = "mirror://gnome/sources/rygel/${lib.versions.major finalAttrs.version}/rygel-${finalAttrs.version}.tar.xz";
+    hash = "sha256-9quoTAm+RdiGcR/5I5tQ4k6T+ulI+nWScD0pfbNDzus=";
   };
 
   patches = [
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libxslt # for xsltproc
     gobject-introspection
-    (if withGtk then wrapGAppsHook3 else wrapGAppsNoGuiHook)
+    (if withGtk then wrapGAppsHook4 else wrapGAppsNoGuiHook)
     python3
   ];
 
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     tinysparql
     shared-mime-info
   ]
-  ++ lib.optionals withGtk [ gtk3 ]
+  ++ lib.optionals withGtk [ gtk4 ]
   ++ (with gst_all_1; [
     gstreamer
     gst-editing-services
