From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {punes,punes-qt6}: Housekeeping
Date: Tue, 20 Oct 2026 15:22:24 +0000
Message-ID: <576445.patch.4123cc0720fd@nixpkgs.nixlore.dev>
In-Reply-To: <576445@nixpkgs.nixlore.dev>
References: <576445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576445/commits/4123cc0720fdf9212d2fccc02d510266351cdcf7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace substituteInPlace w/ fetching of merged second fix for FFmpeg 8
- Use lib.strings.cmakeBool for all entries of cmakeFlags
---
 pkgs/by-name/pu/punes/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
index d75090248e90..858f11e81d09 100644
--- a/pkgs/by-name/pu/punes/package.nix
+++ b/pkgs/by-name/pu/punes/package.nix
@@ -51,22 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-+s7AdaUBgCseQs6Mxat/cDmQ77s6K6J0fUfyihP82jM=";
     })
 
-    # Fix compat with FFmpeg 8, part 1
+    # Fix compat with FFmpeg 8
     # Remove when version > 0.111
     (fetchpatch {
       name = "0003-punes-Dont-use-deprecated-avcodec_close.patch";
       url = "https://github.com/punesemu/puNES/commit/49f86fcf0fab37d4761b713b0a9e7dc342b8f594.patch";
       hash = "sha256-l71n+c7W2vJKOJKLgfMfDJtof+UBzcVUgXMTn6ap1XI=";
     })
+    (fetchpatch {
+      name = "0004-punes-Replace-FF_PROFILE_H264_HIGH-with-AV_PROFILE_H264_HIGH.patch";
+      url = "https://github.com/punesemu/puNES/commit/057f49044ec547de1ace03911a317a99e31f25cc.patch";
+      hash = "sha256-ceWIH1tq5rkEW6IZhfBRfqg0ILCjLFlH9twVYZ4pFj8=";
+    })
   ];
 
-  # Fix compat with FFmpeg 8, part 2
-  # Remove when https://github.com/punesemu/puNES/pull/444 merged & in release
-  postPatch = ''
-    substituteInPlace src/core/recording.c \
-      --replace-fail 'FF_PROFILE_H264_HIGH' 'AV_PROFILE_H264_HIGH'
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -94,10 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DENABLE_GIT_INFO=OFF"
-    "-DENABLE_RELEASE=ON"
-    "-DENABLE_FFMPEG=ON"
-    "-DENABLE_OPENGL=ON"
+    (lib.strings.cmakeBool "ENABLE_GIT_INFO" false)
+    (lib.strings.cmakeBool "ENABLE_RELEASE" true)
+    (lib.strings.cmakeBool "ENABLE_FFMPEG" true)
+    (lib.strings.cmakeBool "ENABLE_OPENGL" true)
     (lib.strings.cmakeBool "ENABLE_QT6_LIBS" withQt6)
   ];
 
