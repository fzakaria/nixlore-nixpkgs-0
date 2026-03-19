From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_029/100]_gnome-font-viewer:_49.0_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:13 +0000
Message-ID: <501286.patch.d55f8494b7d1@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/d55f8494b7d16738199e64acfc0f3ab3e7186a0c
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-font-viewer/-/compare/49.0...50.0
---
 pkgs/by-name/gn/gnome-font-viewer/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-font-viewer/package.nix b/pkgs/by-name/gn/gnome-font-viewer/package.nix
index 33429df08969..979cee9c9aee 100644
--- a/pkgs/by-name/gn/gnome-font-viewer/package.nix
+++ b/pkgs/by-name/gn/gnome-font-viewer/package.nix
@@ -14,15 +14,16 @@
   wrapGAppsHook4,
   gnome,
   harfbuzz,
+  desktop-file-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-font-viewer";
-  version = "49.0";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-font-viewer/${lib.versions.major finalAttrs.version}/gnome-font-viewer-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fAGJJcKFdxtV19Gm8VcRwMGT10UO2YceINRPJUhWJAQ=";
+    hash = "sha256-lWSwiMWxUMVOKjp7xwFN7sbuVRJh6YSI+JGx8bjca4A=";
   };
 
   doCheck = true;
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
     libxml2
     glib
+    desktop-file-utils
   ];
 
   buildInputs = [
@@ -45,13 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
   ];
 
-  # Do not run meson-postinstall.sh
-  preConfigure = "sed -i '2,$ d'  meson-postinstall.sh";
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  };
-
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gnome-font-viewer";
