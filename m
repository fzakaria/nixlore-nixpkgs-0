From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] treewide: remove all occurences of `inherit (gst_all_1) ...`
Date: Mon, 16 Nov 2026 03:03:03 +0000
Message-ID: <588864.patch.d682cdf5250f@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/d682cdf5250f870210a59fa856975e6fd4fc6130
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done with the following hand written fish script:
```fish
#!/usr/bin/env fish

set gstpackages apple-sdk_gstreamer gst-devtools gst-editing-services gst-libav \
    gst-plugins-bad gst-plugins-base gst-plugins-good gst-plugins-rs gst-plugins-ugly \
    gst-rtsp-server gstreamer gstreamermm icamerasrc-ipu6 icamerasrc-ipu6ep \
    icamerasrc-ipu6epmtl icamerasrc-ipu75xa icamerasrc-ipu7x

for file in (rg -U 'inherit \(gst_all_1\)[a-z-\s]*;' pkgs --files-with-matches)
    for pkg in $gstpackages
        sd 'inherit \(gst_all_1\)' inherit $file
        if rg -q $pkg $file && ! rg -qU ",\s*$pkg," $file
            sd gst_all_1, "gst_all_1, $pkg," $file
        end
    end
    nixfmt $file
    if ! rg -q 'gst_all_1[^,]' $file
        sd -A gst_all_1,\n '' $file
    end
    nixfmt $file
end

nix fmt
```

this shouldn't create any rebuilds
---
 pkgs/by-name/di/dino/package.nix               | 5 ++++-
 pkgs/by-name/fa/faad2/package.nix              | 3 +--
 pkgs/by-name/ga/gajim/package.nix              | 3 +--
 pkgs/by-name/gm/gmrender-resurrect/package.nix | 3 +--
 pkgs/by-name/gt/gtkd/package.nix               | 3 +--
 pkgs/by-name/ho/hotdoc/package.nix             | 3 +--
 pkgs/by-name/li/libde265/package.nix           | 3 +--
 pkgs/by-name/li/libsndfile/package.nix         | 3 +--
 pkgs/by-name/li/libvpx/package.nix             | 3 +--
 pkgs/by-name/or/orc/package.nix                | 3 +--
 pkgs/by-name/pd/pdfpc/package.nix              | 3 +--
 pkgs/by-name/pu/pulseaudio/package.nix         | 3 +--
 pkgs/development/libraries/opencv/4.x.nix      | 3 +--
 pkgs/development/libraries/qt-6/default.nix    | 3 +--
 14 files changed, 17 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/di/dino/package.nix b/pkgs/by-name/di/dino/package.nix
index 4f349dd13814..1069d9357b9a 100644
--- a/pkgs/by-name/di/dino/package.nix
+++ b/pkgs/by-name/di/dino/package.nix
@@ -28,6 +28,9 @@
   libnice,
   gnutls,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   webrtc-audio-processing,
 }:
 
@@ -35,7 +38,7 @@
 # Everything that is disabled per default has to been seen experimental and should not be enabled without strong reasoning.
 # see https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649662176
 let
-  inherit (gst_all_1)
+  inherit
     gstreamer
     gst-plugins-base
     ;
diff --git a/pkgs/by-name/fa/faad2/package.nix b/pkgs/by-name/fa/faad2/package.nix
index c6c47d91641a..2d9d76b112a6 100644
--- a/pkgs/by-name/fa/faad2/package.nix
+++ b/pkgs/by-name/fa/faad2/package.nix
@@ -5,7 +5,6 @@
   cmake,
 
   # for passthru.tests
-  gst_all_1,
   gst-plugins-bad,
   mpd,
   ocamlPackages,
@@ -35,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit mpd vlc;
-    inherit (gst_all_1) gst-plugins-bad;
+    inherit gst-plugins-bad;
     ocaml-faad = ocamlPackages.faad;
   };
 
diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
index a02a038a769d..362fc08111a0 100644
--- a/pkgs/by-name/ga/gajim/package.nix
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -16,7 +16,6 @@
   # Optional dependencies
   enableJingle ? true,
   farstream,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -37,7 +36,7 @@
   extraPythonPackages ? ps: [ ],
 }:
 let
-  inherit (gst_all_1)
+  inherit
     gstreamer
     gst-plugins-base
     gst-libav
diff --git a/pkgs/by-name/gm/gmrender-resurrect/package.nix b/pkgs/by-name/gm/gmrender-resurrect/package.nix
index 883a8cd4d9bc..fbf4bbdccdc3 100644
--- a/pkgs/by-name/gm/gmrender-resurrect/package.nix
+++ b/pkgs/by-name/gm/gmrender-resurrect/package.nix
@@ -5,7 +5,6 @@
   autoreconfHook,
   pkg-config,
   makeWrapper,
-  gst_all_1,
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -18,7 +17,7 @@
 let
   version = "0.3.1";
 
-  inherit (gst_all_1)
+  inherit
     gstreamer
     gst-plugins-base
     gst-plugins-good
diff --git a/pkgs/by-name/gt/gtkd/package.nix b/pkgs/by-name/gt/gtkd/package.nix
index da57b294d2b6..d5a763cda8cc 100644
--- a/pkgs/by-name/gt/gtkd/package.nix
+++ b/pkgs/by-name/gt/gtkd/package.nix
@@ -7,7 +7,6 @@
   cairo,
   dcompiler ? ldc,
   gdk-pixbuf,
-  gst_all_1,
   gstreamer,
   gst-plugins-base,
   gst-plugins-bad,
@@ -24,7 +23,7 @@
 }:
 
 let
-  inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
+  inherit gstreamer gst-plugins-base gst-plugins-bad;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtkd";
diff --git a/pkgs/by-name/ho/hotdoc/package.nix b/pkgs/by-name/ho/hotdoc/package.nix
index a90cc8440840..b9a8c6ecb3ac 100644
--- a/pkgs/by-name/ho/hotdoc/package.nix
+++ b/pkgs/by-name/ho/hotdoc/package.nix
@@ -12,7 +12,6 @@
   json-glib,
   libxml2,
   llvmPackages,
-  gst_all_1,
   gstreamer,
   gst-plugins-base,
 }:
@@ -111,7 +110,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   passthru.tests = {
-    inherit (gst_all_1) gstreamer gst-plugins-base;
+    inherit gstreamer gst-plugins-base;
   };
 
   meta = {
diff --git a/pkgs/by-name/li/libde265/package.nix b/pkgs/by-name/li/libde265/package.nix
index 9b2c41cf3f27..874ef28bb905 100644
--- a/pkgs/by-name/li/libde265/package.nix
+++ b/pkgs/by-name/li/libde265/package.nix
@@ -11,7 +11,6 @@
   imagemagick,
   libheif,
   imlib2Full,
-  gst_all_1,
   gst-plugins-bad,
 }:
 
@@ -37,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit imagemagick libheif imlib2Full;
-    inherit (gst_all_1) gst-plugins-bad;
+    inherit gst-plugins-bad;
 
     test-corpus-decode = callPackage ./test-corpus-decode.nix {
       libde265 = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index b952b5918500..dde5f391c5a3 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -18,7 +18,6 @@
   # for passthru.tests
   audacity,
   freeswitch,
-  gst_all_1,
   gst-plugins-bad,
   libsamplerate,
   moc,
@@ -130,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
       soundfile
       wavefile
       ;
-    inherit (gst_all_1) gst-plugins-bad;
+    inherit gst-plugins-bad;
     lame = (lame.override { sndfileFileIOSupport = true; });
   };
 
diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 73b036b5b7c7..69906636ddd9 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -46,7 +46,6 @@
 
   # for passthru.tests
   ffmpeg,
-  gst_all_1,
   gst-plugins-good,
 }:
 
@@ -259,7 +258,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''moveToOutput bin "$bin" '';
 
   passthru.tests = {
-    inherit (gst_all_1) gst-plugins-good;
+    inherit gst-plugins-good;
     ffmpeg = ffmpeg.override { withVpx = true; };
   };
 
diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index c75eaf3cc9a5..9f3c244d5056 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -15,7 +15,6 @@
 
   # for passthru.tests
   gnuradio,
-  gst_all_1,
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -74,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit (gst_all_1) gst-plugins-good gst-plugins-bad gst-plugins-ugly;
+      inherit gst-plugins-good gst-plugins-bad gst-plugins-ugly;
       inherit gnuradio vips;
       qt6-qtmultimedia = qt6.qtmultimedia;
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
diff --git a/pkgs/by-name/pd/pdfpc/package.nix b/pkgs/by-name/pd/pdfpc/package.nix
index a5daf64d01b5..f688f50d5c18 100644
--- a/pkgs/by-name/pd/pdfpc/package.nix
+++ b/pkgs/by-name/pd/pdfpc/package.nix
@@ -9,7 +9,6 @@
   libgee,
   poppler,
   libpthread-stubs,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -26,7 +25,7 @@
 }:
 
 let
-  inherit (gst_all_1)
+  inherit
     gstreamer
     gst-plugins-base
     gst-plugins-good
diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 4472652e6ea1..9580128b62df 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -31,7 +31,6 @@
   speexdsp,
   systemdLibs,
   webrtc-audio-processing_1,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -167,7 +166,7 @@ stdenv.mkDerivation rec {
     # aptX and LDAC codecs are in gst-plugins-bad so far, rtpldacpay is in -good
     ++ lib.optionals (bluetoothSupport && advancedBluetoothCodecs) (
       builtins.attrValues {
-        inherit (gst_all_1)
+        inherit
           gst-plugins-bad
           gst-plugins-good
           gst-plugins-base
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 1b36e23bdf67..68c10382337e 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -63,7 +63,6 @@
   ffmpeg_8-headless,
   enableGStreamer ? true,
   elfutils,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -646,7 +645,7 @@ effectiveStdenv.mkDerivation {
     cudaSupport = enableCuda;
 
     tests = {
-      inherit (gst_all_1) gst-plugins-bad;
+      inherit gst-plugins-bad;
 
       opencv4-tests = callPackage ./tests.nix {
         inherit
diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 44b108bc0c73..c7374ac2ebe5 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -10,7 +10,6 @@
   makeSetupHook,
   makeWrapper,
   runCommand,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -88,7 +87,7 @@ let
       qtlocation = callPackage ./modules/qtlocation.nix { };
       qtlottie = callPackage ./modules/qtlottie.nix { };
       qtmultimedia = callPackage ./modules/qtmultimedia {
-        inherit (gst_all_1)
+        inherit
           gstreamer
           gst-plugins-bad
           gst-plugins-base
