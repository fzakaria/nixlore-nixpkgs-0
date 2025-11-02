From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_002/100]_gjs:_1.85.90_=E2=86=92_1.86.0?=
Date: Sun, 02 Nov 2025 20:05:29 +0000
Message-ID: <457894.patch.451ff3654d7f@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/451ff3654d7f7d1ab180e7181ed519aa17ab6d8d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gjs/-/compare/1.85.90...1.86.0
---
 pkgs/by-name/gj/gjs/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 069a547b60ef..0f17692a1d58 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -1,6 +1,5 @@
 {
   fetchurl,
-  fetchpatch,
   lib,
   stdenv,
   meson,
@@ -42,7 +41,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gjs";
-  version = "1.85.90";
+  version = "1.86.0";
 
   outputs = [
     "out"
@@ -52,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${lib.versions.majorMinor finalAttrs.version}/gjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tFVADxNLEs3MtPO92yPMZOqxlY0cn0hLsKQlk/t4MmU=";
+    hash = "sha256-Y0SPeleATUwqjQx/XpDiJNBNTrLVYBQsB2xlqO2gB5k=";
   };
 
   patches = [
@@ -71,20 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     # not ok 796 Filename tests various types of path existing
     # Message: Error opening file “/build/.UGHEA3/öäü-3”: Invalid or incomplete multibyte or wide character in /build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js (line 2937)
     ./disable-umlaut-test.patch
-
-    # Fix gjs:JS / Package test
-    # https://gitlab.gnome.org/GNOME/gjs/-/issues/711
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gjs/-/commit/054f78c756b631c347c6f64ab5b7349331f5f420.patch";
-      hash = "sha256-gnOD+WU+JTzetnyGyGJKQZbaLX22yZuBhCmhJd2Hha8=";
-    })
-
-    # Fix gjs:Scripts / Gtk4Warnings test
-    # https://gitlab.gnome.org/GNOME/gjs/-/issues/712
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gjs/-/commit/48b00ae16d97ae213dbaef6dee8ffd56e1667a64.patch";
-      hash = "sha256-u7P/dV9mtx3AldrnbDhGGMVQ61GmD54TXFhS4FRh4yc=";
-    })
   ];
 
   nativeBuildInputs = [
