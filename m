From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gst_all_1.gst-plugins-bad: package additional plugins
Date: Wed, 12 Aug 2026 11:53:58 +0000
Message-ID: <551844.patch.853eed3b2bdd@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/853eed3b2bdd7e2640e8b314767f76ac95a8a491
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/bad/default.nix       | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 8637844541d1..03a7de66246c 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -101,6 +101,7 @@
   zxing-cpp,
   usrsctp,
   libltc,
+  zvbi,
   directoryListingUpdater,
   enableGplPlugins ? true,
   bluezSupport ? stdenv.hostPlatform.isLinux,
@@ -122,6 +123,13 @@
   # disabled by default for now to reduce closure size
   onnxSupport ? false,
   onnxruntime,
+  # build additional plugins that are rarely used
+  # transitional flag until we move to a gst-plugins-rs style plugin selection system
+  enableAdditionalPlugins ? false,
+  google-cloud-cpp,
+  crc32c, # from google-cloud-cpp
+  tinyalsa,
+  vo-amrwbenc,
 }:
 
 let
@@ -222,6 +230,13 @@ stdenv.mkDerivation (finalAttrs: {
     wildmidi
     svt-av1
     libltc # used by timecode plugin
+    zvbi
+  ]
+  ++ lib.optionals enableAdditionalPlugins [
+    tinyalsa
+    vo-amrwbenc
+    google-cloud-cpp
+    crc32c
   ]
   ++ lib.optionals onnxSupport [
     onnxruntime
@@ -342,15 +357,15 @@ stdenv.mkDerivation (finalAttrs: {
     opensles = false; # not packaged in nixpkgs as of writing
     svthevcenc = false; # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
     svtjpegxs = false; # not packaged in nixpkgs as of writing
-    teletext = false;
-    tinyalsa = false;
-    voamrwbenc = false;
+    teletext = enableAdditionalPlugins;
+    tinyalsa = enableAdditionalPlugins;
+    voamrwbenc = enableAdditionalPlugins;
     vulkan = vulkanSupport;
     wasapi = false; # not packaged in nixpkgs as of writing / no Windows support
     wasapi2 = false; # not packaged in nixpkgs as of writing / no Windows support
     wpe = false; # required `wpe-webkit` library not packaged in nixpkgs as of writing
     wpe2 = false;
-    gs = false; # depends on `google-cloud-cpp`
+    gs = enableAdditionalPlugins; # depends on `google-cloud-cpp`
     onnx = onnxSupport;
     openaptx = true; # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
     opencv = opencvSupport; # Reduces rebuild size when `config.cudaSupport = true`
@@ -457,6 +472,7 @@ stdenv.mkDerivation (finalAttrs: {
         enableZbar = true;
         faacSupport = true;
         opencvSupport = true;
+        enableAdditionalPlugins = true;
       };
 
       lgplOnly = gst-plugins-bad.override {
