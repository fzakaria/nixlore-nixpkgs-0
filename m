From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gstreamer.icamerasrc: add ipu7x and ipu75xa variants
Date: Wed, 15 Jul 2026 05:37:22 +0000
Message-ID: <542085.patch.10ea7605e7ec@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085/commits/10ea7605e7ec277f444518a514a3f69a6ec215f1
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ao Li <aoli.al@hotmail.com>
Co-Authored-By: Atlas Yu <pseudoc@163.com>
---
 .../libraries/gstreamer/default.nix           |  9 +++++++
 .../gstreamer/icamerasrc/default.nix          | 26 +++++++++++++------
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 21712e04da55..33195e8dec01 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -5,6 +5,7 @@
   apple-sdk,
   ipu6ep-camera-hal,
   ipu6epmtl-camera-hal,
+  ipu75xa-camera-hal,
 }:
 
 lib.makeScope newScope (
@@ -45,6 +46,14 @@ lib.makeScope newScope (
       ipu6-camera-hal = ipu6epmtl-camera-hal;
     };
 
+    icamerasrc-ipu7x = callPackage ./icamerasrc {
+      ipuVariant = "ipu7";
+    };
+    icamerasrc-ipu75xa = callPackage ./icamerasrc {
+      ipuVariant = "ipu7";
+      ipu7x-camera-hal = ipu75xa-camera-hal;
+    };
+
     # note: gst-python is in ../../python-modules/gst-python - called under python3Packages
   }
   // lib.optionalAttrs config.allowAliases {
diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
index e17ad896758f..6f734ae68aca 100644
--- a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
+++ b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
@@ -6,13 +6,22 @@
   pkg-config,
   gst_all_1,
   ipu6-camera-hal,
+  ipu7x-camera-hal,
+  ipuVariant ? "ipu6",
   libdrm,
   libva,
   apple-sdk_gstreamer,
 }:
-
+let
+  ipu-camera-hal =
+    {
+      ipu6 = ipu6-camera-hal;
+      ipu7 = ipu7x-camera-hal;
+    }
+    .${ipuVariant};
+in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "icamerasrc-${ipu6-camera-hal.ipuVersion}";
+  pname = "icamerasrc-${ipu-camera-hal.ipuVersion}";
   version = "20251226_1140_191_PTL_PV_IoT";
 
   src = fetchFromGitHub {
@@ -28,10 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
-    # https://github.com/intel/ipu6-camera-hal/issues/1
     export CHROME_SLIM_CAMHAL=ON
-    # https://github.com/intel/icamerasrc/issues/22
-    export STRIP_VIRTUAL_CHANNEL_CAMHAL=ON
   '';
 
   separateDebugInfo = true;
@@ -39,11 +45,15 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  configureFlags = [
+    "--enable-gstdrmformat=yes"
+  ];
+
   buildInputs = [
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
-    ipu6-camera-hal
+    ipu-camera-hal
     libdrm
     libva
   ]
@@ -60,11 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru = {
-    inherit (ipu6-camera-hal) ipuVersion;
+    inherit (ipu-camera-hal) ipuVersion;
   };
 
   meta = {
-    description = "GStreamer Plugin for MIPI camera support through the IPU6/IPU6EP/IPU6SE on Intel Tigerlake/Alderlake/Jasperlake platforms";
+    description = "GStreamer Plugin for MIPI camera support through the IPU6/IPU7 on Intel platforms";
     homepage = "https://github.com/intel/icamerasrc/tree/icamerasrc_slim_api";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
