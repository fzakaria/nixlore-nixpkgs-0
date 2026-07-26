From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: build with gtk3, fix homepage
Date: Sun, 26 Jul 2026 12:57:53 +0000
Message-ID: <545943.patch.61d2f3cad5db@nixpkgs.nixlore.dev>
In-Reply-To: <545943@nixpkgs.nixlore.dev>
References: <545943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545943/commits/61d2f3cad5db50a090b468d1d5626f84e6d93bbc
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gildas/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index f8cb4faa3b7b..fed1a59a41f1 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchurl,
-  gtk2-x11,
+  gtk3,
+  gtk3-x11,
   pkg-config,
   python3,
   gfortran,
@@ -21,6 +22,7 @@ let
       setuptools
     ]
   );
+  gtk3' = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
 in
 
 stdenv.mkDerivation rec {
@@ -48,7 +50,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk2-x11
+    gtk3'
     cfitsio
     python3Env
     ncurses
@@ -105,7 +107,7 @@ stdenv.mkDerivation rec {
       extensible. GILDAS is written in Fortran-90, with a
       few parts in C/C++ (mainly keyboard interaction,
       plotting, widgets).'';
-    homepage = "http://www.iram.fr/IRAMFR/GILDAS/gildas.html";
+    homepage = "https://www.iram.fr/IRAMFR/GILDAS/";
     license = lib.licenses.free;
     maintainers = [
       lib.maintainers.bzizou
