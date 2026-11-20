From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: 9.0.2 -> 9.1
Date: Fri, 20 Nov 2026 12:21:14 +0000
Message-ID: <590840.patch.546262740d28@nixpkgs.nixlore.dev>
In-Reply-To: <590840@nixpkgs.nixlore.dev>
References: <590840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590840/commits/546262740d281d4d44d6c82965fedda521de8c83
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix |  4 ++--
 pkgs/development/libraries/ffmpeg/generic.nix | 24 ++++++++++++++++---
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index ad151438d795..3177c68787dc 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -36,8 +36,8 @@ let
   };
 
   v9 = {
-    version = "9.0.2";
-    hash = "sha256-/c6cVfMSF6JJxCuJs58bxBlmBXDJ+jbnC4pELB97Qb0=";
+    version = "9.1";
+    hash = "sha256-XK9nk9wqoINbMqjTE6dWm4E5b3wmke4vsqeHshgu6UQ=";
   };
 in
 
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index f42e3680a483..5166ce6ea3ed 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -67,6 +67,7 @@
     # Clang for our ppc64 targets needs cc-wrapper to work
     && !(stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isBigEndian),
   withCudaNVCC ? withFullDeps && withUnfree && config.cudaSupport,
+  withCurl ? withHeadlessDeps && lib.versionAtLeast version "9.1", # remote fetching via curl
   withCuvid ? withHeadlessDeps && withNvcodec,
   withDav1d ? withHeadlessDeps, # AV1 decoder (focused on speed and correctness)
   withDavs2 ? withFullDeps && withGPL, # AVS2 decoder
@@ -75,6 +76,7 @@
   withDvdnav ? withHeadlessDeps && withGPL && lib.versionAtLeast version "7", # needed for DVD demuxing
   withDvdread ? withHeadlessDeps && withGPL && lib.versionAtLeast version "7", # needed for DVD demuxing
   withFdkAac ? withFullDeps && (!withGPL || withUnfree), # Fraunhofer FDK AAC de/encoder
+  withFdkXheAac ? withFullDeps && (!withGPL || withUnfree) && lib.versionAtLeast version "9.1", # Fraunhofer FDK XHE AAC de/encoder
   withNvcodec ?
     withHeadlessDeps
     && (
@@ -124,7 +126,7 @@
   withOpenColorIO ? withFullDeps && lib.versionAtLeast version "8.1", # Color Management
   withOpencoreAmrnb ? withFullDeps && withVersion3, # AMR-NB de/encoder
   withOpencoreAmrwb ? withFullDeps && withVersion3, # AMR-WB decoder
-  withOpengl ? withFullDeps && !stdenv.hostPlatform.isDarwin, # OpenGL rendering
+  withOpengl ? withFullDeps && !stdenv.hostPlatform.isDarwin && lib.versionOlder version "9.1", # OpenGL rendering
   withOpenh264 ? withFullDeps, # H.264/AVC encoder
   withOpenjpeg ? withHeadlessDeps, # JPEG 2000 de/encoder
   withOpenmpt ? withHeadlessDeps, # Tracked music files decoder
@@ -264,6 +266,7 @@
   celt,
   chromaprint,
   codec2,
+  curl,
   dav1d,
   davs2,
   fdk_aac,
@@ -525,7 +528,7 @@ stdenv.mkDerivation (
           hash = "sha256-TxBJ8tZUILIbfcpt8PnRYj5uVFO3ZYafOx7PiV3fiuU=";
         })
       ]
-      ++ optionals (lib.versionAtLeast version "8") [
+      ++ optionals (lib.versionAtLeast version "8" && lib.versionOlder version "9.1") [
         # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
         (fetchpatch2 {
@@ -654,6 +657,11 @@ stdenv.mkDerivation (
       (enableFeature withCuda "cuda")
       (enableFeature withCudaLLVM "cuda-llvm")
       (enableFeature withCudaNVCC "cuda-nvcc")
+    ]
+    ++ optionals (versionAtLeast version "9.1") [
+      (enableFeature withCurl "libcurl")
+    ]
+    ++ [
       (enableFeature withCuvid "cuvid")
       (enableFeature withDav1d "libdav1d")
       (enableFeature withDavs2 "libdavs2")
@@ -666,6 +674,11 @@ stdenv.mkDerivation (
     ]
     ++ [
       (enableFeature withFdkAac "libfdk-aac")
+    ]
+    ++ optionals (versionAtLeast version "9.1") [
+      (enableFeature withFdkXheAac "libfdk_xhe_aac")
+    ]
+    ++ [
       (enableFeature withNvcodec "ffnvcodec")
       (enableFeature withFlite "libflite")
       (enableFeature withFontconfig "fontconfig")
@@ -733,7 +746,11 @@ stdenv.mkDerivation (
     ++ [
       (enableFeature withOpencoreAmrnb "libopencore-amrnb")
       (enableFeature withOpencoreAmrwb "libopencore-amrwb")
+    ]
+    ++ optionals (lib.versionOlder version "9.1") [
       (enableFeature withOpengl "opengl")
+    ]
+    ++ [
       (enableFeature withOpenh264 "libopenh264")
       (enableFeature withOpenjpeg "libopenjpeg")
       (enableFeature withOpenmpt "libopenmpt")
@@ -917,13 +934,14 @@ stdenv.mkDerivation (
         cuda_cudart
         cuda_nvcc
       ]
+      ++ optionals withCurl [ curl ]
       ++ optionals withDav1d [ dav1d ]
       ++ optionals withDavs2 [ davs2 ]
       ++ optionals withDc1394 ([ libdc1394 ] ++ (lib.optional stdenv.hostPlatform.isLinux libraw1394))
       ++ optionals withDrm [ libdrm ]
       ++ optionals withDvdnav [ libdvdnav ]
       ++ optionals withDvdread [ libdvdread ]
-      ++ optionals withFdkAac [ fdk_aac ]
+      ++ optionals (withFdkAac || withFdkXheAac) [ fdk_aac ]
       ++ optionals withNvcodec [
         (if (lib.versionAtLeast version "6") then nv-codec-headers-12 else nv-codec-headers)
       ]
