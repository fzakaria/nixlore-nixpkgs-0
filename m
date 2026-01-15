From: "arthsmn" <github.around930@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scribus: refactoring
Date: Thu, 15 Jan 2026 16:25:21 +0000
Message-ID: <480411.patch.2dd5ae341d33@nixpkgs.nixlore.dev>
In-Reply-To: <480411@nixpkgs.nixlore.dev>
References: <480411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480411/commits/2dd5ae341d33a0ef1f82a85da3449014147b5b0f
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scribus/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sc/scribus/package.nix b/pkgs/by-name/sc/scribus/package.nix
index 27f35267d259..5281a5fa0323 100644
--- a/pkgs/by-name/sc/scribus/package.nix
+++ b/pkgs/by-name/sc/scribus/package.nix
@@ -3,14 +3,15 @@
   cairo,
   cmake,
   cups,
-  fetchurl,
   fetchpatch,
+  fetchurl,
   fontconfig,
   freetype,
   graphicsmagick,
   harfbuzzFull,
   hunspell,
   lcms2,
+  lib,
   libcdr,
   libfreehand,
   libjpeg,
@@ -31,17 +32,9 @@
   poppler,
   poppler_data,
   python3,
-  lib,
-  stdenv,
   qt6,
+  stdenv,
 }:
-
-let
-  pythonEnv = python3.withPackages (ps: [
-    ps.pillow
-    ps.tkinter
-  ]);
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "scribus";
 
@@ -85,7 +78,12 @@ stdenv.mkDerivation (finalAttrs: {
     podofo_0_10
     poppler
     poppler_data
-    pythonEnv
+    (python3.withPackages (
+      ps: with ps; [
+        pillow
+        tkinter
+      ]
+    ))
     qt6.qt5compat
     qt6.qtbase
     qt6.qtdeclarative
