From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa: Only build OpenCL stuff on platforms where it works
Date: Wed, 29 Oct 2025 22:42:53 +0000
Message-ID: <456839.patch.535716a66bde@nixpkgs.nixlore.dev>
In-Reply-To: <456839@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839/commits/535716a66bdee76a96c94849a020df946ebd50da
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhere in OpenCL-related code (SPIRV-LLVM-Translator at minimum), things go wrong when running `mesa_clc` for OpenCL-using drivers on big-endian:

  Invalid extended instruction import ‘nepOs.LC’

Based on upstream issues and blog posts, the issue is likely in at least SPIRV-LLVM-Translator, so this one will have BE added to
its badPlatforms in the future.

When SPIRV-LLVM-Translator is unavailable, don't bother with any OpenCL stuff.
---
 pkgs/development/libraries/mesa/default.nix | 63 +++++++++++++++------
 1 file changed, 46 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 50094b9f3ca9..5e5334ad6f6c 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -54,18 +54,14 @@
   # We enable as many drivers as possible here, to build cross tools
   # and support emulation use cases (emulated x86_64 on aarch64, etc)
   galliumDrivers ? [
-    "asahi" # Apple AGX
-    "crocus" # Intel legacy
     "d3d12" # WSL emulated GPU (aka Dozen)
     "ethosu" # ARM Ethos NPU
     "etnaviv" # Vivante GPU designs (mostly NXP/Marvell SoCs)
     "freedreno" # Qualcomm Adreno (all Qualcomm SoCs)
     "i915" # Intel extra legacy
-    "iris" # new Intel (Broadwell+)
     "lima" # ARM Mali 4xx
     "llvmpipe" # software renderer
     "nouveau" # Nvidia
-    "panfrost" # ARM Mali Midgard and up (T/G series)
     "r300" # very old AMD
     "r600" # less old AMD
     "radeonsi" # new AMD (GCN+)
@@ -77,20 +73,30 @@
     "vc4" # Broadcom VC4 (Raspberry Pi 0-3)
     "virgl" # QEMU virtualized GPU (aka VirGL)
     "zink" # generic OpenGL over Vulkan, experimental
+  ]
+  # See platformOpenCLWorks
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform spirv-llvm-translator) [
+    "asahi" # Apple AGX
+    "crocus" # Intel legacy
+    "iris" # new Intel (Broadwell+)
+    "panfrost" # ARM Mali Midgard and up (T/G series)
   ],
   vulkanDrivers ? [
     "amd" # AMD (aka RADV)
-    "asahi" # Apple AGX
     "broadcom" # Broadcom VC5 (Raspberry Pi 4, aka V3D)
     "freedreno" # Qualcomm Adreno (all Qualcomm SoCs)
     "gfxstream" # Android virtualized GPU
+    "microsoft-experimental" # WSL virtualized GPU (aka DZN/Dozen)
+    "swrast" # software renderer (aka Lavapipe)
+  ]
+  # See platformOpenCLWorks
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform spirv-llvm-translator) [
+    "asahi" # Apple AGX
     "imagination" # PowerVR Rogue (currently N/A)
-    "intel_hasvk" # Intel Haswell/Broadwell, "legacy" Vulkan driver (https://www.phoronix.com/news/Intel-HasVK-Drop-Dead-Code)
     "intel" # new Intel (aka ANV)
-    "microsoft-experimental" # WSL virtualized GPU (aka DZN/Dozen)
+    "intel_hasvk" # Intel Haswell/Broadwell, "legacy" Vulkan driver (https://www.phoronix.com/news/Intel-HasVK-Drop-Dead-Code)
     "nouveau" # Nouveau (aka NVK)
     "panfrost" # ARM Mali Midgard and up (T/G series)
-    "swrast" # software renderer (aka Lavapipe)
   ]
   ++
     lib.optionals
@@ -141,6 +147,9 @@ let
 
   needNativeCLC = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  # See spirv-llvm-translator.meta.badPlatforms for details
+  platformOpenCLWorks = lib.meta.availableOn stdenv.hostPlatform spirv-llvm-translator;
+
   common = import ./common.nix { inherit lib fetchFromGitLab; };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -168,9 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-    # OpenCL drivers pull in ~1G of extra LLVM stuff, so don't install them
-    # if the user didn't explicitly ask for it
-    "opencl"
     # the Dozen drivers depend on libspirv2dxil, but link it statically, and
     # libspirv2dxil itself is pretty chonky, so relocate it to its own output in
     # case anything wants to use it at some point
@@ -184,6 +190,11 @@ stdenv.mkDerivation (finalAttrs: {
     # - for a cross build (needNativeCLC = true), we provide mesa with `*-clc`
     #   binaries, so it skips building & installing any new CLC files.
     "cross_tools"
+  ]
+  ++ lib.optionals platformOpenCLWorks [
+    # OpenCL drivers pull in ~1G of extra LLVM stuff, so don't install them
+    # if the user didn't explicitly ask for it
+    "opencl"
   ];
 
   # Keep build-ids so drivers can use them for caching, etc.
@@ -227,7 +238,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "clang-libdir" "${lib.getLib llvmPackages.clang-unwrapped}/lib")
 
     # Rusticl, new OpenCL frontend
-    (lib.mesonBool "gallium-rusticl" true)
+    (lib.mesonBool "gallium-rusticl" platformOpenCLWorks)
     (lib.mesonOption "gallium-rusticl-enable-drivers" "auto")
 
     # Enable more sensors in gallium-hud
@@ -248,11 +259,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "video-codecs" "all")
   ]
   ++ lib.optionals (!needNativeCLC) [
-    # Build and install extra tools for cross
-    (lib.mesonOption "tools" "asahi,panfrost")
     (lib.mesonBool "install-mesa-clc" true)
     (lib.mesonBool "install-precomp-compiler" true)
   ]
+  # These need OpenCL / libclc support
+  ++ lib.optionals (!needNativeCLC && platformOpenCLWorks) [
+    # Build and install extra tools for cross
+    (lib.mesonOption "tools" "asahi,panfrost")
+  ]
   ++ lib.optionals needNativeCLC [
     (lib.mesonOption "mesa-clc" "system")
     (lib.mesonOption "precomp-compiler" "system")
@@ -283,9 +297,7 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.clang-unwrapped
     llvmPackages.libllvm
     lm_sensors
-    mesa-libclc
     python3Packages.python # for shebang
-    spirv-llvm-translator
     udev
     vulkan-loader
     wayland
@@ -296,6 +308,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withValgrind [
     valgrind-light
+  ]
+  ++ lib.optionals platformOpenCLWorks [
+    mesa-libclc
+    spirv-llvm-translator
   ];
 
   depsBuildBuild = [
@@ -346,10 +362,14 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput bin/pco_clc $cross_tools
     moveToOutput bin/vtn_bindgen2 $cross_tools
 
+  ''
+  + lib.optionalString platformOpenCLWorks ''
     moveToOutput "lib/lib*OpenCL*" $opencl
     # Construct our own .icd file that contains an absolute path.
     mkdir -p $opencl/etc/OpenCL/vendors/
     echo $opencl/lib/libRusticlOpenCL.so > $opencl/etc/OpenCL/vendors/rusticl.icd
+  ''
+  + ''
 
     moveToOutput bin/spirv2dxil $spirv2dxil
     moveToOutput "lib/libspirv_to_dxil*" $spirv2dxil
@@ -381,7 +401,16 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --host --update $out/bin/*
 
     # add RPATH here so Zink can find libvulkan.so
-    patchelf --add-rpath ${vulkan-loader}/lib $out/lib/libgallium*.so $opencl/lib/libRusticlOpenCL.so
+    patchelf --add-rpath ${vulkan-loader}/lib ${
+      lib.strings.concatStringsSep " " (
+        [
+          "$out/lib/libgallium*.so"
+        ]
+        ++ lib.optionals platformOpenCLWorks [
+          "$opencl/lib/libRusticlOpenCL.so"
+        ]
+      )
+    }
   '';
 
   passthru = {
