From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sdr-j-fm: 3.20 -> 3.20-2025-10-07
Date: Fri, 03 Oct 2025 19:46:49 +0000
Message-ID: <448315.patch.1b32ce58a66a@nixpkgs.nixlore.dev>
In-Reply-To: <448315@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315/commits/1b32ce58a66a54ccbe93a52980049530073f215e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdr-j-fm/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
index 55c5ca80691b..c82e3adebfc5 100644
--- a/pkgs/by-name/sd/sdr-j-fm/package.nix
+++ b/pkgs/by-name/sd/sdr-j-fm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   qt5,
@@ -17,23 +16,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdr-j-fm";
-  version = "3.20";
+  version = "3.20-2025-10-07";
 
   src = fetchFromGitHub {
     owner = "JvanKatwijk";
     repo = "sdr-j-fm";
-    tag = finalAttrs.version;
-    hash = "sha256-qNSmBVY1n5+DR9k1d+nY11gBrYS7Ah774R2FMgCR4ks=";
+    rev = "e348cc0a4b4b16f716f36115400dfd861b9a0bd5";
+    hash = "sha256-Do2W+B4U8xxCwGRjrJNWkSpgcXG+2PXoemju5oef+jU=";
   };
 
-  patches = [
-    # Fix linking error, https://github.com/JvanKatwijk/sdr-j-fm/pull/26
-    (fetchpatch {
-      url = "https://github.com/JvanKatwijk/sdr-j-fm/pull/26/commits/b336b5175a267347e037adb333669e571f7bde01.patch";
-      hash = "sha256-xYNR6XZVSKKk+s/DQJFGaSGc2U+P1AWFIeiRnGfpZX8=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     qt5.wrapQtAppsHook
@@ -42,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qt5.qtbase
+    qt5.qtmultimedia
     libsForQt5.qwt6_1
     fftwFloat
     libsamplerate
@@ -56,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       # All of these features don't require an external dependencies, although it
       # may be implied - upstraem bundles everything they need in their repo.
       AIRSPY = true;
-      SDRPLAY = true;
       SDRPLAY_V3 = true;
       HACKRF = true;
       LIME = true;
