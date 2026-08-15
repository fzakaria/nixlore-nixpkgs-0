From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openvino: add npu support
Date: Sat, 15 Aug 2026 17:15:21 +0000
Message-ID: <553041.patch.e884077356a3@nixpkgs.nixlore.dev>
In-Reply-To: <553041@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041/commits/e884077356a346ca188d9ea57dc4a1e8766e45ed
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 50 +++++++++++++++++++++++++---
 1 file changed, 45 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 19f24e4f8f21..49aeb9b30ad7 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   cudaSupport ? opencv.cudaSupport or false,
+  npuSupport ? false,
 
   # build
   scons,
@@ -27,6 +29,7 @@
   pugixml,
   snappy,
   onetbb,
+  zstd,
   cudaPackages,
 }:
 
@@ -51,11 +54,30 @@ let
     ]
   );
 
-in
+  npuCompiler = lib.optionalAttrs npuSupport (stdenv.mkDerivation {
+    pname = "openvino-intel-npu-compiler";
+    version = "8.2.0";
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openvino";
-  version = "2026.3.0";
+    src = fetchurl {
+      url = "https://storage.openvinotoolkit.org/dependencies/thirdparty/linux/npu_compiler/npu_compiler_vcl_ubuntu_24_04-8_2_0-9802763.tar.gz";
+      hash = "sha256-xfK2be5sQkzS2N1Qz5lYbSEABwMSG7/F7ZkRr1YiHkk=";
+    };
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      mkdir -p $out/lib
+
+      cp build_manifest.json $out/
+      cp lib/libopenvino_intel_npu_compiler.so $out/lib/
+      cp lib/libopenvino_intel_npu_compiler_loader.so $out/lib/
+      cp lib/libnpu_interpreter_runtime.so $out/lib/
+    '';
+  });
+
+  openvino = stdenv.mkDerivation (finalAttrs: {
+    pname = "openvino";
+    version = "2026.3.0";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
@@ -92,12 +114,18 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://aur.archlinux.org/cgit/aur.git/tree/010-openvino-change-install-paths.patch?h=openvino
     ./cmake-install-paths.patch
+  ] ++ lib.optionals npuSupport [
+    ./npu.patch
   ];
 
   dontUseSconsCheck = true;
   dontUseSconsBuild = true;
   dontUseSconsInstall = true;
 
+  preConfigure = lib.optionalString npuSupport ''
+    export NPU_PLUGIN_COMPILER_ROOT="${npuCompiler}"
+  '';
+
   cmakeFlags = [
     "-Wno-dev"
     "-DCMAKE_MODULE_PATH:PATH=${placeholder "out"}/lib/cmake"
@@ -129,7 +157,9 @@ stdenv.mkDerivation (finalAttrs: {
     # features
     (cmakeBool "ENABLE_INTEL_CPU" stdenv.hostPlatform.isx86_64)
     (cmakeBool "ENABLE_INTEL_GPU" true)
-    (cmakeBool "ENABLE_INTEL_NPU" stdenv.hostPlatform.isx86_64)
+    (cmakeBool "ENABLE_INTEL_NPU" (npuSupport && stdenv.hostPlatform.isx86_64))
+    (cmakeBool "ENABLE_INTEL_NPU_COMPILER" (npuSupport && stdenv.hostPlatform.isx86_64))
+
     (cmakeBool "ENABLE_JS" false)
     (cmakeBool "ENABLE_LTO" true)
     (cmakeBool "ENABLE_ONEDNN_FOR_GPU" false)
@@ -160,6 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
     pugixml
     snappy
     onetbb
+    zstd
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
@@ -170,6 +201,15 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir -p $python/lib
     mv $lib/lib/python* $python/lib/
+  ''
+  + lib.optionalString npuSupport ''
+    mkdir -p $lib/lib/openvino
+    cp ${npuCompiler}/lib/libopenvino_intel_npu_compiler*.so $lib/lib/openvino/
+    cp ${npuCompiler}/lib/libnpu_interpreter_runtime.so \
+      $lib/lib/openvino/libopenvino_intel_npu_vm_runtime.so
+
+    ln -s ${level-zero}/lib/libze_loader.so.1 \
+      $lib/lib/libze_loader.so.1
   '';
 
   postFixup = ''
