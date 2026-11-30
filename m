From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vips: 8.18.8 -> 8.19.0
Date: Mon, 30 Nov 2026 18:05:38 +0000
Message-ID: <595694.patch.000200a8c16b@nixpkgs.nixlore.dev>
In-Reply-To: <595694@nixpkgs.nixlore.dev>
References: <595694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595694/commits/000200a8c16b6f87424f41bcbdd856025ef45f11
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libvips/libvips/compare/v8.18.8...v8.19.0

Changelog: https://github.com/libvips/libvips/blob/refs/tags/v8.19.0/ChangeLog

Without building deprecated components (which vips no longer does by
default), imaginary now fails to build with

    In file included from vendor/github.com/h2non/bimg/vips.go:5:
    ./vips.h:5:10: fatal error: vips/vips7compat.h: No such file or directory
        5 | #include <vips/vips7compat.h>
          |          ^~~~~~~~~~~~~~~~~~~~
---
 pkgs/by-name/vi/vips/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 7d1513605993..e1255d47cb6a 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -54,11 +54,12 @@
   # passthru
   testers,
   nix-update-script,
+  imaginary,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
-  version = "8.18.8";
+  version = "8.19.0";
 
   outputs = [
     "bin"
@@ -72,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Phw1eTZM9JSo200buW4AWCQnWwOWtnPeK3VuCWWgfp8=";
+    hash = "sha256-GyaJIJbl7QZZhrl90hsiBJEjNdJtvHLNJO50mEo+tMo=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -134,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
+    (lib.mesonBool "deprecated" true)
     (lib.mesonEnable "pdfium" false)
     (lib.mesonEnable "nifti" false)
     (lib.mesonEnable "spng" false) # we want to use libpng
@@ -155,6 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
         package = finalAttrs.finalPackage;
         command = "vips --version";
       };
+      inherit imaginary;
     };
     updateScript = nix-update-script {
       extraArgs = [
