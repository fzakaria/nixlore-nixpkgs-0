From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.torch: 2.13.0 -> 2.14.1
Date: Thu, 03 Sep 2026 13:08:07 +0000
Message-ID: <559522.patch.5d86cbd7c277@nixpkgs.nixlore.dev>
In-Reply-To: <559522@nixpkgs.nixlore.dev>
References: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522/commits/5d86cbd7c277723072a9847320869b09dbdcea00
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/pytorch/compare/v2.13.0...v2.14.1

Changelogs:
- https://github.com/pytorch/pytorch/releases/tag/v2.14.0
- https://github.com/pytorch/pytorch/releases/tag/v2.14.1
---
 .../python-modules/torch/source/default.nix   | 166 ++++++++-------
 .../python-modules/torch/source/src.nix       | 199 ++++--------------
 2 files changed, 123 insertions(+), 242 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index a7bca6b0b8d4..bfa46e21f05e 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -43,7 +43,7 @@
   numpy,
   packaging,
   pyyaml,
-  requests,
+  scikit-build-core,
   six,
 
   # nativeBuildInputs
@@ -292,7 +292,7 @@ in
 buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "torch";
   # Don't forget to update torch-bin to the same version.
-  version = "2.13.0";
+  version = "2.14.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -347,77 +347,81 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     ./no-bundle-aotriton.patch
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=77.0.0,<82" "setuptools"
-  ''
-  # Provide path to openssl binary for inductor code cache hash
-  # InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
-  + ''
-    substituteInPlace torch/_inductor/codecache.py \
-      --replace-fail '"openssl"' '"${lib.getExe openssl}"'
-  ''
-  + ''
-    substituteInPlace cmake/public/cuda.cmake \
-      --replace-fail \
-        'message(FATAL_ERROR "Found two conflicting CUDA' \
-        'message(WARNING "Found two conflicting CUDA' \
-      --replace-warn \
-        "set(CUDAToolkit_ROOT" \
-        "# Upstream: set(CUDAToolkit_ROOT"
-    substituteInPlace third_party/gloo/cmake/Cuda.cmake \
-      --replace-warn "find_package(CUDAToolkit 7.0" "find_package(CUDAToolkit"
-  ''
-  # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
-  + ''
-    sed -i -e "/from __future__ import/d" **.py
-    substituteInPlace third_party/NNPACK/CMakeLists.txt \
-      --replace-fail "PYTHONPATH=" 'PYTHONPATH=$ENV{PYTHONPATH}:'
-  ''
-  # flag from cmakeFlags doesn't work, not clear why
-  # setting it at the top of NNPACK's own CMakeLists does
-  + ''
-    sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
-  ''
-  # Ensure that torch profiler unwind uses addr2line from nix
-  + ''
-    substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
-      --replace-fail 'addr2line_binary_ = "addr2line"' 'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
-  ''
-  # Ensures torch compile can find and use compilers from nix.
-  + ''
-    substituteInPlace torch/_inductor/config.py \
-      --replace-fail '"clang++" if sys.platform == "darwin" else "g++"' \
-      '"${lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++"}"'
-  ''
-  # Doesn't pick up the environment variable?
-  + lib.optionalString rocmSupport ''
-    substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
-      --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
-    patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
-  ''
-  # When possible, composable kernel as dependency, rather than built-in third-party
-  + lib.optionalString (rocmSupport && !vendorComposableKernel) ''
-    substituteInPlace aten/src/ATen/CMakeLists.txt \
-      --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" "" \
-      --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" ""
-  ''
-  # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
-  # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
-  # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
-  # until https://github.com/pytorch/pytorch/issues/76082 is addressed
-  + lib.optionalString cudaSupport ''
-    rm cmake/Modules/FindCUDAToolkit.cmake
-  ''
-  # Otherwise, torch compile will fail at runtime if openmp is not available
-  #   torch._inductor.exc.InductorError: CppCompileError: C++ compile error
-  #   fatal error: 'omp.h' file not found
-  + lib.optionalString stdenv.cc.isClang ''
-    substituteInPlace torch/csrc/inductor/cpp_prefix.h \
-      --replace-fail \
-        "#include <omp.h>" \
-        '#include "${lib.getInclude llvmPackages.openmp}/include/omp.h"'
-  '';
+  postPatch =
+    # Provide path to openssl binary for inductor code cache hash
+    # InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
+    ''
+      substituteInPlace torch/_inductor/codecache.py \
+        --replace-fail '"openssl"' '"${lib.getExe openssl}"'
+    ''
+    + ''
+      substituteInPlace cmake/public/cuda.cmake \
+        --replace-fail \
+          'message(FATAL_ERROR "Found two conflicting CUDA' \
+          'message(WARNING "Found two conflicting CUDA' \
+        --replace-warn \
+          "set(CUDAToolkit_ROOT" \
+          "# Upstream: set(CUDAToolkit_ROOT"
+      substituteInPlace third_party/gloo/cmake/Cuda.cmake \
+        --replace-warn "find_package(CUDAToolkit 7.0" "find_package(CUDAToolkit"
+    ''
+    # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
+    + ''
+      sed -i -e "/from __future__ import/d" **.py
+      substituteInPlace third_party/NNPACK/CMakeLists.txt \
+        --replace-fail "PYTHONPATH=" 'PYTHONPATH=$ENV{PYTHONPATH}:'
+    ''
+    # flag from cmakeFlags doesn't work, not clear why
+    # setting it at the top of NNPACK's own CMakeLists does
+    + ''
+      sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
+    ''
+    # ATenConfig.cmake would otherwise point to the (temporary) scikit-build-core install prefix
+    + ''
+      substituteInPlace aten/src/ATen/CMakeLists.txt \
+        --replace-fail \
+          'set(ATEN_INCLUDE_DIR "''${CMAKE_INSTALL_PREFIX}/''${AT_INSTALL_INCLUDE_DIR}")' \
+          'set(ATEN_INCLUDE_DIR "${placeholder "dev"}/include")'
+    ''
+    # Ensure that torch profiler unwind uses addr2line from nix
+    + ''
+      substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
+        --replace-fail 'addr2line_binary_ = "addr2line"' 'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
+    ''
+    # Ensures torch compile can find and use compilers from nix.
+    + ''
+      substituteInPlace torch/_inductor/config.py \
+        --replace-fail '"clang++" if sys.platform == "darwin" else "g++"' \
+        '"${lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++"}"'
+    ''
+    # Doesn't pick up the environment variable?
+    + lib.optionalString rocmSupport ''
+      substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
+        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
+      patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
+    ''
+    # When possible, composable kernel as dependency, rather than built-in third-party
+    + lib.optionalString (rocmSupport && !vendorComposableKernel) ''
+      substituteInPlace aten/src/ATen/CMakeLists.txt \
+        --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" "" \
+        --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" ""
+    ''
+    # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
+    # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
+    # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
+    # until https://github.com/pytorch/pytorch/issues/76082 is addressed
+    + lib.optionalString cudaSupport ''
+      rm cmake/Modules/FindCUDAToolkit.cmake
+    ''
+    # Otherwise, torch compile will fail at runtime if openmp is not available
+    #   torch._inductor.exc.InductorError: CppCompileError: C++ compile error
+    #   fatal error: 'omp.h' file not found
+    + lib.optionalString stdenv.cc.isClang ''
+      substituteInPlace torch/csrc/inductor/cpp_prefix.h \
+        --replace-fail \
+          "#include <omp.h>" \
+          '#include "${lib.getInclude llvmPackages.openmp}/include/omp.h"'
+    '';
 
   # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
   # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
@@ -455,7 +459,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     BUILD_TEST = setBool false;
 
     # ninja hook doesn't automatically turn on ninja
-    # because pytorch setup.py is responsible for this
+    # because scikit-build-core is responsible for this
     CMAKE_GENERATOR = "Ninja";
 
     # Unlike MKL, oneDNN (née MKLDNN) is FOSS, so we enable support for
@@ -498,6 +502,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
     PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
+
     # disable warnings as errors as they break the build on every compiler
     # bump, among other things.
     # Also of interest: pytorch ignores CXXFLAGS uses CFLAGS for both C and C++:
@@ -534,6 +539,11 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "PYTHON_SIX_SOURCE_DIR" "${six.src}")
     # (lib.cmakeBool "CMAKE_FIND_DEBUG_MODE" true)
+
+    # The vendored fmt (>= 12) enables C++20 module scanning with clang, but the unwrapped
+    # clang-scan-deps cannot find libc++ headers on darwin. torch only uses fmt-header-only.
+    (lib.cmakeBool "FMT_MODULE" false)
+    (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
   ]
   ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "CUDAToolkit_VERSION" cudaPackages.cudaMajorMinorVersion)
@@ -544,8 +554,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   preBuild = ''
     export MAX_JOBS=$NIX_BUILD_CORES
-    ${python.pythonOnBuildForHost.interpreter} setup.py build --cmake-only
-    ${cmake}/bin/cmake build
   '';
 
   preFixup = ''
@@ -569,8 +577,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     numpy
     packaging
     pyyaml
-    requests
-    setuptools
+    scikit-build-core
     six
     typing-extensions
   ];
@@ -733,9 +740,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   + lib.optionalString rocmSupport ''
     substituteInPlace $dev/share/cmake/Tensorpipe/TensorpipeTargets-release.cmake \
       --replace-fail "\''${_IMPORT_PREFIX}/lib64" "$lib/lib"
-
-    substituteInPlace $dev/share/cmake/ATen/ATenConfig.cmake \
-      --replace-fail "/build/${finalAttrs.src.name}/torch/include" "$dev/include"
   '';
 
   postFixup = ''
diff --git a/pkgs/development/python-modules/torch/source/src.nix b/pkgs/development/python-modules/torch/source/src.nix
index 0d060071ab3b..30ff2563abb4 100644
--- a/pkgs/development/python-modules/torch/source/src.nix
+++ b/pkgs/development/python-modules/torch/source/src.nix
@@ -4,19 +4,19 @@
   fetchFromGitHub,
   runCommand,
 }:
-assert version == "2.13.0";
+assert version == "2.14.1";
 rec {
   src_aiter = fetchFromGitHub {
     owner = "ROCm";
     repo = "aiter";
-    rev = "9a469a608b2c10b7157df573a38d31e5bf4038b4";
-    hash = "sha256-kaX3uAkgE99puYu+ODdKjvsN+LLl1Jt95vtd5Xh0Mg8=";
+    rev = "971d98b8ed4003639486134a435df7e2ef9c0475";
+    hash = "sha256-NlztOGwk2YfZvnu23PkYJ/DuaAZrvpq5yBelobPHyGY=";
   };
   src_aiter_flash-attention = fetchFromGitHub {
     owner = "ROCm";
     repo = "aiter";
-    rev = "b4b75165fbd2456dfd0f074c5b2ef91bc87d97e5";
-    hash = "sha256-Q3nTakD9XbeHe5myYUrv51Iwh6Ifg46hKfn0CK9izhc=";
+    rev = "9bab8388c35936814a659b4ebd245c491e1b940a";
+    hash = "sha256-Nt82KUco/7LvS0YywTsmhMR2TE1O/ATH1PNwMmE7sCE=";
   };
   src_asmjit = fetchFromGitHub {
     owner = "asmjit";
@@ -36,12 +36,6 @@ rec {
     rev = "5b7683f49e1e9223cf9927b24f6fd3d6bd82e3f8";
     hash = "sha256-iFRgjLkftuszAqBnmS9GXU8BwYnabmwMAQyw19sfjb4=";
   };
-  src_civetweb = fetchFromGitHub {
-    owner = "civetweb";
-    repo = "civetweb";
-    rev = "d7ba35bbb649209c66e582d5a0244ba988a15159";
-    hash = "sha256-eXb5f2jhtfxDORG+JniSy17kzB7A4vM0UnUQAfKTquU=";
-  };
   src_clang-cindex-python3 = fetchFromGitHub {
     owner = "wjakob";
     repo = "clang-cindex-python3";
@@ -51,20 +45,14 @@ rec {
   src_composable_kernel = fetchFromGitHub {
     owner = "ROCm";
     repo = "composable_kernel";
-    rev = "f1746955fdaf80a3414de814bf32437686dac347";
-    hash = "sha256-B/xNuBPUdjL1b+0IzRnaSXT2FKUo5cYwYcKqfKqJ8Eg=";
+    rev = "5a74dec07a894484b9489d0c0e00cd3b52652d18";
+    hash = "sha256-FxJwzbZRzxRLftNXrsCKP8qodBfkuQ+pAEd5sY6i21M=";
   };
   src_composable_kernel_aiter = fetchFromGitHub {
     owner = "ROCm";
     repo = "composable_kernel";
-    rev = "fcc9372c009c8e0a23fece77b582da83b04a654f";
-    hash = "sha256-Xwj48Ftwqlea5ZIP7q7cRh2U2tlHTd1cdW4TYf5J0Dg=";
-  };
-  src_composable_kernel_aiter_flash-attention = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "composable_kernel";
-    rev = "eb033ef2089e00f821930c04ef7c589da073f1c8";
-    hash = "sha256-43he+hJYdu++a8zIg2A4eycMeU/KyzoiWFxeti96eEA=";
+    rev = "af7118e342580ecd3f71edce7b1d0ba465012ecf";
+    hash = "sha256-AIHeRdJeOWctHwqmiOGHQC3NA7Rj7EUH/ykWnt7vhkM=";
   };
   src_composable_kernel_fbgemm_MSLK = fetchFromGitHub {
     owner = "ROCm";
@@ -75,20 +63,14 @@ rec {
   src_composable_kernel_flash-attention = fetchFromGitHub {
     owner = "ROCm";
     repo = "composable_kernel";
-    rev = "791afc64655301487cac6e5361c677a0a4b82059";
-    hash = "sha256-at/UrMSQP+6f9AeTmw2/UmBbNog8OQNQFZvbGkmGAtQ=";
+    rev = "c56c6750d0fc54ed771d532cc92c316423449614";
+    hash = "sha256-MIhOwoTeIWGiWvHROWY4W9vqbvmHkSlaRlw3/aXtkm0=";
   };
   src_cpp-httplib = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
-    rev = "811dd0b6f2382f50f801f3cfdb5ba349d08bb575";
-    hash = "sha256-+tJPA2yUT4irfEBRv2LHxc70xYY6+gWJWtSRtMGF3sw=";
-  };
-  src_cpr = fetchFromGitHub {
-    owner = "libcpr";
-    repo = "cpr";
-    rev = "871ed52d350214a034f6ef8a3b8f51c5ce1bd400";
-    hash = "sha256-TxoDCIa7pS+nfI8hNiGIRQKpYNrKSd1yCXPfVXPcRW8=";
+    rev = "62d899feac3cf9215a55f2b43da250fdd98d2156";
+    hash = "sha256-4Y3BSo4LvCBwO6tsCYUlmFt/HrieS1p1MViN0Ac+Isk=";
   };
   src_cpuinfo = fetchFromGitHub {
     owner = "pytorch";
@@ -105,14 +87,14 @@ rec {
   src_cudnn-frontend = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
-    rev = "c4a97621eca52fa0c3a1862a411a16be580b25c6";
-    hash = "sha256-I6el8e6Jo1l/S5eqxWiH2KksNxw4hJ+av5qj/yqJjI8=";
+    rev = "35fd7b0d0e1d4952b904c79341c5e84e3af0a328";
+    hash = "sha256-p2mJfcnnQzG7DZvo9NxpYQfI98IMSPF853P4AiwskNU=";
   };
   src_cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
-    rev = "da5e086dab31d63815acafdac9a9c5893b1c69e2";
-    hash = "sha256-0q9Ad0Z6E/rO2PdM4uQc8H0E0qs9uKc3reHepiHhjEc=";
+    rev = "e05f953a5b3d38adc240df2ff928e0421c2abba3";
+    hash = "sha256-Eru8FdTUwuc4xXD9Pu8r0nRP9eK2MTIHHs9eNEiKQ0g=";
   };
   src_cutlass_fbgemm_MSLK = fetchFromGitHub {
     owner = "jwfromm";
@@ -126,23 +108,11 @@ rec {
     rev = "7127592069c2fe01b041e174ba4345ef9b279671";
     hash = "sha256-/fEfuriQbrjjLP+yRjeo88SgW3IurdlU+6rR9+w5woQ=";
   };
-  src_DCGM = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "DCGM";
-    rev = "ffde4e54bc7249a6039a5e6b45b395141e1217f9";
-    hash = "sha256-jlnq25byEep7wRF3luOIGaiaYjqSVaTBx02N6gE/ox8=";
-  };
-  src_dynolog = fetchFromGitHub {
-    owner = "facebookincubator";
-    repo = "dynolog";
-    rev = "d2ffe0a4e3acace628db49974246b66fc3e85fb1";
-    hash = "sha256-AebAZeDE9mXvg1XsgDm/4DIAMDIkbd+HGgcTmxV+HX0=";
-  };
   src_fbgemm = fetchFromGitHub {
     owner = "pytorch";
     repo = "fbgemm";
-    rev = "d08742c6602efedc6a3c9fca124b96ad555316e4";
-    hash = "sha256-lPZFwSjr1yd3lXhyYA6UrYr+kVHo0IA5QJvQpPtNiU8=";
+    rev = "bf6dce360a4fe133bc779e2fd036277678509f95";
+    hash = "sha256-LYSuJxw13ks2T4eEp0Z9vBqxiaMBSEro2WL84iEEdzc=";
   };
   src_fbjni = fetchFromGitHub {
     owner = "facebookincubator";
@@ -153,8 +123,8 @@ rec {
   src_flash-attention = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
-    rev = "6c4f74fb338e0c3cdb07ac6f5eab5f54fc367c15";
-    hash = "sha256-k6158mEJocKIRS4MQIM+Ih4VMHnXCKJGcykZFi91J2w=";
+    rev = "14c377950125c70b7a9dabf9c561fca53715ac7d";
+    hash = "sha256-rh3F0DyVNCJhOoYejRZ/i1wwGZRqr7xsxQpqUpJFYGM=";
   };
   src_flatbuffers = fetchFromGitHub {
     owner = "google";
@@ -165,14 +135,8 @@ rec {
   src_fmt = fetchFromGitHub {
     owner = "fmtlib";
     repo = "fmt";
-    rev = "407c905e45ad75fc29bf0f9bb7c5c2fd3475976f";
-    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
-  };
-  src_fmt_dynolog = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    rev = "cd4af11efc9c622896a3e4cb599fa28668ca3d05";
-    hash = "sha256-Ks3UG3V0Pz6qkKYFhy71ZYlZ9CPijO6GBrfMqX5zAp8=";
+    rev = "c0330b746600bfd91dbacb88837da5a16f947ba5";
+    hash = "sha256-JLaVWsY7APKCVMTErKrVQmAVrlkUZF6eAbrYh6ESgYM=";
   };
   src_fmt_kineto = fetchFromGitHub {
     owner = "fmtlib";
@@ -198,29 +162,11 @@ rec {
     rev = "3fb5c176c17c765a3492cd2f0321b0dab712f350";
     hash = "sha256-G3PAf9j7Tb4dUoaV9Tmxkkfu3v+w0uFbZ+MWS68tlRw=";
   };
-  src_gflags = fetchFromGitHub {
-    owner = "gflags";
-    repo = "gflags";
-    rev = "e171aa2d15ed9eb17054558e0b3a6a413bb01067";
-    hash = "sha256-4NLd/p72H7ZiFCCVjTfM/rDvZ8CVPMxYpnJ2O1od8ZA=";
-  };
-  src_gflags_gflags = fetchFromGitHub {
-    owner = "gflags";
-    repo = "gflags";
-    rev = "8411df715cf522606e3b1aca386ddfc0b63d34b4";
-    hash = "sha256-Bb4g64u5a0QRWwDl1ryNXmht6NKFWPW9bAF07yYRJ6I=";
-  };
-  src_glog = fetchFromGitHub {
-    owner = "google";
-    repo = "glog";
-    rev = "b33e3bad4c46c8a6345525fd822af355e5ef9446";
-    hash = "sha256-xqRp9vaauBkKz2CXbh/Z4TWqhaUtqfbsSlbYZR/kW9s=";
-  };
   src_gloo = fetchFromGitHub {
     owner = "pytorch";
     repo = "gloo";
-    rev = "bcd1672ee07538123ea8f4fac76832efc58fb8ef";
-    hash = "sha256-taZFCV6+4hXL63P+coJHEuOuyoGfDEr2BrSGOMdFprk=";
+    rev = "74cc005ae13f69c11d8a41e50b42025b6730e796";
+    hash = "sha256-iznrjPgp/0Qu5Lvx+l7G7aL9q01nAValoCp6fkAl6cM=";
   };
   src_googletest = fetchFromGitHub {
     owner = "google";
@@ -228,12 +174,6 @@ rec {
     rev = "52eb8108c5bdec04579160ae17225d66034bd723";
     hash = "sha256-HIHMxAUR4bjmFLoltJeIAVSulVQ6kVuIT2Ku+lwAx/4=";
   };
-  src_googletest_prometheus-cpp = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "e2239ee6043f73722e7aa812a459f54a28552929";
-    hash = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
-  };
   src_googletest_protobuf = fetchFromGitHub {
     owner = "google";
     repo = "googletest";
@@ -270,17 +210,11 @@ rec {
     rev = "55f93686c01528224f448c19128836e7df245f72";
     hash = "sha256-cECvDOLxgX7Q9R3IE86Hj9JJUxraDQvhoyPDF03B2CY=";
   };
-  src_json_dynolog = fetchFromGitHub {
-    owner = "nlohmann";
-    repo = "json";
-    rev = "4f8fba14066156b73f1189a2b8bd568bde5284c5";
-    hash = "sha256-DTsZrdB9GcaNkx7ZKxcgCA3A9ShM5icSF0xyGguJNbk=";
-  };
   src_kineto = fetchFromGitHub {
     owner = "pytorch";
     repo = "kineto";
-    rev = "094d3c1d072362d0a919a77299459eee94f97931";
-    hash = "sha256-KFP2wrFj3Tgv1U5b4YJr2mWq+xo1mZzVUejFxGhv9z4=";
+    rev = "15f4784a3471d4db8b31720d528f2f57cd2b1f40";
+    hash = "sha256-N9iSLrz+u0trNEQYGuzKZVUK7YUHww7onS0hvw1nhYk=";
   };
   src_kleidiai = fetchFromGitHub {
     owner = "ARM-software";
@@ -303,8 +237,8 @@ rec {
   src_mimalloc = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
-    rev = "02a2f5df9d7d46d30263b83832eebeeab62dc5fe";
-    hash = "sha256-7wJ6IE6WXuIFmuuM1W5TawC4LYjhc18aYlaujnOXyx4=";
+    rev = "30ac9d56b8b9ea57ae84bc8ef17ef39000da08fe";
+    hash = "sha256-4YDw1YB17Psc6tRhNXV15DdPWjfBUX+D1Qc+6uAQQTg=";
   };
   src_mkl-dnn = fetchFromGitHub {
     owner = "intel";
@@ -327,8 +261,8 @@ rec {
   src_NVTX = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "NVTX";
-    rev = "3ebbc93ded7285963bff932c678fa367eb393ba6";
-    hash = "sha256-F1TD1lK0sE6UWMhelF1q147T5Jk3xFUHwsmKoE+WnXY=";
+    rev = "7d113f290f89eeeae9c957011c497101f3948d9e";
+    hash = "sha256-hXcH/Iosm0YRPFEaLPnZaJCsXE57gh7Obz0zmyWzeXY=";
   };
   src_onnx = fetchFromGitHub {
     owner = "onnx";
@@ -342,29 +276,17 @@ rec {
     rev = "f45429b087dd7d5bc78bb40dc7cf06425c252d67";
     hash = "sha256-eyhfnOOZPtsJwjkF6ybv3F77fyjaV6wzgu+LxadZVw0=";
   };
-  src_pfs = fetchFromGitHub {
-    owner = "dtrugman";
-    repo = "pfs";
-    rev = "f68a2fa8ea36c783bdd760371411fcb495aa3150";
-    hash = "sha256-VB7/7hi4vZKgpjpgir+CyWIMwoNLHGRIXPJvVOn8Pq4=";
-  };
   src_pocketfft = fetchFromGitHub {
     owner = "mreineck";
     repo = "pocketfft";
     rev = "0fa0ef591e38c2758e3184c6c23e497b9f732ffa";
     hash = "sha256-Fu786IHiU6Bl66gZ/UJmqOROjlya3viLyzOxwdZVi9c=";
   };
-  src_prometheus-cpp = fetchFromGitHub {
-    owner = "jupp0r";
-    repo = "prometheus-cpp";
-    rev = "b1234816facfdda29845c46696a02998a4af115a";
-    hash = "sha256-Dj+adszXnWHOcZJ/QTOX214N86pjy71tLuPU6bHcMPg=";
-  };
   src_protobuf = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf";
-    rev = "d1eca4e4b421cd2997495c4b4e65cea6be4e9b8a";
-    hash = "sha256-InCW/Sb4E7dQeg3VHgpCtm91qqfh0Qpmu4ZzKffacOQ=";
+    rev = "f0dc78d7e6e331b8c6bb2d5283e06aa26883ca7c";
+    hash = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
   };
   src_psimd = fetchFromGitHub {
     owner = "Maratyszcza";
@@ -381,8 +303,8 @@ rec {
   src_pybind11 = fetchFromGitHub {
     owner = "pybind";
     repo = "pybind11";
-    rev = "d03662f0984f652b60e7ddce53d3868002275197";
-    hash = "sha256-QZKnIOopEDsiRFkc1qQ+DaDHoTNuEEgQVeiAL0sQqak=";
+    rev = "97bf890db679505a14dfe547a5e77bb2bd05dc90";
+    hash = "sha256-rzpe7CrgIa5Df2OrB/9mxIJd3X5DA7FX0C+w7TcmAoQ=";
   };
   src_pybind11_onnx = fetchFromGitHub {
     owner = "pybind";
@@ -399,8 +321,8 @@ rec {
   src_pytorch = fetchFromGitHub {
     owner = "pytorch";
     repo = "pytorch";
-    rev = "v2.13.0";
-    hash = "sha256-ho3L7gDflBkJ+i47rpTc7/AaHWgXe1U00wFaRLLH8W8=";
+    rev = "v2.14.1";
+    hash = "sha256-L2ymNrYzddaj3/VteuABtqfs27fJi+a/uSecj7PHDSg=";
   };
   src_sleef = fetchFromGitHub {
     owner = "shibatch";
@@ -434,48 +356,23 @@ rec {
   src_aiter_flash-attention_recursive = runCommand "aiter_flash-attention" { } ''
     cp -r ${src_aiter_flash-attention} $out
     chmod u+w $out/3rdparty/composable_kernel
-    cp -r ${src_composable_kernel_aiter_flash-attention_recursive}/* $out/3rdparty/composable_kernel
+    cp -r ${src_composable_kernel_aiter_recursive}/* $out/3rdparty/composable_kernel
   '';
   src_asmjit_recursive = src_asmjit;
   src_benchmark_recursive = src_benchmark;
   src_benchmark_protobuf_recursive = src_benchmark_protobuf;
-  src_civetweb_recursive = src_civetweb;
   src_clang-cindex-python3_recursive = src_clang-cindex-python3;
   src_composable_kernel_recursive = src_composable_kernel;
   src_composable_kernel_aiter_recursive = src_composable_kernel_aiter;
-  src_composable_kernel_aiter_flash-attention_recursive = src_composable_kernel_aiter_flash-attention;
   src_composable_kernel_fbgemm_MSLK_recursive = src_composable_kernel_fbgemm_MSLK;
   src_composable_kernel_flash-attention_recursive = src_composable_kernel_flash-attention;
   src_cpp-httplib_recursive = src_cpp-httplib;
-  src_cpr_recursive = src_cpr;
   src_cpuinfo_recursive = src_cpuinfo;
   src_cpuinfo_fbgemm_recursive = src_cpuinfo_fbgemm;
   src_cudnn-frontend_recursive = src_cudnn-frontend;
   src_cutlass_recursive = src_cutlass;
   src_cutlass_fbgemm_MSLK_recursive = src_cutlass_fbgemm_MSLK;
   src_cutlass_flash-attention_recursive = src_cutlass_flash-attention;
-  src_DCGM_recursive = src_DCGM;
-  src_dynolog_recursive = runCommand "dynolog" { } ''
-    cp -r ${src_dynolog} $out
-    chmod u+w $out/third_party/cpr
-    cp -r ${src_cpr_recursive}/* $out/third_party/cpr
-    chmod u+w $out/third_party/DCGM
-    cp -r ${src_DCGM_recursive}/* $out/third_party/DCGM
-    chmod u+w $out/third_party/fmt
-    cp -r ${src_fmt_dynolog_recursive}/* $out/third_party/fmt
-    chmod u+w $out/third_party/gflags
-    cp -r ${src_gflags_recursive}/* $out/third_party/gflags
-    chmod u+w $out/third_party/glog
-    cp -r ${src_glog_recursive}/* $out/third_party/glog
-    chmod u+w $out/third_party/googletest
-    cp -r ${src_googletest_recursive}/* $out/third_party/googletest
-    chmod u+w $out/third_party/json
-    cp -r ${src_json_dynolog_recursive}/* $out/third_party/json
-    chmod u+w $out/third_party/pfs
-    cp -r ${src_pfs_recursive}/* $out/third_party/pfs
-    chmod u+w $out/third_party/prometheus-cpp
-    cp -r ${src_prometheus-cpp_recursive}/* $out/third_party/prometheus-cpp
-  '';
   src_fbgemm_recursive = runCommand "fbgemm" { } ''
     cp -r ${src_fbgemm} $out
     chmod u+w $out/external/asmjit
@@ -505,21 +402,12 @@ rec {
   '';
   src_flatbuffers_recursive = src_flatbuffers;
   src_fmt_recursive = src_fmt;
-  src_fmt_dynolog_recursive = src_fmt_dynolog;
   src_fmt_kineto_recursive = src_fmt_kineto;
   src_FP16_recursive = src_FP16;
   src_FXdiv_recursive = src_FXdiv;
   src_gemmlowp_recursive = src_gemmlowp;
-  src_gflags_recursive = runCommand "gflags" { } ''
-    cp -r ${src_gflags} $out
-    chmod u+w $out/doc
-    cp -r ${src_gflags_gflags_recursive}/* $out/doc
-  '';
-  src_gflags_gflags_recursive = src_gflags_gflags;
-  src_glog_recursive = src_glog;
   src_gloo_recursive = src_gloo;
   src_googletest_recursive = src_googletest;
-  src_googletest_prometheus-cpp_recursive = src_googletest_prometheus-cpp;
   src_googletest_protobuf_recursive = src_googletest_protobuf;
   src_googletest_tensorpipe_recursive = src_googletest_tensorpipe;
   src_hipify_torch_recursive = src_hipify_torch;
@@ -530,11 +418,8 @@ rec {
   '';
   src_ittapi_recursive = src_ittapi;
   src_json_recursive = src_json;
-  src_json_dynolog_recursive = src_json_dynolog;
   src_kineto_recursive = runCommand "kineto" { } ''
     cp -r ${src_kineto} $out
-    chmod u+w $out/libkineto/third_party/dynolog
-    cp -r ${src_dynolog_recursive}/* $out/libkineto/third_party/dynolog
     chmod u+w $out/libkineto/third_party/fmt
     cp -r ${src_fmt_kineto_recursive}/* $out/libkineto/third_party/fmt
     chmod u+w $out/libkineto/third_party/googletest
@@ -566,15 +451,7 @@ rec {
     cp -r ${src_pybind11_onnx_recursive}/* $out/third_party/pybind11
   '';
   src_PeachPy_recursive = src_PeachPy;
-  src_pfs_recursive = src_pfs;
   src_pocketfft_recursive = src_pocketfft;
-  src_prometheus-cpp_recursive = runCommand "prometheus-cpp" { } ''
-    cp -r ${src_prometheus-cpp} $out
-    chmod u+w $out/3rdparty/civetweb
-    cp -r ${src_civetweb_recursive}/* $out/3rdparty/civetweb
-    chmod u+w $out/3rdparty/googletest
-    cp -r ${src_googletest_prometheus-cpp_recursive}/* $out/3rdparty/googletest
-  '';
   src_protobuf_recursive = runCommand "protobuf" { } ''
     cp -r ${src_protobuf} $out
     chmod u+w $out/third_party/benchmark
