From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: init at 1.0.1
Date: Sat, 04 Jul 2026 20:34:38 +0000
Message-ID: <538483.patch.9a58143dca7e@nixpkgs.nixlore.dev>
In-Reply-To: <538483@nixpkgs.nixlore.dev>
References: <538483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538483/commits/9a58143dca7e9a08df14b522ad65556e2d03f53e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-core/default.nix      | 136 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/development/python-modules/cuda-core/default.nix

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
new file mode 100644
index 000000000000..b04569e1271f
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+  symlinkJoin,
+
+  # build-system
+  cuda-bindings,
+  cuda-pathfinder,
+  cython,
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  numpy,
+
+  # tests
+  cffi,
+  cloudpickle,
+  psutil,
+  pytestCheckHook,
+
+  # passthru
+  cuda-core,
+
+  cudaSupport ? config.cudaSupport,
+}:
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
+  pname = "cuda-core";
+  version = "1.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cuda-python";
+    tag = "cuda-core-v${finalAttrs.version}";
+    hash = "sha256-SRy/hnOzzb4wUCLOre4k326RNhYI0650XzC8Dc9kf/M=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/cuda_core";
+
+  env = {
+    CUDA_HOME = symlinkJoin {
+      name = "cuda-redist";
+      paths =
+        with cudaPackages;
+        [
+          # Used to detect CUDA MAJOR VERSION
+          (lib.getInclude cuda_cudart)
+        ]
+        ++ lib.optionals finalAttrs.doInstallCheck [
+          # Compilation tests include <cuda/atomic> etc. (found via $CUDA_HOME/include)
+          (lib.getInclude cccl)
+        ];
+    };
+  };
+
+  build-system = [
+    cuda-bindings
+    cuda-pathfinder
+    cython
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    cudaPackages.cuda_nvrtc # nvrtc.h
+    cudaPackages.cuda_profiler_api # cudaProfiler.h
+  ];
+
+  preBuild = ''
+    export CUDA_PYTHON_PARALLEL_LEVEL=$NIX_BUILD_CORES
+  '';
+
+  dependencies = [
+    cuda-pathfinder
+    numpy
+  ];
+
+  pythonImportsCheck = [ "cuda.core" ];
+
+  preCheck = ''
+    rm -rf cuda/core
+  '';
+
+  nativeCheckInputs = [
+    cffi
+    cloudpickle
+    psutil
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Fail inside the sandbox:
+    #   cuda.bindings.nvml.UnknownError: Unknown Error
+    #   hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
+    "test_affinity"
+    "test_device_cpu_affinity"
+    "test_device_pci_bus_id"
+    "test_device_pci_info"
+    "test_to_cuda_device"
+    "test_to_system_device"
+  ];
+
+  disabledTestPaths = [
+    # AssertionError (tries to run an external python process that imports `cuda`)
+    # ModuleNotFoundError: No module named 'cuda'
+    "tests/test_rlcompleter_patch.py"
+  ];
+
+  # Tests require a GPU
+  doCheck = false;
+
+  passthru.gpuCheck = cuda-core.overridePythonAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    doCheck = true;
+  };
+
+  meta = {
+    description = "Pythonic interface to the CUDA runtime";
+    homepage = "https://nvidia.github.io/cuda-python/cuda-core/latest";
+    downloadPage = "https://github.com/NVIDIA/cuda-python/tree/main/cuda_core";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+    ];
+    broken = !cudaSupport;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07ba15628bb2..1ff8bb1f9ed9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3526,6 +3526,8 @@ self: super: with self; {
 
   cuda-bindings = callPackage ../development/python-modules/cuda-bindings { };
 
+  cuda-core = callPackage ../development/python-modules/cuda-core { };
+
   cuda-pathfinder = callPackage ../development/python-modules/cuda-pathfinder { };
 
   cuda-tile = callPackage ../development/python-modules/cuda-tile { };
