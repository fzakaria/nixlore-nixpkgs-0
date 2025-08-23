From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.llama-cpp-python: allow to unvendorize llama-cpp
Date: Sat, 23 Aug 2025 03:51:07 +0000
Message-ID: <436070.patch.d0c7e3065cfe@nixpkgs.nixlore.dev>
In-Reply-To: <436070@nixpkgs.nixlore.dev>
References: <436070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436070/commits/d0c7e3065cfead6ba8d9d988e28fe7f4385395c7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-vulkan/package.nix  |   4 +-
 .../llama-cpp-python/default.nix              | 100 +++++++++++-------
 2 files changed, 61 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
index 39ff8a5dfdfd..ac05b9f1b345 100644
--- a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
@@ -1,3 +1,3 @@
-{ llama-cpp }:
+{ llama-cpp, ... }@args:
 
-llama-cpp.override { vulkanSupport = true; }
+llama-cpp.override ({ vulkanSupport = true; } // (removeAttrs args [ "llama-cpp" ]))
diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 4512c9529756..9c4b9ee94441 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  gcc13Stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -11,13 +10,13 @@
   ninja,
 
   # build-system
-  pathspec,
-  pyproject-metadata,
   scikit-build-core,
 
   # dependencies
   diskcache,
   jinja2,
+  llama-cpp ? null,
+  llama-cpp-vulkan,
   numpy,
   typing-extensions,
 
@@ -33,10 +32,12 @@
   config,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
-
 }:
 let
-  stdenvTarget = if cudaSupport then gcc13Stdenv else stdenv;
+  useVendoredLlamaCpp = llama-cpp == null;
+  llama-cpp' = llama-cpp.override {
+    inherit cudaSupport cudaPackages;
+  };
 in
 buildPythonPackage rec {
   pname = "llama-cpp-python";
@@ -50,7 +51,13 @@ buildPythonPackage rec {
     hash = "sha256-EUDtCv86J4bznsTqNsdgj1IYkAu83cf+RydFTUb2NEE=";
     fetchSubmodules = true;
   };
-  # src = /home/gaetan/llama-cpp-python;
+
+  postPatch = lib.optionalString (llama-cpp != null) ''
+    for module in _ggml llama_cpp llava_cpp mtmd_cpp; do
+      substituteInPlace llama_cpp/$module.py \
+        --replace-fail '_base_path = pathlib.Path(os.path.abspath(os.path.dirname(__file__)))' '_base_path = pathlib.Path("${llama-cpp'}")'
+    done
+  '';
 
   patches = [
     # Fix test failure on a machine with no metal devices (e.g. nix-community darwin builder)
@@ -64,25 +71,29 @@ buildPythonPackage rec {
   ];
 
   dontUseCmakeConfigure = true;
-  SKBUILD_CMAKE_ARGS = lib.strings.concatStringsSep ";" (
-    # Set GGML_NATIVE=off. Otherwise, cmake attempts to build with
-    # -march=native* which is either a no-op (if cc-wrapper is able to ignore
-    # it), or an attempt to build a non-reproducible binary.
-    #
-    # This issue was spotted when cmake rules appended feature modifiers to
-    # -mcpu, breaking linux build as follows:
-    #
-    # cc1: error: unknown value ‘native+nodotprod+noi8mm+nosve’ for ‘-mcpu’
-    [
-      "-DGGML_NATIVE=off"
-      "-DGGML_BUILD_NUMBER=1"
-    ]
-    ++ lib.optionals cudaSupport [
-      "-DGGML_CUDA=on"
-      "-DCUDAToolkit_ROOT=${lib.getDev cudaPackages.cuda_nvcc}"
-      "-DCMAKE_CUDA_COMPILER=${lib.getExe cudaPackages.cuda_nvcc}"
-    ]
-  );
+  SKBUILD_CMAKE_ARGS =
+    if useVendoredLlamaCpp then
+      (lib.strings.concatStringsSep ";" (
+        # Set GGML_NATIVE=off. Otherwise, cmake attempts to build with
+        # -march=native* which is either a no-op (if cc-wrapper is able to ignore
+        # it), or an attempt to build a non-reproducible binary.
+        #
+        # This issue was spotted when cmake rules appended feature modifiers to
+        # -mcpu, breaking linux build as follows:
+        #
+        # cc1: error: unknown value ‘native+nodotprod+noi8mm+nosve’ for ‘-mcpu’
+        [
+          "-DGGML_NATIVE=off"
+          "-DGGML_BUILD_NUMBER=1"
+        ]
+        ++ lib.optionals cudaSupport [
+          "-DGGML_CUDA=on"
+          "-DCUDAToolkit_ROOT=${lib.getDev cudaPackages.cuda_nvcc}"
+          "-DCMAKE_CUDA_COMPILER=${lib.getExe cudaPackages.cuda_nvcc}"
+        ]
+      ))
+    else
+      "-DLLAMA_BUILD=off";
 
   enableParallelBuilding = true;
 
@@ -92,21 +103,10 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    pathspec
-    pyproject-metadata
     scikit-build-core
   ];
 
-  buildInputs = lib.optionals cudaSupport (
-    with cudaPackages;
-    [
-      cuda_cudart # cuda_runtime.h
-      cuda_cccl # <thrust/*>
-      libcublas # cublas_v2.h
-    ]
-  );
-
-  stdenv = stdenvTarget;
+  buildInputs = lib.optional useVendoredLlamaCpp llama-cpp';
 
   dependencies = [
     diskcache
@@ -127,18 +127,36 @@ buildPythonPackage rec {
     "test_real_llama"
   ];
 
-  pythonImportsCheck = [ "llama_cpp" ];
+  pythonImportsCheck = [
+    "llama_cpp"
+    "llama_cpp._ggml"
+    "llama_cpp.llama_cpp"
+    "llama_cpp.mtmd_cpp"
+  ];
 
   passthru = {
     updateScript = gitUpdater {
       rev-prefix = "v";
       allowedVersions = "^[.0-9]+$";
     };
-    tests = lib.optionalAttrs stdenvTarget.hostPlatform.isLinux {
-      withCuda = llama-cpp-python.override {
+    tests = {
+      withLlama = llama-cpp-python.override {
+        inherit llama-cpp;
+      };
+      withVulkan = llama-cpp-python.override {
+        llama-cpp = llama-cpp-vulkan;
+      };
+    }
+    // (lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      withVendoredLlamaCuda = llama-cpp-python.override {
         cudaSupport = true;
       };
-    };
+      withCuda = llama-cpp-python.override {
+        llama-cpp = llama-cpp'.override {
+          cudaSupport = true;
+        };
+      };
+    });
   };
 
   meta = {
