From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ppsspp: cosmetic refactor
Date: Thu, 10 Dec 2026 00:00:36 +0000
Message-ID: <600103.patch.82c3bb0cecb8@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/82c3bb0cecb8e56558e04bab075fefccfb837350
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index ec8d76cf6228..b9eef3787789 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
-  sdl3,
-  sdl3-ttf,
+  stdenv,
+  fetchFromGitHub,
   cmake,
   copyDesktopItems,
   curl,
-  fetchFromGitHub,
   fontconfig,
   fribidi,
   glew,
   libffi,
-  libzip,
   libx11,
+  libzip,
   makeDesktopItem,
   makeWrapper,
   pkg-config,
   python3,
+  sdl3,
+  sdl3-ttf,
   snappy,
-  stdenv,
   vulkan-loader,
   wayland,
   zlib,
@@ -37,11 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xRaFRH1BvMO3gMxl6u0Baa0wDX4CUI2L+XsWSmB8oTE=";
   };
 
-  postPatch = ''
-    substituteInPlace git-version.cmake --replace-fail unknown ${finalAttrs.src.tag}
-    substituteInPlace UI/NativeApp.cpp --replace-fail /usr/share $out/share
-  '';
-
   nativeBuildInputs = [
     cmake
     copyDesktopItems
@@ -54,15 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     fontconfig
     fribidi
-    sdl3
-    sdl3-ttf
+    glew
     libffi
     libx11
-    glew
     libzip
-    zlib
+    sdl3
+    sdl3-ttf
     vulkan-loader
     wayland
+    zlib
   ]
   ++ lib.optionals useSystemSnappy [
     snappy
@@ -89,6 +84,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace git-version.cmake --replace-fail unknown ${finalAttrs.src.tag}
+    substituteInPlace UI/NativeApp.cpp --replace-fail /usr/share $out/share
+  '';
+
   installPhase = ''
     runHook preInstall
 
