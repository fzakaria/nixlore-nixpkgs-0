From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpegthumbnailer: 2.3.1 -> 2.4.1
Date: Sun, 08 Nov 2026 15:07:41 +0000
Message-ID: <584966.patch.c4721b4a1fb7@nixpkgs.nixlore.dev>
In-Reply-To: <584966@nixpkgs.nixlore.dev>
References: <584966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584966/commits/c4721b4a1fb718c34e17b39e2f954b06bfa52c62
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dirkvdb/ffmpegthumbnailer/compare/v2.3.1...v2.4.1
---
 pkgs/by-name/ff/ffmpegthumbnailer/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
index e1b652a3d4ee..93584ca07dce 100644
--- a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
+++ b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
@@ -1,23 +1,23 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
   cmake,
-  pkg-config,
+  fetchFromGitHub,
   ffmpeg-headless,
-  libpng,
+  lib,
   libjpeg,
+  libpng,
+  pkg-config,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ffmpegthumbnailer";
-  version = "2.3.1";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "dirkvdb";
     repo = "ffmpegthumbnailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1FM0jMzCdLLi91B4Vtcfa9Yiz23DPXRHi12lzgTurr0=";
+    hash = "sha256-LvurrguCs/NOs4pZ+zbvWFGJ25pYeKO9vblfwEtC/LE=";
   };
 
   nativeBuildInputs = [
@@ -27,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     ffmpeg-headless
-    libpng
     libjpeg
+    libpng
   ];
 
   cmakeFlags = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "FFmpegthumbnailer is a lightweight video
         thumbnailer that can be used by file managers to create thumbnails
         for your video files. The thumbnailer uses ffmpeg to decode frames
-        from the video files, so supported videoformats depend on the
+        from the video files, so supported video formats depend on the
         configuration flags of ffmpeg.
         This thumbnailer was designed to be as fast and lightweight as possible.
         The only dependencies are ffmpeg and libpng/libjpeg.
@@ -61,5 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     mainProgram = "ffmpegthumbnailer";
+    maintainers = with lib.maintainers; [ gaelj ];
   };
 })
