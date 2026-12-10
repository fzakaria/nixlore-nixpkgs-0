From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ppsspp: cosmetic refactor
Date: Thu, 10 Dec 2026 00:00:36 +0000
Message-ID: <600103.patch.2730700c024d@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/2730700c024d4a5cd6ba9c5700a7abc83c656bce
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index 4378c6d0b233..61a8f6d9df68 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
-  sdl3,
-  sdl3-ttf,
+  stdenv,
+  fetchFromGitHub,
   cmake,
   copyDesktopItems,
-  fetchFromGitHub,
   ffmpeg_6,
+  fontconfig,
+  fribidi,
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
-  fribidi,
-  fontconfig,
 
   useSystemFfmpeg ? false,
   useSystemSnappy ? true,
@@ -58,15 +58,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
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
   ++ lib.optionals useSystemFfmpeg [
     ffmpeg_6
