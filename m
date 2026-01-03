From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] ffmpeg: enable MinGW build
Date: Sat, 03 Jan 2026 16:07:51 +0000
Message-ID: <476638.patch.cb43d71da32e@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/cb43d71da32ebca1bd6bcf7b4dcf6c32045e9bdd
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg can be cross-compiled for MinGW (pkgsCross.mingwW64).

- Remove the MinGW64 broken gate (see nixpkgs#295344 discussion)
- Add zvbi.dev to inputs so configure can find zvbi-0.2 via pkg-config
- Keep OpenAPV/RIST options available on Windows now that their dependencies
  build on MinGW

Reference: MSYS2 mingw-w64-ffmpeg packaging.
---
 pkgs/development/libraries/ffmpeg/generic.nix | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 7eae647efc8d..fc96fb1c93ee 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -109,7 +109,10 @@
   withNvdec ? withHeadlessDeps && withNvcodec,
   withNvenc ? withHeadlessDeps && withNvcodec,
   withOpenal ? withFullDeps, # OpenAL 1.1 capture support
-  withOpenapv ? withHeadlessDeps && lib.versionAtLeast version "8.0", # APV encoding support
+  # APV encoding support (via openapv).
+  # NOTE: MSYS2's MinGW ffmpeg build does not enable this by default, but nixpkgs
+  # should still be able to build it for MinGW once openapv is MinGW-clean.
+  withOpenapv ? withHeadlessDeps && lib.versionAtLeast version "8.0",
   withOpencl ? withHeadlessDeps,
   withOpencoreAmrnb ? withFullDeps && withVersion3, # AMR-NB de/encoder
   withOpencoreAmrwb ? withFullDeps && withVersion3, # AMR-WB decoder
@@ -123,7 +126,11 @@
   withQrencode ? withFullDeps && lib.versionAtLeast version "7", # QR encode generation
   withQuirc ? withFullDeps && lib.versionAtLeast version "7", # QR decoding
   withRav1e ? withFullDeps, # AV1 encoder (focused on speed and safety)
-  withRist ? withHeadlessDeps, # Reliable Internet Stream Transport (RIST) protocol
+  # Reliable Internet Stream Transport (RIST) protocol
+  # NOTE: MSYS2's MinGW ffmpeg build does not enable librist by default, but
+  # nixpkgs should still be able to build it for MinGW once librist/mbedtls are
+  # MinGW-clean.
+  withRist ? withHeadlessDeps,
   withRtmp ? false, # RTMP[E] support via librtmp
   withRubberband ? withFullDeps && withGPL && !stdenv.hostPlatform.isFreeBSD, # Rubberband filter
   withSamba ? withFullDeps && !stdenv.hostPlatform.isDarwin && withGPLv3, # Samba protocol
@@ -967,7 +974,10 @@ stdenv.mkDerivation (
       ++ optionals withZimg [ zimg ]
       ++ optionals withZlib [ zlib ]
       ++ optionals withZmq [ zeromq ]
-      ++ optionals withZvbi [ zvbi ];
+      ++ optionals withZvbi [
+        zvbi
+        zvbi.dev
+      ];
 
     buildFlags = [ "all" ] ++ optional buildQtFaststart "tools/qt-faststart"; # Build qt-faststart executable
 
@@ -1067,8 +1077,11 @@ stdenv.mkDerivation (
         ++ optional buildSwresample "libswresample"
         ++ optional buildSwscale "libswscale";
       platforms = lib.platforms.all;
+      # Previously marked broken for MinGW64 (see link), but this derivation now
+      # builds under pkgsCross.mingwW64 (Linux -> MinGW) with the dependency/packaging
+      # fixes in this branch.
       # See https://github.com/NixOS/nixpkgs/pull/295344#issuecomment-1992263658
-      broken = stdenv.hostPlatform.isMinGW && stdenv.hostPlatform.is64bit;
+      broken = false;
       maintainers = with lib.maintainers; [
         atemu
         jopejoe1
