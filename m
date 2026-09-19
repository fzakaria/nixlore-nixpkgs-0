From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: 1.16.5 -> 1.18.2
Date: Sat, 19 Sep 2026 07:18:30 +0000
Message-ID: <564806.patch.3aeacd2b31e4@nixpkgs.nixlore.dev>
In-Reply-To: <564806@nixpkgs.nixlore.dev>
References: <564806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564806/commits/3aeacd2b31e4d2cf8ea7d7c2a6f66e3a16270d42
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added support for the metal backend on darwin... maybe.  Needs testing,
but I don't have the hardware.  Also corrected missing dependencies for
the CUDA backend. Added a few more consistency tests for the enable
flags

Still need to add support for Onnx and Rocm, but I haven't found the
time over the past few weeks, and I'm not a user of these backends, so
I'm releasing this as is.
---
 pkgs/by-name/ka/katago/package.nix | 61 +++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
index a4e3452116c1..71ba72221f87 100644
--- a/pkgs/by-name/ka/katago/package.nix
+++ b/pkgs/by-name/ka/katago/package.nix
@@ -1,6 +1,8 @@
 {
   stdenv,
+  apple-sdk,
   boost,
+  clangStdenv,
   cmake,
   config,
   cudaPackages,
@@ -10,9 +12,11 @@
   lib,
   libzip,
   makeWrapper,
+  ninja,
   ocl-icd,
   opencl-headers,
   openssl,
+  protobuf,
   writeShellScriptBin,
   enableAVX2 ? stdenv.hostPlatform.avx2Support,
   backend ? if config.cudaSupport then "cuda" else "opencl",
@@ -22,15 +26,28 @@
   enableTrtPlanCache ? false,
 }:
 
+# TODO: Handle onnx and rocm backends eventually
 assert lib.assertOneOf "backend" backend [
-  "opencl"
   "cuda"
-  "tensorrt"
   "eigen"
+  "metal"
+  # "onnx"
+  "opencl"
+  # "rocm"
+  "tensorrt"
 ];
 
+# Metal is only permitted on MacOS
+assert stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 || backend != "metal";
+
+# The TensorRT Plan Cache is only applicable to the trt backend
+assert !(enableTrtPlanCache && backend != "tensorrt");
+
+# cannot enable both TrtPlanCache and Contrib simultaneously, this is checked by CMake
+assert !(enableTrtPlanCache && enableContrib);
+
 let
-  githash = "ba938676d7f42d70950b3a535af2466fb642008c";
+  githash = "fd0723fdbc0e9d82cf269c9630af8c27c57c07c4";
   fakegit = writeShellScriptBin "git" "echo ${githash}";
   stdenv' =
     if
@@ -40,18 +57,20 @@ let
       ]
     then
       cudaPackages.backendStdenv
+    else if backend == "metal" then
+      clangStdenv
     else
       stdenv;
 in
 stdenv'.mkDerivation rec {
   pname = "katago";
-  version = "1.16.5";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "lightvector";
     repo = "katago";
     rev = "v${version}";
-    sha256 = "sha256-+s4JO6+UMyeSHUqyRFEhJD2kmsdhcydanFWjTqxC1Tc=";
+    sha256 = "sha256-Zotrh4bnMvQkTRfGznxj8VYTZ9qjBVDwrJ/1XF6olIE=";
   };
 
   nativeBuildInputs = [
@@ -59,17 +78,6 @@ stdenv'.mkDerivation rec {
     makeWrapper
   ];
 
-  # Included from release 1.16.2:
-  # https://github.com/lightvector/KataGo/commit/9030f72d152da42c1dd03590aa5116993ea842f6
-  # Doesn't apply cleanly as a patch so doing a quick replacement to the same effect.
-  prePatch = lib.optionalString (backend == "tensorrt") ''
-    nixLog "patching $PWD/cpp/CMakeLists.txt to work around outdated TensorRT version detection"
-    substituteInPlace "$PWD/cpp/CMakeLists.txt" \
-      --replace-fail \
-        'if(TENSORRT_VERSION VERSION_LESS 8.5)' \
-        'if(NOT TENSORRT_VERSION STREQUAL ".." AND TENSORRT_VERSION VERSION_LESS 8.5)'
-  '';
-
   buildInputs = [
     libzip
     boost
@@ -78,9 +86,8 @@ stdenv'.mkDerivation rec {
   ++ lib.optionals (backend == "cuda") (
     with cudaPackages;
     [
-      cccl
       cuda_cudart
-      cuda_nvcc
+      cuda_nvrtc
       cudnn
       libcublas
     ]
@@ -90,11 +97,16 @@ stdenv'.mkDerivation rec {
     [
       cuda_cudart
       tensorrt
+      protobuf
     ]
   )
   ++ lib.optionals (backend == "opencl") [
-    opencl-headers
     ocl-icd
+    opencl-headers
+  ]
+  ++ lib.optionals (backend == "metal") [
+    apple-sdk
+    ninja
   ]
   ++ lib.optionals enableContrib [ openssl ]
   ++ lib.optionals enableTcmalloc [ gperftools ];
@@ -110,6 +122,9 @@ stdenv'.mkDerivation rec {
   ++ lib.optionals enableContrib [
     (lib.cmakeBool "BUILD_DISTRIBUTED" true)
     (lib.cmakeFeature "GIT_EXECUTABLE" "${fakegit}/bin/git")
+  ]
+  ++ lib.optionals (backend == "metal") [
+    "-GNinja"
   ];
 
   preConfigure = ''
@@ -132,12 +147,12 @@ stdenv'.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Go engine modeled after AlphaGo Zero";
     mainProgram = "katago";
     homepage = "https://github.com/lightvector/katago";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.omnipotententity ];
-    platforms = [ "x86_64-linux" ];
+    license = licenses.mit;
+    maintainers = [ maintainers.omnipotententity ];
+    platforms = platforms.unix;
   };
 }
