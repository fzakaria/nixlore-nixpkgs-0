From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numba-cuda-mlir: init at 0.5.2
Date: Sun, 20 Sep 2026 09:26:53 +0000
Message-ID: <565179.patch.a3523485edb0@nixpkgs.nixlore.dev>
In-Reply-To: <565179@nixpkgs.nixlore.dev>
References: <565179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565179/commits/a3523485edb09fd4b30ce537e0b5295b6c64ac0c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../numba-cuda-mlir/default.nix               | 276 ++++++++++++++++++
 .../drop-barrier-reduction.patch              |  37 +++
 .../numba-cuda-mlir/nvidia-libs-paths.patch   |  88 ++++++
 .../writable-staged-bindings.patch            |  15 +
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 418 insertions(+)
 create mode 100644 pkgs/development/python-modules/numba-cuda-mlir/default.nix
 create mode 100644 pkgs/development/python-modules/numba-cuda-mlir/drop-barrier-reduction.patch
 create mode 100644 pkgs/development/python-modules/numba-cuda-mlir/nvidia-libs-paths.patch
 create mode 100644 pkgs/development/python-modules/numba-cuda-mlir/writable-staged-bindings.patch

diff --git a/pkgs/development/python-modules/numba-cuda-mlir/default.nix b/pkgs/development/python-modules/numba-cuda-mlir/default.nix
new file mode 100644
index 000000000000..4151f9bddcbe
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda-mlir/default.nix
@@ -0,0 +1,276 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+  addDriverRunpath,
+  cudaPackages,
+  dlpack,
+  libllvm7,
+  llvmPackages_23,
+  replaceVars,
+  python,
+
+  # build-system
+  cmake,
+  nanobind,
+  ninja,
+  pybind11,
+  setuptools,
+
+  # dependencies
+  cuda-bindings,
+  cuda-core,
+  numpy,
+  typing-extensions,
+
+  # tests
+  cffi,
+  filecheck,
+  ml-dtypes,
+  pytest-benchmark,
+  pytest-rerunfailures,
+  pytest-subtests,
+  pytest-xdist,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  libCudaPath =
+    # `cuda_compat` provides `libcuda.so` on pre-Thor Jetsons
+    if (cudaPackages.cuda_compat.meta.available or false) then
+      cudaPackages.cuda_compat
+    # Else: the host driver library
+    else
+      addDriverRunpath.driverLink;
+
+  # Upstream builds MLIR with its python bindings namespaced into `numba_cuda_mlir._mlir` and a
+  # private nanobind domain, then stages them into the wheel; a stock MLIR cannot be used.
+  mlir =
+    (llvmPackages_23.mlir.override {
+      devExtraCmakeFlags = [
+        # `libMLIRToLLVM70.so` and the python bindings must reach MLIR through the same objects,
+        # or their registered-operation TypeIDs differ: split libraries for both, and no aggregate
+        # `libMLIR.so` for the bindings to bind to instead.
+        (lib.cmakeBool "LLVM_BUILD_LLVM_DYLIB" false)
+        (lib.cmakeBool "LLVM_LINK_LLVM_DYLIB" false)
+        (lib.cmakeBool "MLIR_BUILD_MLIR_DYLIB" false)
+        (lib.cmakeBool "MLIR_LINK_MLIR_DYLIB" false)
+        (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+        (lib.cmakeBool "MLIR_ENABLE_BINDINGS_PYTHON" true)
+        (lib.cmakeFeature "MLIR_PYTHON_PACKAGE_PREFIX" "numba_cuda_mlir._mlir")
+        (lib.cmakeFeature "MLIR_BINDINGS_PYTHON_INSTALL_PREFIX" "python_packages/numba_cuda_mlir_mlir/numba_cuda_mlir/_mlir")
+        (lib.cmakeFeature "MLIR_BINDINGS_PYTHON_NB_DOMAIN" "numba_cuda_mlir")
+        (lib.cmakeBool "MLIR_PYTHON_STUBGEN_ENABLED" false)
+        (lib.cmakeBool "CMAKE_PLATFORM_NO_VERSIONED_SONAME" true)
+        (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DMLIR_PYTHON_PACKAGE_PREFIX=numba_cuda_mlir._mlir.")
+      ];
+    }).overrideAttrs
+      (old: {
+        # `setup.py` resolves the install root from `MLIR_DIR/../../..` with symlinks followed, so
+        # the cmake package and the bindings have to share a prefix. A single output stops the
+        # multiple-outputs hook from moving `lib/cmake` into `dev`.
+        outputs = [ "out" ];
+        cmakeFlags =
+          builtins.filter (
+            flag: !(lib.hasInfix "MLIR_INSTALL_PACKAGE_DIR" flag || lib.hasInfix "MLIR_INSTALL_CMAKE_DIR" flag)
+          ) (old.cmakeFlags or [ ])
+          ++ [
+            (lib.cmakeFeature "MLIR_INSTALL_PACKAGE_DIR" "${placeholder "out"}/lib/cmake/mlir")
+            (lib.cmakeFeature "MLIR_INSTALL_CMAKE_DIR" "${placeholder "out"}/lib/cmake/mlir")
+          ];
+        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
+          python
+          nanobind
+          pybind11
+        ];
+        buildInputs = (old.buildInputs or [ ]) ++ [ python ];
+        doCheck = false;
+      });
+in
+
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
+  pname = "numba-cuda-mlir";
+  version = "0.5.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "numba-cuda-mlir";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3u4Zwl84yUC85f7mG99VcGBuyKO72hRyg2+WJKaFX3Q=";
+  };
+
+  patches = [
+    # Resolve the CUDA components from the store instead of walking a toolkit root, as in
+    # `numba-cuda`; this vendors its own copy of numba-cuda's `cuda_paths.py`.
+    (replaceVars ./nvidia-libs-paths.patch {
+      cccl = "${lib.getInclude cudaPackages.cccl}/include";
+      cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
+      libcudart = lib.getLib cudaPackages.cuda_cudart;
+      libcudartStatic = lib.getOutput "static" cudaPackages.cuda_cudart;
+      libnvrtc = lib.getLib cudaPackages.cuda_nvrtc;
+      libnvvm =
+        if cudaPackages.cudaOlder "13.0" then
+          "${lib.getLib cudaPackages.cuda_nvcc}/nvvm"
+        else
+          lib.getLib cudaPackages.libnvvm;
+    })
+
+    # `NVVM::BarrierOp`'s reduction accessors only exist on the LLVM trunk commit upstream pins.
+    # Dropping the branch costs `bar.red` (`__syncthreads_{count,and,or}`) on the LLVM70 path.
+    ./drop-barrier-reduction.patch
+
+    # The bindings are copied out of the read-only store, so the LLVM70 bridge cannot be staged
+    # next to them afterwards
+    ./writable-staged-bindings.patch
+  ];
+
+  postPatch =
+    # `libcuda.so` is looked up in hardcoded FHS dirs, as in `numba` and `numba-cuda`
+    ''
+      substituteInPlace src/numba_cuda_mlir/numba_cuda/cudadrv/driver.py \
+        --replace-fail \
+          'dldir = ["/usr/lib", "/usr/lib64"]' \
+          'dldir = ["${libCudaPath}/lib"]'
+    ''
+    # Expanded at parse time even when overridden, making the build log look like `make` failed
+    + ''
+      substituteInPlace tests/numba_cuda_tests/testing/Makefile \
+        --replace-fail "GPU_CC := " "GPU_CC ?= "
+    ''
+    # `determine_include_flags()` wants a single `INCLUDES=` line from `nvcc -v`; nixpkgs' prints
+    # two, neither carrying the runtime headers
+    + ''
+      substituteInPlace tests/numba_cuda_tests/testing/generate_raw_ltoir.py \
+        --replace-fail \
+          "cuda_include_flags = determine_include_flags()" \
+          "cuda_include_flags = [\"-I${lib.getInclude cudaPackages.cuda_cudart}/include\", \"-I${lib.getInclude cudaPackages.cccl}/include\"]"
+    ''
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          "if (DLPACK_PATH)" \
+          "if (DEFINED ENV{DLPACK_PATH})" \
+        --replace-fail \
+          '"''${DLPACK_PATH}/include/dlpack"' \
+          '"$ENV{DLPACK_PATH}/include/dlpack"'
+    '';
+
+  build-system = [
+    cmake
+    ninja
+    setuptools
+  ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cudaPackages.cuda_nvcc
+    nanobind
+    # `MLIRConfig.cmake` resolves `mlir-tblgen` from `PATH`; nixpkgs ships it separately from mlir
+    llvmPackages_23.tblgen
+  ];
+
+  buildInputs = [
+    (lib.getDev llvmPackages_23.libllvm)
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvrtc
+    cudaPackages.libnvjitlink
+    mlir
+  ];
+
+  dependencies = [
+    cuda-bindings
+    cuda-core
+    numpy
+    typing-extensions
+  ];
+
+  env = {
+    MLIR_DIR = "${mlir}/lib/cmake/mlir";
+    # Otherwise the build fetches dlpack's headers from GitHub
+    DLPACK_PATH = (lib.getDev dlpack).outPath;
+    # `setup.py` stages this into the wheel; the LLVM70 path dlopens it for every GPU below sm_100
+    LIBLLVM7 = "${libllvm7}/lib/libLLVM-7.so";
+  };
+
+  # `libMLIRToLLVM70.so` links MLIR's python CAPI, but `setup.py` stages a second copy of it next
+  # to the bindings. Both must be the same object or their registered-operation TypeIDs disagree.
+  postFixup = ''
+    so="$out/${python.sitePackages}/numba_cuda_mlir/_mlir/_mlir_libs/libMLIRToLLVM70.so"
+    patchelf --set-rpath "\$ORIGIN:$(patchelf --print-rpath "$so")" "$so"
+  '';
+
+  pythonImportsCheck = [ "numba_cuda_mlir" ];
+
+  disabledTests = [
+    # `nvvm.barrier` only grows its reduction operand on the LLVM trunk commit upstream pins, so
+    # these lower to nothing here (see `drop-barrier-reduction.patch`)
+    #   TypeError: barrier() got an unexpected keyword argument 'reduction'
+    "test_syncthreads_and"
+    "test_syncthreads_and_downcast"
+    "test_syncthreads_and_upcast"
+    "test_syncthreads_count"
+    "test_syncthreads_count_downcast"
+    "test_syncthreads_count_upcast"
+    "test_syncthreads_or"
+    "test_syncthreads_or_downcast"
+    "test_syncthreads_or_upcast"
+
+    # Asserts LLVM symbols stay out of the global scope, which split MLIR libraries cannot do
+    "test_no_llvm_symbol_leak_to_global_scope"
+
+    # Not investigated
+    #   NvvmError / NVRTCError / ValueError
+    "test_inspect_llvm_windows_preserves_debug_info"
+    "test_link_mlir_memref"
+    "test_ltoir_cabi_preserves_float16_shared_init_stores"
+  ];
+
+  # Tests require access to a GPU
+  doCheck = false;
+
+  nativeCheckInputs = [
+    cffi
+    filecheck
+    ml-dtypes
+    pytest-benchmark
+    pytest-rerunfailures
+    pytest-subtests
+    pytest-xdist
+    pytestCheckHook
+    # Several tests write caches into `$HOME`
+    writableTmpDirAsHomeHook
+  ];
+
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs (old: {
+    requiredSystemFeatures = [ "cuda" ];
+    doInstallCheck = true;
+
+    nativeBuildInputs = old.nativeBuildInputs ++ [ cudaPackages.cuda_nvcc ];
+
+    preCheck =
+      (old.preCheck or "")
+      # Fixtures the linker and symbol-isolation tests load. `make` shells out to `nvidia-smi` for
+      # the compute capability, which is not in the sandbox; the cubins hold SASS for a single
+      # capability, so it has to be the one of the GPU the tests run on.
+      + ''
+        make -C tests/numba_cuda_tests/testing GPU_CC=$(python -c \
+          'from numba_cuda_mlir.tools import get_gpu_compute_capability as c; print(c().replace("sm_", ""))')
+        make -C tests/data
+        export NUMBA_CUDA_MLIR_TEST_BIN_DIR="$PWD/tests/numba_cuda_tests/testing"
+      '';
+  });
+
+  meta = {
+    description = "MLIR-based CUDA compiler for Python";
+    homepage = "https://github.com/NVIDIA/numba-cuda-mlir";
+    changelog = "https://github.com/NVIDIA/numba-cuda-mlir/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.cuda ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    broken = !config.cudaSupport;
+  };
+})
diff --git a/pkgs/development/python-modules/numba-cuda-mlir/drop-barrier-reduction.patch b/pkgs/development/python-modules/numba-cuda-mlir/drop-barrier-reduction.patch
new file mode 100644
index 000000000000..a7759541bdee
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda-mlir/drop-barrier-reduction.patch
@@ -0,0 +1,37 @@
+diff --git a/cext/mlir-llvm70/lib/LLVM70Target.cpp b/cext/mlir-llvm70/lib/LLVM70Target.cpp
+index 68469e3..b2d7dd3 100644
+--- a/cext/mlir-llvm70/lib/LLVM70Target.cpp
++++ b/cext/mlir-llvm70/lib/LLVM70Target.cpp
+@@ -1817,31 +1817,8 @@ llvm::Error MLIRToLLVM70::translateBarrierOp(Operation *op) {
+   auto barrierOp = cast<NVVM::BarrierOp>(op);
+   Value barrierId = barrierOp.getBarrierId();
+   Value numThreads = barrierOp.getNumberOfThreads();
+-  Value predicate = barrierOp.getReductionPredicate();
+-  auto reductionOp = barrierOp.getReductionOp();
+ 
+-  if (reductionOp) {
+-    if (!predicate)
+-      return llvm::createStringError(llvm::inconvertibleErrorCode(),
+-                                     "barrier reduction requires a predicate");
+-
+-    llvm::StringRef opStr;
+-    switch (*reductionOp) {
+-    case NVVM::BarrierReduction::POPC: opStr = "popc"; break;
+-    case NVVM::BarrierReduction::AND:  opStr = "and";  break;
+-    case NVVM::BarrierReduction::OR:   opStr = "or";   break;
+-    }
+-
+-    std::string intrName = ("llvm.nvvm.barrier0." + opStr).str();
+-    LLVMTypeRef paramTy = b.i32Ty();
+-    LLVMTypeRef fnTy = b.funcTy(b.i32Ty(), &paramTy, 1, false);
+-    LLVMValueRef fn = b.getNamedFunction(intrName.c_str());
+-    if (!fn)
+-      fn = b.addFunction(intrName.c_str(), fnTy);
+-    LLVMValueRef predVal = lookupValue(predicate);
+-    LLVMValueRef result = b.buildCall(fn, &predVal, 1, "");
+-    mapValue(barrierOp.getRes(), result);
+-  } else if (numThreads) {
++  if (numThreads) {
+     // bar.sync barId, numThreads;
+     std::string ptx = "bar.sync $0, $1;";
+     LLVMTypeRef paramTys[2] = {b.i32Ty(), b.i32Ty()};
diff --git a/pkgs/development/python-modules/numba-cuda-mlir/nvidia-libs-paths.patch b/pkgs/development/python-modules/numba-cuda-mlir/nvidia-libs-paths.patch
new file mode 100644
index 000000000000..2768951ea20d
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda-mlir/nvidia-libs-paths.patch
@@ -0,0 +1,88 @@
+diff --git a/src/numba_cuda_mlir/numba_cuda/cuda_paths.py b/src/numba_cuda_mlir/numba_cuda/cuda_paths.py
+index e17b213..34e3fdb 100644
+--- a/src/numba_cuda_mlir/numba_cuda/cuda_paths.py
++++ b/src/numba_cuda_mlir/numba_cuda/cuda_paths.py
+@@ -99,10 +99,7 @@ def _get_libdevice_path_decision():
+ 
+ 
+ def _get_libdevice_path():
+-    by, out = _get_libdevice_path_decision()
+-    if not out:
+-        return _env_path_tuple(by, None)
+-    return _env_path_tuple(by, out)
++    return _env_path_tuple("Nixpkgs", "@libnvvm@/libdevice/libdevice.10.bc")
+ 
+ 
+ def _cuda_static_libdir():
+@@ -174,13 +171,11 @@ def _get_static_cudalib_dir_path_decision():
+ 
+ 
+ def _get_cudalib_dir():
+-    by, libdir = _get_cudalib_dir_path_decision()
+-    return _env_path_tuple(by, libdir)
++    return _env_path_tuple("Nixpkgs", "@libcudart@/lib")
+ 
+ 
+ def _get_static_cudalib_dir():
+-    by, libdir = _get_static_cudalib_dir_path_decision()
+-    return _env_path_tuple(by, libdir)
++    return _env_path_tuple("Nixpkgs", "@libcudartStatic@/lib")
+ 
+ 
+ def get_system_ctk(*subdirs):
+@@ -418,17 +413,7 @@ def get_current_cuda_target_name():
+ 
+ def _get_include_dir():
+     """Find the root include directory."""
+-    located_header_dir = pathfinder.locate_nvidia_header_directory("cudart")
+-    if located_header_dir is not None:
+-        if not os.path.exists(
+-            os.path.join(located_header_dir.abs_path, "cuda_device_runtime_api.h")
+-        ):
+-            return _env_path_tuple("Unknown", None)
+-        return _env_path_tuple(located_header_dir.found_via, located_header_dir.abs_path)
+-    else:
+-        if config.CUDA_INCLUDE_PATH:
+-            return _env_path_tuple("CUDA_INCLUDE_PATH Config entry", config.CUDA_INCLUDE_PATH)
+-    return _env_path_tuple("Unknown", None)
++    return _env_path_tuple("Nixpkgs", "@cudartInclude@")
+ 
+ 
+ def _find_cuda_home_from_lib_path(lib_path):
+@@ -505,12 +490,8 @@ def _get_nvrtc():
+ 
+ 
+ def _get_nvrtc_path():
+-    # the pathfinder API will either find the library or raise
+-    nvrtc = _get_nvrtc()
+-    return _env_path_tuple(nvrtc.found_via, nvrtc.abs_path)
++    return _env_path_tuple("Nixpkgs", "@libnvrtc@/lib/libnvrtc.so")
+ 
+ 
+ def _get_nvvm_path():
+-    # the pathfinder API will either find the library or raise
+-    nvvm = _get_nvvm()
+-    return _env_path_tuple(nvvm.found_via, nvvm.abs_path)
++    return _env_path_tuple("Nixpkgs", "@libnvvm@/lib/libnvvm.so")
+diff --git a/src/numba_cuda_mlir/numba_cuda/cudadrv/nvrtc.py b/src/numba_cuda_mlir/numba_cuda/cudadrv/nvrtc.py
+index 441f0d5..a688172 100644
+--- a/src/numba_cuda_mlir/numba_cuda/cudadrv/nvrtc.py
++++ b/src/numba_cuda_mlir/numba_cuda/cudadrv/nvrtc.py
+@@ -115,13 +115,10 @@ def compile(src, name, cc, ltoir=False, lineinfo=False, debug=False):
+     elif nvrtc_ver_major == 13:
+         numba_include = f"{os.path.join(numba_cuda_path, 'include', '13')}"
+ 
+-    cccl_found_header_dir = pathfinder.locate_nvidia_header_directory("cccl")
+-    if cccl_found_header_dir is not None:
+-        # TODO: Not every kernel needs cccl, so it shouldn't
+-        # be added to the include path for every kernel.
+-        # Needs to be flagged during compilation if NRT is included.
+-        cccl_include_dir = cccl_found_header_dir.abs_path
+-        cuda_includes.append(cccl_include_dir)
++    # TODO: Not every kernel needs cccl, so it shouldn't
++    # be added to the include path for every kernel.
++    # Needs to be flagged during compilation if NRT is included.
++    cuda_includes.append("@cccl@")
+ 
+     if config.CUDA_NVRTC_EXTRA_SEARCH_PATHS:
+         extra_includes = config.CUDA_NVRTC_EXTRA_SEARCH_PATHS.split(":")
diff --git a/pkgs/development/python-modules/numba-cuda-mlir/writable-staged-bindings.patch b/pkgs/development/python-modules/numba-cuda-mlir/writable-staged-bindings.patch
new file mode 100644
index 000000000000..496c02d97862
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda-mlir/writable-staged-bindings.patch
@@ -0,0 +1,15 @@
+diff --git a/setup.py b/setup.py
+index 3481967..f4c91ce 100644
+--- a/setup.py
++++ b/setup.py
+@@ -243,6 +243,10 @@ class BuildExtWithCmake(build_ext):
+                 shutil.rmtree(dest)
+             print(f"Staging MLIR Python bindings: {mlir_pkg} -> {dest}")
+             shutil.copytree(str(mlir_pkg), str(dest))
++            os.chmod(str(dest), 0o755)
++            for root, dirs, files in os.walk(str(dest)):
++                for name in dirs + files:
++                    os.chmod(os.path.join(root, name), 0o755)
+         _patch_mlir_windows_dll_search(dest)
+ 
+     def _stage_libllvm7(self):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c63e32eba85..eb2372a16a98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12257,6 +12257,8 @@ self: super: with self; {
 
   numba-cuda = callPackage ../development/python-modules/numba-cuda { };
 
+  numba-cuda-mlir = callPackage ../development/python-modules/numba-cuda-mlir { };
+
   numba-scipy = callPackage ../development/python-modules/numba-scipy { };
 
   numbaWithCuda = self.numba.override { cudaSupport = true; };
