From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.sglang-kernel: init at 0.4.3
Date: Mon, 02 Nov 2026 02:35:50 +0000
Message-ID: <582056.patch.3b904451eba1@nixpkgs.nixlore.dev>
In-Reply-To: <582056@nixpkgs.nixlore.dev>
References: <582056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582056/commits/3b904451eba14cede528e8c8fe63edec14ff0a31
X-GitHub-Login: kaashmonee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e59c7c717b23458e576d2b0b22b7281565263fe7)
---
 .../python-modules/sglang-kernel/default.nix  | 133 ++++++++++++++++++
 .../sglang-kernel/mscclpp-nlohmann_json.patch |  13 ++
 .../sglang-kernel/no-repo-fmt.patch           |  18 +++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 166 insertions(+)
 create mode 100644 pkgs/development/python-modules/sglang-kernel/default.nix
 create mode 100644 pkgs/development/python-modules/sglang-kernel/mscclpp-nlohmann_json.patch
 create mode 100644 pkgs/development/python-modules/sglang-kernel/no-repo-fmt.patch

diff --git a/pkgs/development/python-modules/sglang-kernel/default.nix b/pkgs/development/python-modules/sglang-kernel/default.nix
new file mode 100644
index 000000000000..81adf2ebb46e
--- /dev/null
+++ b/pkgs/development/python-modules/sglang-kernel/default.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  applyPatches,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+
+  cmake,
+  cudaPackages,
+  nlohmann_json,
+  numactl,
+  scikit-build-core,
+  torch,
+}:
+let
+  cutlass = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutlass";
+    rev = "57e3cfb47a2d9e0d46eb6335c3dc411498efa198";
+    hash = "sha256-9CrPhjVNnexyw92Iov9Ky9TMfV770w8RkiUPDLjUm3s=";
+  };
+  triton = fetchFromGitHub {
+    owner = "triton-lang";
+    repo = "triton";
+    tag = "v3.6.0";
+    hash = "sha256-JFSpQn+WsNnh7CAPlcpOcUp0nyKXNbJEANdXqmkt4Tc=";
+  };
+  flashinfer = fetchFromGitHub {
+    owner = "flashinfer-ai";
+    repo = "flashinfer";
+    rev = "bc29697ba20b7e6bdb728ded98f04788e16ee021";
+    hash = "sha256-3C9ykrXvAnbHu0DeUkK9kOXatNRKLhhZukxPbilPNw8=";
+  };
+  flash-attn = fetchFromGitHub {
+    owner = "sgl-project";
+    repo = "sgl-flash-attn";
+    rev = "bcf72ccc6816b36a5fae2c5a3c027604629785e0";
+    hash = "sha256-aiXmM/PD7MP9o+iskwFmQ+10CqEybuUDDcmFfQ0M2mU=";
+  };
+  mscclpp = applyPatches {
+    src = fetchFromGitHub {
+      owner = "microsoft";
+      repo = "mscclpp";
+      rev = "51eca89d20f0cfb3764ccd764338d7b22cd486a6";
+      hash = "sha256-k0C4W5EV5GMbF/rNebHyRar9y7JqCBZgL8ocNkwE6/E=";
+    };
+    patches = [
+      ./mscclpp-nlohmann_json.patch
+    ];
+  };
+  flashmla = fetchFromGitHub {
+    owner = "sgl-project";
+    repo = "FlashMLA";
+    rev = "abb54777d4e08c8054c238f59889b52d4e9f0896";
+    # cutlass/util/command_line.h
+    fetchSubmodules = true;
+    hash = "sha256-EQ7Wtb15IKU9Ay8FLOs6IAfM8zbnngJB4CJts8MQGQ0=";
+  };
+in
+buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
+  pname = "sglang-kernel";
+  version = "0.4.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sgl-project";
+    repo = "sglang";
+    # https://github.com/sgl-project/whl/releases/tag/v0.4.3
+    rev = "156d1af23a4fa80809ab423bc1042d732ef6f95f";
+    hash = "sha256-uE6R8kKdVBucqPULiD3jiZjQU2MptzE+1bV3VJtxgdI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/sgl-kernel";
+
+  patches = [
+    # version number
+    (fetchpatch2 {
+      url = "https://github.com/sgl-project/sglang/commit/0753182b50f041be7f8c6e7f5c01ff79e655ecfb.patch?full_index=1";
+      stripLen = 1;
+      hash = "sha256-n1iMMLvSLuwcFA7wnZ9ZN3vVnCfD2V3kDl/IkkPMiUk=";
+    })
+
+    ./no-repo-fmt.patch
+  ];
+
+  nativeBuildInputs = [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvrtc
+    cudaPackages.libcublas # cublas_v2.h
+    cudaPackages.libcurand # curand.h
+    cudaPackages.libcusolver # cusolver_common.h
+    cudaPackages.libcusparse # cusparse.h
+    nlohmann_json
+    numactl
+    torch
+  ];
+
+  build-system = [
+    cmake
+    scikit-build-core
+  ];
+
+  dontUseCmakeConfigure = true;
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (lib.cmakeFeature "CUDA_VERSION" cudaPackages.cudaMajorMinorVersion)
+
+    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-CUTLASS" "${cutlass}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-TRITON" "${triton}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-FLASHINFER" "${flashinfer}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-FLASH-ATTENTION" "${flash-attn}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-MSCCLPP" "${mscclpp}")
+    (lib.cmakeBool "MSCCLPP_BUILD_PYTHON_BINDINGS" false)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_REPO-FLASHMLA" "${flashmla}")
+  ];
+
+  # cannot find -lcuda: No such file or directory
+  env.NIX_LDFLAGS = "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs";
+
+  meta = {
+    description = "Kernel Library for SGLang";
+    homepage = "https://github.com/sgl-project/sglang/tree/main/sgl-kernel";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/development/python-modules/sglang-kernel/mscclpp-nlohmann_json.patch b/pkgs/development/python-modules/sglang-kernel/mscclpp-nlohmann_json.patch
new file mode 100644
index 000000000000..cf3ac3687a6e
--- /dev/null
+++ b/pkgs/development/python-modules/sglang-kernel/mscclpp-nlohmann_json.patch
@@ -0,0 +1,13 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -104,8 +104,8 @@
+ find_package(Threads REQUIRED)
+ 
+ include(FetchContent)
+-FetchContent_Declare(json URL https://github.com/nlohmann/json/releases/download/v3.11.3/json.tar.xz)
+-FetchContent_MakeAvailable(json)
++FetchContent_Declare(nlohmann_json URL https://github.com/nlohmann/json/releases/download/v3.11.3/json.tar.xz)
++FetchContent_MakeAvailable(nlohmann_json)
+ 
+ add_library(mscclpp_obj OBJECT)
+ target_include_directories(mscclpp_obj
diff --git a/pkgs/development/python-modules/sglang-kernel/no-repo-fmt.patch b/pkgs/development/python-modules/sglang-kernel/no-repo-fmt.patch
new file mode 100644
index 000000000000..b78f88186ac4
--- /dev/null
+++ b/pkgs/development/python-modules/sglang-kernel/no-repo-fmt.patch
@@ -0,0 +1,18 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -52,15 +52,6 @@
+ )
+ FetchContent_Populate(repo-cutlass)
+ 
+-# fmt
+-FetchContent_Declare(
+-    repo-fmt
+-    GIT_REPOSITORY https://github.com/fmtlib/fmt
+-    GIT_TAG        553ec11ec06fbe0beebfbb45f9dc3c9eabd83d28
+-    GIT_SHALLOW    OFF
+-)
+-FetchContent_Populate(repo-fmt)
+-
+ # Triton kernel
+ FetchContent_Declare(
+     repo-triton
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58a092e9fc6d..608d51abc67d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19122,6 +19122,8 @@ self: super: with self; {
 
   sgl-deep-gemm = callPackage ../development/python-modules/sgl-deep-gemm { };
 
+  sglang-kernel = callPackage ../development/python-modules/sglang-kernel { };
+
   sgmllib3k = callPackage ../development/python-modules/sgmllib3k { };
 
   sgp4 = callPackage ../development/python-modules/sgp4 { };
