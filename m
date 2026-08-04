From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg_9{,-headless,-full}: init at 9.0
Date: Tue, 04 Aug 2026 21:00:49 +0000
Message-ID: <549291.patch.b19ec74a84b2@nixpkgs.nixlore.dev>
In-Reply-To: <549291@nixpkgs.nixlore.dev>
References: <549291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549291/commits/b19ec74a84b2c45c0678802aa270cfadd7bb151d
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5)
---
 doc/release-notes/rl-2611.section.md          |  2 +
 pkgs/development/libraries/ffmpeg/default.nix |  8 +++
 pkgs/development/libraries/ffmpeg/generic.nix | 55 +++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  3 +
 4 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 627d57573989..c0380966a433 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -165,6 +165,8 @@
   To prevent loading the `early-default` library,
   set `inhibit-early-default-init` in `early-init.el`.
 
+- `ffmpeg_9`, `ffmpeg_9-headless`, and `ffmpeg_9-full` have been added.
+
 - `services.ceph` enabled the generation of Ceph log files at `/var/log/ceph/`.
   They were missing before because Ceph omitted logs when this directory was missing.
   Ceph logs can grow large, so you may want to configure rotation of these logs.
diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index ba90e4832369..c106e926404d 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -33,6 +33,10 @@ let
     version = "8.1.2";
     hash = "sha256-wJ3c8VVo/tK84K7bKYs/UWcln4mSO+tf/w5NLNjKhiI=";
   };
+  v9 = {
+    version = "9.0";
+    hash = "sha256-LbHwxvylAPh5lb/H+o+9eMVTB9X+tphrxYYX0cqAL0k=";
+  };
 in
 
 rec {
@@ -55,6 +59,10 @@ rec {
   ffmpeg_8-headless = mkFFmpeg v8 "headless";
   ffmpeg_8-full = mkFFmpeg v8 "full";
 
+  ffmpeg_9 = mkFFmpeg v9 "small";
+  ffmpeg_9-headless = mkFFmpeg v9 "headless";
+  ffmpeg_9-full = mkFFmpeg v9 "full";
+
   # Please make sure this is updated to new major versions once they
   # build and work on all the major platforms. If absolutely necessary
   # due to severe breaking changes, the bump can wait a little bit to
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 0ed318939295..e74d5ac7e01c 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -55,7 +55,7 @@
   withBzlib ? withHeadlessDeps,
   withCaca ? withFullDeps, # Textual display (ASCII art)
   withCdio ? withFullDeps && withGPL, # Audio CD grabbing
-  withCelt ? withFullDeps, # CELT decoder
+  withCelt ? withFullDeps && lib.versionOlder version "9.0", # CELT decoder, removed in 9.0
   withChromaprint ? withFullDeps, # Audio fingerprinting
   withCodec2 ? withFullDeps, # codec2 en/decoding
   withCuda ? withFullDeps && withNvcodec,
@@ -110,9 +110,11 @@
   withModplug ? withFullDeps && !stdenv.hostPlatform.isDarwin, # ModPlug support
   withMp3lame ? withHeadlessDeps, # LAME MP3 encoder
   withMysofa ? withFullDeps, # HRTF support via SOFAlizer
-  withNpp ? withFullDeps && withUnfree && config.cudaSupport, # Nvidia Performance Primitives-based code
+  # Nvidia Performance Primitives-based code, removed in 9.0
+  withNpp ? withFullDeps && withUnfree && config.cudaSupport && lib.versionOlder version "9.0",
   withNvdec ? withHeadlessDeps && withNvcodec,
   withNvenc ? withHeadlessDeps && withNvcodec,
+  withOnnxruntime ? false, # ONNX Runtime dnn backend, new in 9.0 (increases closure size by ~200 MB)
   withOpenal ? withFullDeps, # OpenAL 1.1 capture support
   withOpenapv ? withHeadlessDeps && lib.versionAtLeast version "8.0", # APV encoding support
   withOpencl ? withHeadlessDeps,
@@ -133,11 +135,20 @@
   withRubberband ? withFullDeps && withGPL && !stdenv.hostPlatform.isFreeBSD, # Rubberband filter
   withSamba ? withFullDeps && !stdenv.hostPlatform.isDarwin && withGPLv3, # Samba protocol
   withSdl2 ? withSmallDeps,
-  withShaderc ? withFullDeps && !stdenv.hostPlatform.isDarwin && lib.versionAtLeast version "5.0",
+  # Compiles the Vulkan shaders at runtime; 9.0 does it at build time instead,
+  # see withSpirvCompiler
+  withShaderc ?
+    withFullDeps
+    && !stdenv.hostPlatform.isDarwin
+    && lib.versionAtLeast version "5.0"
+    && lib.versionOlder version "9.0",
   withShine ? withFullDeps, # Fixed-point MP3 encoding
   withSnappy ? withFullDeps, # Snappy compression, needed for hap encoding
   withSoxr ? withHeadlessDeps, # Resampling via soxr
   withSpeex ? withHeadlessDeps, # Speex de/encoder
+  # glslc compiles the Vulkan shaders at build time; without it, 9.0 loses
+  # every Vulkan filter and encoder and several hwaccels
+  withSpirvCompiler ? withVulkan && lib.versionAtLeast version "9.0",
   withSrt ? withHeadlessDeps, # Secure Reliable Transport (SRT) protocol
   withSsh ? withHeadlessDeps, # SFTP protocol
   withSvg ? withFullDeps, # SVG protocol
@@ -322,6 +333,7 @@
   nv-codec-headers,
   nv-codec-headers-12,
   ocl-icd, # OpenCL ICD
+  onnxruntime,
   openal,
   openapv,
   opencl-headers, # OpenCL headers
@@ -341,6 +353,7 @@
   snappy,
   soxr,
   speex,
+  spirv-headers,
   srt,
   svt-av1,
   uavs3d,
@@ -427,6 +440,9 @@ assert buildSwscale -> buildAvutil;
 
 # External Library dependencies
 assert (withCuda || withCuvid || withNvdec || withNvenc) -> withNvcodec;
+assert withSpirvCompiler -> withVulkan;
+assert lib.versionAtLeast version "9.0" -> !(withCelt || withNpp || withShaderc);
+assert withOnnxruntime -> lib.versionAtLeast version "9.0";
 
 stdenv.mkDerivation (
   finalAttrs:
@@ -610,7 +626,11 @@ stdenv.mkDerivation (
       (enableFeature withBzlib "bzlib")
       (enableFeature withCaca "libcaca")
       (enableFeature withCdio "libcdio")
+    ]
+    ++ optionals (versionOlder version "9.0") [
       (enableFeature withCelt "libcelt")
+    ]
+    ++ [
       (enableFeature withChromaprint "chromaprint")
       (enableFeature withCodec2 "libcodec2")
       (enableFeature withCuda "cuda")
@@ -676,6 +696,11 @@ stdenv.mkDerivation (
       (enableFeature withNpp "libnpp")
       (enableFeature withNvdec "nvdec")
       (enableFeature withNvenc "nvenc")
+    ]
+    ++ optionals (versionAtLeast version "9.0") [
+      (enableFeature withOnnxruntime "libonnxruntime")
+    ]
+    ++ [
       (enableFeature withOpenal "openal")
     ]
     ++ optionals (versionAtLeast version "8.0") [
@@ -709,7 +734,7 @@ stdenv.mkDerivation (
       (enableFeature withSamba "libsmbclient")
       (enableFeature withSdl2 "sdl2")
     ]
-    ++ optionals (versionAtLeast version "5.0") [
+    ++ optionals (versionAtLeast version "5.0" && versionOlder version "9.0") [
       (enableFeature withShaderc "libshaderc")
     ]
     ++ [
@@ -806,6 +831,10 @@ stdenv.mkDerivation (
       "--cc=${stdenv.cc.targetPrefix}clang"
       "--cxx=${stdenv.cc.targetPrefix}clang++"
     ]
+    ++ optionals withSpirvCompiler [
+      # configure otherwise probes $PATH and takes whatever it finds
+      "--glslc=${lib.getExe' buildPackages.shaderc "glslc"}"
+    ]
     ++ optionals withCudaLLVM [
       # Unwrapped compiler because it will be retargeted and used freestanding with --cuda-device-only.
       "--nvcc=${lib.getExe buildPackages.clang.cc}"
@@ -825,9 +854,19 @@ stdenv.mkDerivation (
           map placeholder (lib.remove "data" finalAttrs.outputs) # We want to keep references to the data dir.
           ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc
           ++ lib.optional withCudaLLVM buildPackages.clang.cc
+          ++ lib.optional withSpirvCompiler buildPackages.shaderc.bin
           ++ lib.optional withMetal xcode;
       in
-      "remove-references-to ${lib.concatMapStringsSep " " (o: "-t ${o}") toStrip} config.h";
+      "remove-references-to ${lib.concatMapStringsSep " " (o: "-t ${o}") toStrip} config.h"
+      # a glslc that doesn't work is not an error to configure, it just drops
+      # every Vulkan component from the build
+      + lib.optionalString (withSpirvCompiler && buildAvfilter) ''
+
+        grep -q 'define CONFIG_AVGBLUR_VULKAN_FILTER 1' config_components.h || {
+          echo "configure disabled spirv_compiler: glslc did not work" >&2
+          exit 1
+        }
+      '';
 
     strictDeps = true;
 
@@ -906,6 +945,7 @@ stdenv.mkDerivation (
         cuda_cudart
         cuda_nvcc
       ]
+      ++ optionals withOnnxruntime [ onnxruntime ]
       ++ optionals withOpenal [ openal ]
       ++ optionals withOpenapv [ openapv ]
       ++ optionals withOpencl [
@@ -960,6 +1000,8 @@ stdenv.mkDerivation (
         vulkan-headers
         vulkan-loader
       ]
+      # swscale's SPIR-V backend, new in 9.0
+      ++ optionals (withVulkan && versionAtLeast version "9.0") [ spirv-headers ]
       ++ optionals withVvenc [ vvenc ]
       ++ optionals withWebp [ libwebp ]
       ++ optionals withWhisper [ whisper-cpp ]
@@ -1100,4 +1142,7 @@ stdenv.mkDerivation (
       "zerocallusedregs"
     ];
   }
+  # required for new packages (NPV-166); versions < 9.0 stay unset to avoid
+  # rebuilding them
+  // lib.optionalAttrs (lib.versionAtLeast version "9.0") { __structuredAttrs = true; }
 )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff5c2b2eed29..dab1fe21dea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5591,6 +5591,9 @@ with pkgs;
     ffmpeg_8
     ffmpeg_8-headless
     ffmpeg_8-full
+    ffmpeg_9
+    ffmpeg_9-headless
+    ffmpeg_9-full
     ffmpeg
     ffmpeg-headless
     ffmpeg-full
