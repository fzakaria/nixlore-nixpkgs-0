From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] gjs: 1.88.1 -> 1.89.90
Date: Thu, 03 Sep 2026 11:48:47 +0000
Message-ID: <559510.patch.433f9a63d0f3@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/433f9a63d0f3f0cef5dc25345422f82825850e08
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gjs/-/compare/1.88.1...1.89.90
---
 pkgs/by-name/gj/gjs/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 8f6e794042aa..77bd7a874e69 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -1,5 +1,6 @@
 {
   fetchurl,
+  fetchpatch,
   lib,
   stdenv,
   meson,
@@ -42,7 +43,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gjs";
-  version = "1.88.1";
+  version = "1.89.90";
 
   outputs = [
     "out"
@@ -52,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${lib.versions.majorMinor finalAttrs.version}/gjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-dnurgOZl1nLLAFY8JfCzkqnsjCmW7R1EVMaYtMLwo9k=";
+    hash = "sha256-Za7JPCYcQR2jIVrsNCwkv7fndZIxZbODLZlUkdjAVOY=";
   };
 
   patches = [
@@ -71,6 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
     # not ok 796 Filename tests various types of path existing
     # Message: Error opening file “/build/.UGHEA3/öäü-3”: Invalid or incomplete multibyte or wide character in /build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js (line 2937)
     ./disable-umlaut-test.patch
+
+    # Fixes build: https://gitlab.gnome.org/GNOME/gjs/-/merge_requests/1114
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gjs/-/merge_requests/1114.patch";
+      hash = "sha256-AiBuTJHdpzANzl27yHkq+Og1oEva3NpUcSEhSOWnF9s=";
+    })
   ];
 
   nativeBuildInputs = [
