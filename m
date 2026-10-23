From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] torch-tensorrt: init at 2.14.0
Date: Fri, 23 Oct 2026 01:39:23 +0000
Message-ID: <577614.patch.5bf97fbe9112@nixpkgs.nixlore.dev>
In-Reply-To: <577614@nixpkgs.nixlore.dev>
References: <577614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577614/commits/5bf97fbe9112642180d703505b312cd9dcfbe581
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cmake-build-bazel-sources.patch           | 120 +++++++++++
 pkgs/by-name/to/torch-tensorrt/package.nix    | 198 ++++++++++++++++++
 ...tengine-layout-independent-of-macros.patch | 131 ++++++++++++
 3 files changed, 449 insertions(+)
 create mode 100644 pkgs/by-name/to/torch-tensorrt/cmake-build-bazel-sources.patch
 create mode 100644 pkgs/by-name/to/torch-tensorrt/package.nix
 create mode 100644 pkgs/by-name/to/torch-tensorrt/trtengine-layout-independent-of-macros.patch

diff --git a/pkgs/by-name/to/torch-tensorrt/cmake-build-bazel-sources.patch b/pkgs/by-name/to/torch-tensorrt/cmake-build-bazel-sources.patch
new file mode 100644
index 000000000000..f1ba9a18d0d3
--- /dev/null
+++ b/pkgs/by-name/to/torch-tensorrt/cmake-build-bazel-sources.patch
@@ -0,0 +1,120 @@
+From d9e585902a2650c5625141997be6de40d28e8397 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Tue, 27 Oct 2026 20:23:46 -0700
+Subject: [PATCH] fix(cmake): build with C++20 and the sources that the Bazel
+ build compiles
+
+The CMake build lagged behind the Bazel build:
+
+- It compiled with C++17, but PyTorch's headers (and the Bazel build) need
+  C++20.
+- core/runtime did not compile RuntimeSettings.cpp and TRTRuntimeConfig.cpp,
+  so linking torchtrtc failed with undefined references to them. Their
+  headers, which TRTEngine.h includes, were not installed either.
+- core/runtime did not define TRT_HAS_IRUNTIME_CONFIG, which the Bazel build
+  defines for every TensorRT except JetPack's.
+- core/conversion/converters did not compile the bitwise, einsum and
+  internal_ops converters.
+- libtorchtrt.so did not contain the plugins, which the Bazel build links into
+  the runtime (and so into libtorchtrt.so) to register them on load.
+---
+ CMakeLists.txt                            | 4 ++--
+ core/CMakeLists.txt                       | 2 ++
+ core/conversion/converters/CMakeLists.txt | 3 +++
+ core/runtime/CMakeLists.txt               | 8 ++++++++
+ 4 files changed, 15 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1fdd9390e..4645670d7 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -2,8 +2,8 @@
+ cmake_minimum_required(VERSION 3.17)
+ project(Torch-TensorRT LANGUAGES CXX)
+ 
+-# use c++17 like PyTorch
+-set(CMAKE_CXX_STANDARD 17)
++# use c++20 like PyTorch and the Bazel build
++set(CMAKE_CXX_STANDARD 20)
+ 
+ # Build the libraries with -fPIC
+ set(CMAKE_POSITION_INDEPENDENT_CODE ON)
+diff --git a/core/CMakeLists.txt b/core/CMakeLists.txt
+index c360bff02..8d1c73a80 100644
+--- a/core/CMakeLists.txt
++++ b/core/CMakeLists.txt
+@@ -16,6 +16,7 @@ target_sources(${lib_name}
+         $<TARGET_OBJECTS:core_lowering>
+         $<TARGET_OBJECTS:core_conversion>
+         $<TARGET_OBJECTS:core_runtime>
++        $<TARGET_OBJECTS:core_plugins>
+         $<TARGET_OBJECTS:core_partitioning>
+         $<TARGET_OBJECTS:core_util_logging>
+ )
+@@ -25,6 +26,7 @@ target_link_libraries(${lib_name}
+         torch
+         TensorRT::nvinfer
+         core_runtime
++        core_plugins
+         core_conversion
+         core_lowering
+         core_partitioning
+diff --git a/core/conversion/converters/CMakeLists.txt b/core/conversion/converters/CMakeLists.txt
+index 392a82b74..43ab86f6d 100644
+--- a/core/conversion/converters/CMakeLists.txt
++++ b/core/conversion/converters/CMakeLists.txt
+@@ -6,6 +6,7 @@ target_sources(${lib_name}
+             "${CMAKE_CURRENT_SOURCE_DIR}/Weights.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/activation.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/batch_norm.cpp"
++            "${CMAKE_CURRENT_SOURCE_DIR}/impl/bitwise.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/cast.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/chunk.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/concat.cpp"
+@@ -13,8 +14,10 @@ target_sources(${lib_name}
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/constant_pad.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/conv_deconv.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/cumsum.cpp"
++            "${CMAKE_CURRENT_SOURCE_DIR}/impl/einsum.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/element_wise.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/expand.cpp"
++            "${CMAKE_CURRENT_SOURCE_DIR}/impl/internal_ops.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/interpolate.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/layer_norm.cpp"
+             "${CMAKE_CURRENT_SOURCE_DIR}/impl/linear.cpp"
+diff --git a/core/runtime/CMakeLists.txt b/core/runtime/CMakeLists.txt
+index f190300dd..aba7df08b 100644
+--- a/core/runtime/CMakeLists.txt
++++ b/core/runtime/CMakeLists.txt
+@@ -6,6 +6,8 @@ set(CXX_SRCS
+     "${CMAKE_CURRENT_SOURCE_DIR}/RTDevice.cpp"
+     "${CMAKE_CURRENT_SOURCE_DIR}/TRTEngine.cpp"
+     "${CMAKE_CURRENT_SOURCE_DIR}/TRTEngineProfiler.cpp"
++    "${CMAKE_CURRENT_SOURCE_DIR}/TRTRuntimeConfig.cpp"
++    "${CMAKE_CURRENT_SOURCE_DIR}/RuntimeSettings.cpp"
+     "${CMAKE_CURRENT_SOURCE_DIR}/execute_engine.cpp"
+     "${CMAKE_CURRENT_SOURCE_DIR}/register_jit_hooks.cpp"
+     "${CMAKE_CURRENT_SOURCE_DIR}/runtime.cpp"
+@@ -18,6 +20,8 @@ set(HEADER_FILES
+     "${CMAKE_CURRENT_SOURCE_DIR}/TensorRTBindingNames.h"
+     "${CMAKE_CURRENT_SOURCE_DIR}/TRTEngine.h"
+     "${CMAKE_CURRENT_SOURCE_DIR}/TRTEngineProfiler.h"
++    "${CMAKE_CURRENT_SOURCE_DIR}/TRTRuntimeConfig.h"
++    "${CMAKE_CURRENT_SOURCE_DIR}/RuntimeSettings.h"
+     "${CMAKE_CURRENT_SOURCE_DIR}/runtime.h"
+     "${CMAKE_CURRENT_SOURCE_DIR}/Platform.h"
+ )
+@@ -40,6 +44,10 @@ target_link_libraries(${lib_name}
+         core_util
+ )
+ 
++# nvinfer1::IRuntimeConfig, which TRTRuntimeConfig.cpp uses, was added in TensorRT 10.11. As in the Bazel build, every
++# configuration except JetPack's older TensorRT has it.
++target_compile_definitions(${lib_name} PUBLIC TRT_HAS_IRUNTIME_CONFIG)
++
+ if(NOT WIN32)
+     target_link_libraries(${lib_name}
+         PUBLIC
+-- 
+2.43.0
+
diff --git a/pkgs/by-name/to/torch-tensorrt/package.nix b/pkgs/by-name/to/torch-tensorrt/package.nix
new file mode 100644
index 000000000000..1d59ee250e9d
--- /dev/null
+++ b/pkgs/by-name/to/torch-tensorrt/package.nix
@@ -0,0 +1,198 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  nix-update-script,
+
+  # nativeBuildInputs
+  cmake,
+  ninja,
+
+  python3Packages,
+}:
+let
+  inherit (lib) getInclude;
+  inherit (python3Packages) python torch;
+  # torch's CUDA package set, so the libraries build against the CUDA torch uses.
+  inherit (torch) cudaPackages;
+in
+# The C++ libraries (libtorchtrt for the TorchScript frontend, libtorchtrt_runtime for the C++ runtime, and
+# libtorchtrt_plugins), torchtrtc, and the Python wheel, which python3Packages.torch-tensorrt installs. The wheel's
+# extension module (torch_tensorrt._C) links against libtorchtrt.
+cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "torch-tensorrt";
+  # Releases track PyTorch minor versions (each requires torch>=X.Y,<X.(Y+1)); keep this in step with torch.
+  version = "2.14.0";
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "TensorRT";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zBnEy/BMwweEt9V41i2WnT3oJxqrrKLHZLXpclAvcwc=";
+  };
+
+  patches = [
+    # Don't query the CUDA device on import (`import torch_tensorrt` fails without a GPU, as in pythonImportsCheck).
+    # https://github.com/pytorch/TensorRT/pull/4504, merged after 2.14.0; remove when updating to 2.15.
+    (fetchpatch2 {
+      name = "fix-cpu-only-import.patch";
+      url = "https://github.com/pytorch/TensorRT/commit/1caa73d0748391700d53ef4c3c66d1a78650766f.patch?full_index=1";
+      hash = "sha256-QNNjuaF2OHk1V1wo0w17zWlFpyJDfAsS2sC0Qp8v2EI=";
+    })
+
+    # Upstream builds the libraries with Bazel, which uses the installed torch but downloads TensorRT and its Bazel
+    # module dependencies. Its CMake build, used here instead, builds with C++17, which PyTorch's headers no longer
+    # compile with, and lacks sources and a define the Bazel build has: the runtime settings and runtime config (without
+    # which linking torchtrtc fails with undefined references), TRT_HAS_IRUNTIME_CONFIG, three TorchScript converters,
+    # and the plugins in libtorchtrt. Upstream's main branch (154a1bd) still lacks them. Not submitted upstream:
+    # upstream's CI builds libtorchtrt and torchtrtc only with Bazel and never configures this CMake build (its CMake
+    # jobs build only the ExecuTorch backend and examples), so this patch is checked here, against each release. Made
+    # with `git format-patch` from a commit on top of v2.14.0.
+    ./cmake-build-bazel-sources.patch
+
+    # torch_tensorrt._C allocates TRTEngine objects that libtorchtrt's constructor initializes. TRTEngine's layout
+    # depends on two macros that libtorchtrt is compiled with and setup.py doesn't give the extension
+    # (TRT_HAS_IRUNTIME_CONFIG, and USE_C10D_NCCL when torch has NCCL), so the extension allocates less memory than the
+    # constructor writes: an engine made by torch._C._jit_to_backend corrupts the heap, and glibc aborts. Upstream's
+    # wheels have the same mismatch. Declare the members those macros add whatever the macros; this also re-enables
+    # upstream's test of that path, tests/py/ts/integrations/test_to_backend_api.py. A backport to v2.14.0 of
+    # https://github.com/pytorch/TensorRT/pull/4940, which is not merged, made with `git format-patch`; remove when
+    # updating to a release that contains it.
+    ./trtengine-layout-independent-of-macros.patch
+  ];
+
+  postPatch =
+    # cffi, ninja and pybind11 (pinned to 2.6.2) are build requirements of the wheel that nothing uses: the extension
+    # is built with torch's pybind11, and with setuptools instead of ninja.
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail '"cffi>=1.15.1",' "" \
+        --replace-fail '"ninja>=1.11.0",' "" \
+        --replace-fail '"pybind11==2.6.2",' ""
+    ''
+    # setup.py builds the libraries with Bazel, unpacks Bazel's archive of them into py/torch_tensorrt, and asks Bazel
+    # where TensorRT's headers are. Use the libraries built with CMake (see postInstall) and cudaPackages.tensorrt.
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'sys.exit("Could not find bazel in PATH")' \
+          'pass' \
+        --replace-fail \
+          'build_libtorchtrt_cxx11_abi(develop=False, rt_only=NO_TS)' \
+          'pass' \
+        --replace-fail \
+          'copy_libtorchtrt(rt_only=NO_TS)' \
+          'pass' \
+        --replace-fail \
+          'f"{tensorrt_linux_external_dir()}/include"' \
+          '"${getInclude cudaPackages.tensorrt}/include"'
+    ''
+    # Upstream builds 2.14.0 with TensorRT 11.1; this uses cudaPackages' default TensorRT (11.4 when written), with
+    # which python3Packages.torch-tensorrt's GPU checks pass. Record it in torch_tensorrt._version instead of 11.1.0.
+    + ''
+      substituteInPlace dev_dep_versions.yml \
+        --replace-fail \
+          '__tensorrt_version__: "11.1.0"' \
+          '__tensorrt_version__: "${cudaPackages.tensorrt.version}"'
+    '';
+
+  outputs = [
+    "out"
+    "dist" # Python wheel output
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    cudaPackages.cuda_nvcc
+    ninja
+    python
+  ]
+  ++ (with python3Packages; [
+    build
+    packaging
+    pyyaml
+    setuptools
+    torch # setup.py imports torch, and builds the extension with torch.utils.cpp_extension
+    wheel
+  ]);
+
+  buildInputs = [
+    cudaPackages.cuda_cudart
+    cudaPackages.tensorrt
+    torch
+    torch.cxxdev
+  ]
+  # torch's CMake configuration defines USE_C10D_NCCL when torch is built with NCCL, which makes the runtime include
+  # torch's ProcessGroupNCCL.hpp, and so nccl.h, to support TensorRT's native NCCL collectives.
+  ++ lib.optionals cudaPackages.nccl.meta.available [
+    (lib.getDev cudaPackages.nccl)
+  ];
+
+  env = {
+    # The wheel's version is `version`, rather than `<version.txt>.dev0+<git hash>`.
+    RELEASE = "1";
+    BUILD_VERSION = finalAttrs.version;
+
+    # Recorded in torch_tensorrt.__cuda_version__ instead of the CUDA version in dev_dep_versions.yml.
+    CU_VERSION = "cu${lib.replaceStrings [ "." ] [ "" ] cudaPackages.cudaMajorMinorVersion}";
+
+    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+  };
+
+  # Build the wheel from the source tree, with the libraries setup.py would have unpacked from Bazel's archive in
+  # py/torch_tensorrt: lib (which the extension links against), bin and include.
+  postInstall = ''
+    pushd ..
+
+    mkdir -p py/torch_tensorrt/{bin,lib}
+    cp -v "$out"/lib/libtorchtrt{,_plugins,_runtime}.so py/torch_tensorrt/lib/
+    cp -v "$out"/bin/torchtrtc py/torch_tensorrt/bin/
+    cp -rv "$out"/include py/torch_tensorrt/include
+    export MAX_JOBS="$NIX_BUILD_CORES"
+    nixLog "building Python wheel"
+    pyproject-build \
+      --no-isolation \
+      --outdir "$dist/" \
+      --wheel
+
+    popd >/dev/null
+  '';
+
+  passthru = {
+    # Only follow releases for torch's minor version. Use GitHub's releases rather than its feed, which holds the 10
+    # newest tags: release candidates for the next minor version can fill it (2.13.0 had 13).
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex"
+        "^v(${lib.escapeRegex (lib.versions.majorMinor torch.version)}\\..*)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "PyTorch compiler for NVIDIA GPUs using TensorRT";
+    homepage = "https://docs.pytorch.org/TensorRT/";
+    downloadPage = "https://github.com/pytorch/TensorRT";
+    changelog = "https://github.com/pytorch/TensorRT/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    mainProgram = "torchtrtc";
+    problems =
+      lib.optionalAttrs
+        (
+          !torch.cudaSupport
+          || lib.versions.majorMinor torch.version != lib.versions.majorMinor finalAttrs.version
+        )
+        {
+          broken.message =
+            "torch-tensorrt ${finalAttrs.version} needs a CUDA build of torch ${lib.versions.majorMinor finalAttrs.version}.x;"
+            + " got torch ${torch.version}${lib.optionalString (!torch.cudaSupport) " without CUDA"}.";
+        };
+    maintainers = with lib.maintainers; [ connorbaker ];
+    teams = [ lib.teams.cuda ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/to/torch-tensorrt/trtengine-layout-independent-of-macros.patch b/pkgs/by-name/to/torch-tensorrt/trtengine-layout-independent-of-macros.patch
new file mode 100644
index 000000000000..b5d2bdf2df85
--- /dev/null
+++ b/pkgs/by-name/to/torch-tensorrt/trtengine-layout-independent-of-macros.patch
@@ -0,0 +1,131 @@
+From f76b115c1a89979590d84022443d5d1e0bd9fe77 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Wed, 28 Oct 2026 23:14:37 -0700
+Subject: [PATCH] fix(runtime): keep TRTEngine's layout independent of build
+ macros
+
+torch_tensorrt._C allocates core::runtime::TRTEngine objects in
+TensorRTBackend::compile (py/torch_tensorrt/csrc/tensorrt_backend.cpp) and
+runs libtorchtrt's out-of-line constructor on them, so both must agree on
+TRTEngine's layout. Two data members depended on macros that
+//core/runtime:runtime_base defines only for its Bazel dependents, and
+setup.py builds _C without them:
+
+- TRTRuntimeConfig::config, a std::shared_ptr that TRTEngine holds by
+  value, on TRT_HAS_IRUNTIME_CONFIG (defined everywhere except Jetpack);
+- TRTEngine::nccl_initialized, on ENABLE_TRT_NCCL_COLLECTIVES, which
+  USE_C10D_NCCL turns on with TensorRT 10.16 or later or TensorRT-RTX 1.5
+  or later.
+
+_C therefore allocates 16 bytes less than the constructor writes. The
+2.14.0 wheels on PyPI show this when disassembled: _C allocates 0x678
+bytes and libtorchtrt 0x688 on x86_64, 0x680 and 0x690 on aarch64, and
+_C.pyd 0x620 and torchtrt.dll 0x630 on Windows. In nixpkgs builds with
+the same mismatch, freeing an engine created through
+torch._C._jit_to_backend("tensorrt", ...) aborted in glibc. That is
+consistent with the double free test_to_backend_api.py was skipped for.
+
+Declare both members in every build, forward-declaring
+nvinfer1::IRuntimeConfig for TensorRT releases that lack it. The macros
+still gate every use of the members. Builds that define both macros keep
+their layout. Re-enable test_to_backend_api.py, which exercises the
+allocation.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+---
+ core/runtime/TRTEngine.h                        | 10 +++++++++-
+ core/runtime/TRTRuntimeConfig.h                 | 10 +++++++---
+ tests/py/ts/integrations/test_to_backend_api.py | 13 -------------
+ 3 files changed, 16 insertions(+), 17 deletions(-)
+
+diff --git a/core/runtime/TRTEngine.h b/core/runtime/TRTEngine.h
+index cec6d8ab7..aab038750 100644
+--- a/core/runtime/TRTEngine.h
++++ b/core/runtime/TRTEngine.h
+@@ -45,6 +45,11 @@
+ // Full TRT NCCL collectives support requires both:
+ // 1. PyTorch built with NCCL (USE_C10D_NCCL defined via Bazel)
+ // 2. A TensorRT exposing the native collectives API (TRT_HAS_NATIVE_NCCL above)
++//
++// These macros and TRT_HAS_IRUNTIME_CONFIG may gate code, but not data members.
++// Code built outside Bazel does not get Bazel's defines: torch_tensorrt._C,
++// built by setuptools, allocates TRTEngine objects that libtorchtrt's
++// constructor initializes, so both must see the same layout.
+ #if defined(USE_C10D_NCCL) && defined(TRT_HAS_NATIVE_NCCL)
+ #define ENABLE_TRT_NCCL_COLLECTIVES 1
+ #endif
+@@ -388,7 +393,6 @@ struct TRTEngine : torch::CustomClassHolder {
+ 
+ #ifdef ENABLE_TRT_NCCL_COLLECTIVES
+   const bool _native_nccl_support = true; // Support value that is mostly here to back the torchbind hooks
+-  bool nccl_initialized = false; // guards lazy one-shot NCCL setup in execute_engine
+ 
+   // Resolve ProcessGroup via group_name, fetch the NCCL comm from PyTorch,
+   // and bind it to exec_ctx.  Returns true on success.  Returns false (without
+@@ -405,6 +409,10 @@ struct TRTEngine : torch::CustomClassHolder {
+ #else
+   const bool _native_nccl_support = false;
+ #endif
++  // Declared in every build, so that the layout does not depend on
++  // ENABLE_TRT_NCCL_COLLECTIVES (see the note above its definition). Only used
++  // when it is defined.
++  bool nccl_initialized = false; // guards lazy one-shot NCCL setup in execute_engine
+ 
+   // TODO: Implement a call method
+   // c10::List<at::Tensor> Run(c10::List<at::Tensor> inputs);
+diff --git a/core/runtime/TRTRuntimeConfig.h b/core/runtime/TRTRuntimeConfig.h
+index fb2aaab00..43bd8551c 100644
+--- a/core/runtime/TRTRuntimeConfig.h
++++ b/core/runtime/TRTRuntimeConfig.h
+@@ -9,6 +9,10 @@
+ #include "NvInfer.h"
+ #include "core/runtime/RuntimeSettings.h"
+ 
++namespace nvinfer1 {
++class IRuntimeConfig; // TensorRT 10.11 and later; see TRTRuntimeConfig::config
++} // namespace nvinfer1
++
+ namespace torch_tensorrt {
+ namespace core {
+ namespace runtime {
+@@ -51,10 +55,10 @@ struct TRTRuntimeConfig {
+       nvinfer1::IExecutionContext* exec_ctx,
+       cudaStream_t stream) const;
+ 
+-#ifdef TRT_HAS_IRUNTIME_CONFIG
+-  // Lazy-constructed live config. `nullptr` until first `ensure_initialized`.
++  // Lazy-constructed live config. `nullptr` until first `ensure_initialized`,
++  // and always without TRT_HAS_IRUNTIME_CONFIG. Declared in every build, so
++  // that TRTEngine's layout does not depend on that macro (see TRTEngine.h).
+   std::shared_ptr<nvinfer1::IRuntimeConfig> config;
+-#endif
+ 
+  private:
+   RuntimeSettings settings_;
+diff --git a/tests/py/ts/integrations/test_to_backend_api.py b/tests/py/ts/integrations/test_to_backend_api.py
+index 7c75fbb55..fc7b95a1a 100644
+--- a/tests/py/ts/integrations/test_to_backend_api.py
++++ b/tests/py/ts/integrations/test_to_backend_api.py
+@@ -10,19 +10,6 @@ if importlib.util.find_spec("torchvision"):
+     import torchvision.models as models
+ 
+ 
+-# The legacy ``torch._C._jit_to_backend("tensorrt", ...)`` lowering path
+-# produces a correct engine and correct results, but the TorchScript
+-# LoweredModule's processed-state ``Dict<IValue, IValue>`` of engine handles
+-# double-frees during interpreter finalization on torch 2.14 nightlies (abort
+-# at ``_Py_Finalize`` after the test body has already passed). TorchScript
+-# (and with it this ``_jit_to_backend`` integration) is being removed in
+-# PyTorch 2.14, so rather than chase a shutdown-ordering fix in a path that is
+-# going away, skip it. See: https://github.com/pytorch/TensorRT/issues (track
+-# under TorchScript deprecation).
+-@unittest.skip(
+-    "Legacy torch._C._jit_to_backend path double-frees engine handles at "
+-    "interpreter shutdown; TorchScript is being removed in PyTorch 2.14."
+-)
+ @unittest.skipIf(
+     not torchtrt.ENABLED_FEATURES.torchscript_frontend,
+     "TorchScript Frontend is not available",
+-- 
+2.43.0
+
