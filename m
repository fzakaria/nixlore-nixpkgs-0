From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: build with openssl
Date: Tue, 08 Dec 2026 12:43:04 +0000
Message-ID: <599224.patch.986017f0b5bf@nixpkgs.nixlore.dev>
In-Reply-To: <599224@nixpkgs.nixlore.dev>
References: <599224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599224/commits/986017f0b5bf75910438059666bdd571b8535a49
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnutls does currently not support PQC, and is not generally a desirable
cryptography backend. With the switch to openssl, gmp also became obsolete.
---
 pkgs/by-name/op/openur-ffmpeg/package.nix     |  3 +--
 pkgs/by-name/se/servarr-ffmpeg/package.nix    |  3 +--
 pkgs/development/libraries/ffmpeg/generic.nix | 12 ++++--------
 3 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openur-ffmpeg/package.nix b/pkgs/by-name/op/openur-ffmpeg/package.nix
index 85e33339de5a..e99abe14ffed 100644
--- a/pkgs/by-name/op/openur-ffmpeg/package.nix
+++ b/pkgs/by-name/op/openur-ffmpeg/package.nix
@@ -32,14 +32,13 @@ in
   withDrm = false;
   withDvdnav = false;
   withDvdread = false;
-  withGmp = false;
   withHarfbuzz = false;
   withNetwork = false;
   withNvcodec = false;
   withFontconfig = false;
   withFreetype = false;
   withFribidi = false;
-  withGnutls = false;
+  withOpenssl = false;
   withIconv = false;
   withLzma = false;
   withMp3lame = false;
diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
index bd64094bc982..257970219089 100644
--- a/pkgs/by-name/se/servarr-ffmpeg/package.nix
+++ b/pkgs/by-name/se/servarr-ffmpeg/package.nix
@@ -38,13 +38,12 @@ in
   withCudaLLVM = false;
   withCuvid = false;
   withDrm = false;
-  withGmp = false;
   withNetwork = false;
   withNvcodec = false;
   withFontconfig = false;
   withFreetype = false;
   withFribidi = false;
-  withGnutls = false;
+  withOpenssl = false;
   withIconv = false;
   withLzma = false;
   withMp3lame = false;
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index f42e3680a483..3f9886f6a672 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -92,8 +92,6 @@
   withFrei0r ? withFullDeps && withGPL, # frei0r video filtering
   withFribidi ? withHeadlessDeps, # Needed for drawtext filter
   withGme ? withFullDeps, # Game Music Emulator
-  withGmp ? withHeadlessDeps && withVersion3, # rtmp(t)e support
-  withGnutls ? withHeadlessDeps,
   withGsm ? withFullDeps, # GSM de/encoder
   withHarfbuzz ? withHeadlessDeps && lib.versionAtLeast version "6.1", # Needed for drawtext filter
   withIconv ? withHeadlessDeps,
@@ -128,6 +126,7 @@
   withOpenh264 ? withFullDeps, # H.264/AVC encoder
   withOpenjpeg ? withHeadlessDeps, # JPEG 2000 de/encoder
   withOpenmpt ? withHeadlessDeps, # Tracked music files decoder
+  withOpenssl ? withHeadlessDeps, # rtmp(t)e and https support
   withOpus ? withHeadlessDeps, # Opus de/encoder
   withPlacebo ? withFullDeps && !stdenv.hostPlatform.isDarwin, # libplacebo video processing library
   withPulse ? withSmallDeps && stdenv.hostPlatform.isLinux, # Pulseaudio input support
@@ -273,8 +272,7 @@
   frei0r,
   fribidi,
   game-music-emu,
-  gmp,
-  gnutls,
+  openssl,
   gsm,
   harfbuzz,
   intel-media-sdk,
@@ -674,9 +672,8 @@ stdenv.mkDerivation (
       (enableFeature withFrei0r "frei0r")
       (enableFeature withFribidi "libfribidi")
       (enableFeature withGme "libgme")
-      (enableFeature withGmp "gmp")
-      (enableFeature withGnutls "gnutls")
       (enableFeature withGsm "libgsm")
+      (enableFeature withOpenssl "openssl")
     ]
     ++ optionals (versionAtLeast version "6.1") [
       (enableFeature withHarfbuzz "libharfbuzz")
@@ -933,8 +930,6 @@ stdenv.mkDerivation (
       ++ optionals withFrei0r [ frei0r ]
       ++ optionals withFribidi [ fribidi ]
       ++ optionals withGme [ game-music-emu ]
-      ++ optionals withGmp [ gmp ]
-      ++ optionals withGnutls [ gnutls ]
       ++ optionals withGsm [ gsm ]
       ++ optionals withHarfbuzz [ harfbuzz ]
       ++ optionals withIconv [ libiconv ] # On Linux this should be in libc, do we really need it?
@@ -972,6 +967,7 @@ stdenv.mkDerivation (
       ++ optionals withOpenh264 [ openh264 ]
       ++ optionals withOpenjpeg [ openjpeg ]
       ++ optionals withOpenmpt [ libopenmpt ]
+      ++ optionals withOpenssl [ openssl ]
       ++ optionals withOpus [ libopus ]
       ++ optionals withPlacebo [
         (if (lib.versionAtLeast version "6.1") then libplacebo else libplacebo_5)
