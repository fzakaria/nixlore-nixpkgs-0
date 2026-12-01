From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdrangel: drop dab_lib, add libacars, fix APT demodulator detection
Date: Tue, 01 Dec 2026 23:26:10 +0000
Message-ID: <596333.patch.b70f8c77895e@nixpkgs.nixlore.dev>
In-Reply-To: <596333@nixpkgs.nixlore.dev>
References: <596333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596333/commits/b70f8c77895ec6f3eb9bf99557624ffe31ca7c3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- DAB is built in since 8.0.0 (modemdab), dab_lib is unused
- add libacars for the new ACARS demodulator (8.1.0)
- FindAptDec sets AptDec_FOUND but plugins/channelrx checks APT_FOUND,
  so the APT demodulator was silently skipped since 8.0.0

Assisted-by: omp:claude-opus-5-5
(cherry picked from commit bd3a0d94c39bfa44c22fe2ff28b0da59cecfce9d)
---
 pkgs/by-name/sd/sdrangel/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index cf4dea3d9cac..2da6a625251c 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -8,7 +8,6 @@
   cm256cc,
   cmake,
   codec2,
-  dab_lib,
   dsdcc,
   faad2,
   fetchFromGitHub,
@@ -20,6 +19,7 @@
   hidapi,
   ffmpeg,
   inmarsatc,
+  libacars,
   libiio,
   libogg,
   libopus,
@@ -57,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lnXTxuRzpfZNU10mytpw6EnfqiN5DZMGHT9k4LSEipQ=";
   };
 
+  # FindAptDec sets AptDec_FOUND but plugins/channelrx checks APT_FOUND,
+  # so the APT demodulator is silently skipped since 8.0.0
+  postPatch = ''
+    substituteInPlace cmake/Modules/FindAptDec.cmake \
+      --replace-fail "FIND_PACKAGE_HANDLE_STANDARD_ARGS(AptDec" "FIND_PACKAGE_HANDLE_STANDARD_ARGS(APT"
+  '';
+
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -74,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     cm256cc
     codec2
-    dab_lib
     dsdcc
     faad2
     ffmpeg
@@ -84,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     hackrf
     hidapi
+    libacars
     libbladeRF
     libiio
     libogg
@@ -121,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "APT_DIR" aptdec.outPath)
-    (lib.cmakeFeature "DAB_DIR" dab_lib.outPath)
+    (lib.cmakeFeature "LIBACARS_DIR" libacars.outPath)
     (lib.cmakeFeature "SGP4_DIR" sgp4.outPath)
     (lib.cmakeFeature "SOAPYSDR_DIR" soapysdr-with-plugins.outPath)
     (lib.cmakeBool "ENABLE_QT6" true)
