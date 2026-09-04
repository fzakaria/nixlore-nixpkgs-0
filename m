From: "Simon Chatterjee" <sichatte@cisco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-full: enable libplacebo on darwin
Date: Fri, 04 Sep 2026 14:26:22 +0000
Message-ID: <559909.patch.c7194892483c@nixpkgs.nixlore.dev>
In-Reply-To: <559909@nixpkgs.nixlore.dev>
References: <559909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559909/commits/c7194892483c39c1f9b99052cb7d2eabe2bc29ba
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 2c1bee61ae3f..c206a098f940 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -123,7 +123,7 @@
   withOpenjpeg ? withHeadlessDeps, # JPEG 2000 de/encoder
   withOpenmpt ? withHeadlessDeps, # Tracked music files decoder
   withOpus ? withHeadlessDeps, # Opus de/encoder
-  withPlacebo ? withFullDeps && !stdenv.hostPlatform.isDarwin, # libplacebo video processing library
+  withPlacebo ? withFullDeps, # libplacebo video processing library
   withPulse ? withSmallDeps && stdenv.hostPlatform.isLinux, # Pulseaudio input support
   withQrencode ? withFullDeps && lib.versionAtLeast version "7", # QR encode generation
   withQuirc ? withFullDeps && lib.versionAtLeast version "7", # QR decoding
@@ -160,7 +160,7 @@
   withVorbis ? withHeadlessDeps, # Vorbis de/encoding, native encoder exists
   withVpl ? withFullDeps && stdenv.hostPlatform.isLinux, # Hardware acceleration via intel libvpl
   withVpx ? withHeadlessDeps && stdenv.buildPlatform == stdenv.hostPlatform, # VP8 & VP9 de/encoding
-  withVulkan ? withHeadlessDeps && !stdenv.hostPlatform.isDarwin,
+  withVulkan ? withHeadlessDeps && (!stdenv.hostPlatform.isDarwin || withFullDeps),
   withVvenc ? withFullDeps && lib.versionAtLeast version "7.1", # H.266/VVC encoding
   withWebp ? withHeadlessDeps, # WebP encoder
   withWhisper ? withFullDeps && lib.versionAtLeast version "8.0", # Whisper speech recognition
@@ -1059,7 +1059,7 @@ stdenv.mkDerivation (
         addDriverRunpath ${placeholder "lib"}/lib/libavutil.so
       ''
       # https://trac.ffmpeg.org/ticket/10809
-      + optionalString (versionAtLeast version "5.0" && withVulkan && !stdenv.hostPlatform.isMinGW) ''
+      + optionalString (versionAtLeast version "5.0" && withVulkan && stdenv.hostPlatform.isLinux) ''
         patchelf $lib/lib/libavcodec.so --add-needed libvulkan.so --add-rpath ${
           lib.makeLibraryPath [ vulkan-loader ]
         }
