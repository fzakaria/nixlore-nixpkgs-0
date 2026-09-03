From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] gjs: 1.89.90 -> 1.90.0
Date: Thu, 03 Sep 2026 11:49:54 +0000
Message-ID: <559510.patch.e14ab80590a0@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/e14ab80590a07cbd4882e456842032fa8802e862
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gjs/-/compare/1.89.90...1.90.0
---
 pkgs/by-name/gj/gjs/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 77bd7a874e69..b1fc5931fbb8 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -1,6 +1,5 @@
 {
   fetchurl,
-  fetchpatch,
   lib,
   stdenv,
   meson,
@@ -43,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gjs";
-  version = "1.89.90";
+  version = "1.90.0";
 
   outputs = [
     "out"
@@ -53,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${lib.versions.majorMinor finalAttrs.version}/gjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Za7JPCYcQR2jIVrsNCwkv7fndZIxZbODLZlUkdjAVOY=";
+    hash = "sha256-R+nyKx1KyoQcbEkrRJtt4y/2gJchg+Jv57mKRcXD/uE=";
   };
 
   patches = [
@@ -72,12 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     # not ok 796 Filename tests various types of path existing
     # Message: Error opening file “/build/.UGHEA3/öäü-3”: Invalid or incomplete multibyte or wide character in /build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js (line 2937)
     ./disable-umlaut-test.patch
-
-    # Fixes build: https://gitlab.gnome.org/GNOME/gjs/-/merge_requests/1114
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gjs/-/merge_requests/1114.patch";
-      hash = "sha256-AiBuTJHdpzANzl27yHkq+Og1oEva3NpUcSEhSOWnF9s=";
-    })
   ];
 
   nativeBuildInputs = [
