From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sonic-lineup: cleanup, add full_index for patch
Date: Sun, 03 May 2026 06:34:01 +0000
Message-ID: <516046.patch.2e29ac564d23@nixpkgs.nixlore.dev>
In-Reply-To: <516046@nixpkgs.nixlore.dev>
References: <516046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516046/commits/2e29ac564d2302a8963c5407448bdff76e4006ce
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-lineup/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/sonic-lineup/package.nix b/pkgs/by-name/so/sonic-lineup/package.nix
index 84cd80b8c286..b506c4ad8ba7 100644
--- a/pkgs/by-name/so/sonic-lineup/package.nix
+++ b/pkgs/by-name/so/sonic-lineup/package.nix
@@ -10,6 +10,7 @@
   fftwFloat,
   libfishsound,
   libid3tag,
+  libjack2,
   liblo,
   libmad,
   liboggz,
@@ -23,9 +24,8 @@
   serd,
   sord,
   capnproto,
-  pkg-config,
-  libjack2,
   libsForQt5,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,10 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (fetchpatch2 {
-      url = "https://github.com/sonic-visualiser/svcore/commit/5a7b517e43b7f0b3f03b7fc3145102cf4e5b0ffc.patch";
+      url = "https://github.com/sonic-visualiser/svcore/commit/5a7b517e43b7f0b3f03b7fc3145102cf4e5b0ffc.patch?full_index=1";
       stripLen = 1;
       extraPrefix = "svcore/";
-      sha256 = "sha256-DOCdQqCihkR0g/6m90DbJxw00QTpyVmFzCxagrVWKiI=";
+      hash = "sha256-ReFOGRyM7IXKOUuzNoGIVX+C+zMz3/fftQN7k5BHp0k=";
     })
     ./match-vamp.patch
     (fetchpatch2 {
@@ -57,10 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     boost
     bzip2
+    capnproto
     fftw
     fftwFloat
     libfishsound
     libid3tag
+    libjack2
     liblo
     libmad
     liboggz
@@ -73,14 +75,12 @@ stdenv.mkDerivation (finalAttrs: {
     rubberband
     serd
     sord
-    capnproto
-    libjack2
   ];
 
   nativeBuildInputs = [
     capnproto # capnp
-    pkg-config
     libsForQt5.wrapQtAppsHook
+    pkg-config
   ];
 
   strictDeps = true;
