From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] media-downloader: add more extraPackages
Date: Thu, 07 May 2026 16:39:37 +0000
Message-ID: <517753.patch.41231cc92041@nixpkgs.nixlore.dev>
In-Reply-To: <517753@nixpkgs.nixlore.dev>
References: <517753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517753/commits/41231cc9204152f057ad3c6e728d35cd280c2799
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-downloader/package.nix | 34 +++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index a387ec79420e..4fc4e5b362a7 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -1,17 +1,29 @@
 {
-  aria2,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
   cmake,
   extraPackages ? [
-    aria2
-    ffmpeg
     python3
+    deno
+    ffmpeg
+    yt-dlp
+    gallery-dl
+    you-get
+    svtplay-dl
+    aria2
+    wget2
   ],
-  fetchFromGitHub,
-  ffmpeg,
-  lib,
   python3,
-  qt6,
-  stdenv,
+  deno,
+  ffmpeg,
+  yt-dlp,
+  gallery-dl,
+  you-get,
+  svtplay-dl,
+  aria2,
+  wget2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2Nn/XBU5mnrbITtwygAD1saZXRm1/2Y1mOL0SZkV6bA=";
   };
 
+  postPatch = ''
+    substituteInPlace src/settings.cpp \
+      --replace-fail 'return this->getOption( "UseSystemEngine",false ) ;' \
+                     'return this->getOption( "UseSystemEngine",true ) ;'
+  '';
+
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
