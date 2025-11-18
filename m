From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pw3270: 5.4 -> 5.5.0
Date: Tue, 18 Nov 2025 01:49:43 +0000
Message-ID: <462751.patch.640acd7b1bb7@nixpkgs.nixlore.dev>
In-Reply-To: <462751@nixpkgs.nixlore.dev>
References: <462751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462751/commits/640acd7b1bb7dfcca7da636a32037d1e65090251
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/PerryWerneck/pw3270/releases/tag/5.5.0
Diff: https://github.com/PerryWerneck/pw3270/compare/5.4...5.5.0
---
 pkgs/by-name/pw/pw3270/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pw/pw3270/package.nix b/pkgs/by-name/pw/pw3270/package.nix
index 2c4f1a342676..566e09d29776 100644
--- a/pkgs/by-name/pw/pw3270/package.nix
+++ b/pkgs/by-name/pw/pw3270/package.nix
@@ -2,11 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  which,
   pkg-config,
-  automake,
-  autoconf,
-  libtool,
   gtk3,
   libv3270,
   lib3270,
@@ -14,27 +10,29 @@
   gettext,
   desktop-file-utils,
   wrapGAppsHook3,
+  meson,
+  scour,
+  ninja,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pw3270";
-  version = "5.4";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "PerryWerneck";
     repo = "pw3270";
     rev = version;
-    hash = "sha256-Nk/OUqrWngKgb1D1Wi8q5ygKtvuRKUPhPQaLvWi1Z4g=";
+    hash = "sha256-thvurPyAsbcCRcanV6PwObO26LCmphdNrYYKhHDKnzE=";
   };
 
   nativeBuildInputs = [
-    which
     pkg-config
-    autoconf
-    automake
-    libtool
     desktop-file-utils
     wrapGAppsHook3
+    meson
+    scour
+    ninja
   ];
 
   buildInputs = [
@@ -52,14 +50,11 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  preConfigure = ''
-    NOCONFIGURE=1 sh autogen.sh
-  '';
-
   postFixup = ''
     # Schemas get installed to wrong directory.
     mkdir -p $out/share/glib-2.0
     mv $out/share/gsettings-schemas/pw3270-${version}/glib-2.0/schemas $out/share/glib-2.0/
+    glib-compile-schemas $out/share/glib-2.0/schemas
     rm -rf $out/share/gsettings-schemas
   '';
 
