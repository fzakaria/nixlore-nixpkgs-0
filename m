From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] onnxruntime: Add support for openvino execution provider
Date: Sun, 02 Nov 2025 09:40:35 +0000
Message-ID: <457745.patch.fec96ab94516@nixpkgs.nixlore.dev>
In-Reply-To: <457745@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745/commits/fec96ab94516d01f3b046adad8e540dd7833fbbb
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix       | 20 ++++++++++++++++---
 .../python-modules/onnxruntime/default.nix    |  2 ++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index d6410b0b0c9e..d72d1e4d2910 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -26,10 +26,12 @@
   pythonSupport ? true,
   cudaSupport ? config.cudaSupport,
   ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
+  openvinoSupport ? stdenv.isLinux,
   rocmSupport ? config.rocmSupport,
   withFullProtobuf ? false,
   cudaPackages ? { },
   rocmPackages,
+  openvino,
 }@inputs:
 
 let
@@ -187,6 +189,9 @@ effectiveStdenv.mkDerivation rec {
     rocmPackages.rocm-smi
     rocmPackages.roctracer
   ]
+  ++ lib.optionals openvinoSupport [
+    openvino
+  ]
   ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
     (darwinMinVersionHook "13.3")
   ];
@@ -236,8 +241,14 @@ effectiveStdenv.mkDerivation rec {
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
     (lib.cmakeBool "onnxruntime_USE_ROCM" rocmSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
-  ]
-  ++ lib.optionals pythonSupport [
+  ] ++ lib.optionals openvinoSupport [
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO" true)
+    (lib.cmakeFeature "onnxruntime_USE_OPENVINO_AUTO" (if effectiveStdenv.hostPlatform.system == "x86_64-linux" then "NPU,GPU,CPU" else "GPU"))
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO_GPU" true)
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO_CPU" (effectiveStdenv.hostPlatform.system == "x86_64-linux"))
+    (lib.cmakeBool "onnxruntime_USE_OPENVINO_NPU" (effectiveStdenv.hostPlatform.system == "x86_64-linux"))
+    (lib.cmakeFeature "OpenVINO_DIR" "${lib.getDev openvino}/runtime/cmake")
+  ] ++ lib.optionals pythonSupport [
     (lib.cmakeBool "onnxruntime_ENABLE_PYTHON" true)
   ]
   ++ lib.optionals cudaSupport [
@@ -261,7 +272,7 @@ effectiveStdenv.mkDerivation rec {
   ];
 
   env =
-    lib.optionalAttrs effectiveStdenv.cc.isClang {
+    {
       NIX_CFLAGS_COMPILE = "-Wno-error";
     }
     // lib.optionalAttrs rocmSupport {
@@ -284,6 +295,8 @@ effectiveStdenv.mkDerivation rec {
     !(
       cudaSupport
       || rocmSupport
+      # - enoent $out/lib/libonnxruntime_provider_shared.so when built with openvino support
+      || openvinoSupport
       || builtins.elem effectiveStdenv.buildPlatform.system [
         # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
         "aarch64-linux"
@@ -340,6 +353,7 @@ effectiveStdenv.mkDerivation rec {
     inherit protobuf;
     tests = lib.optionalAttrs pythonSupport {
       python = python3Packages.onnxruntime;
+      withTests = onnxruntime.override { openvinoSupport = false; };
     };
   };
 
diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 4d2ed826d456..bb8225df8e87 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -10,6 +10,7 @@
   re2,
 
   # dependencies
+  openvino,
   coloredlogs,
   numpy,
   packaging,
@@ -72,6 +73,7 @@ buildPythonPackage {
     ++ lib.optionals onnxruntime.passthru.ncclSupport [
       nccl # libnccl.so.XX
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ]
   );
 
   dependencies = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d556f008d00..b3a25287f8e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11072,6 +11072,7 @@ self: super: with self; {
       python3Packages = self;
       pythonSupport = true;
     };
+    inherit (pkgs) openvino;
   };
 
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
