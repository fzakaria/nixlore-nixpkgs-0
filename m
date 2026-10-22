From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch-tensorrt: init at 2.13.0
Date: Thu, 22 Oct 2026 06:14:27 +0000
Message-ID: <577199.patch.3c8f5219a7f0@nixpkgs.nixlore.dev>
In-Reply-To: <577199@nixpkgs.nixlore.dev>
References: <577199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577199/commits/3c8f5219a7f03ab95107ab405b5ccef00df677cf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/torch-tensorrt/default.nix | 153 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 155 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-tensorrt/default.nix

diff --git a/pkgs/development/python-modules/torch-tensorrt/default.nix b/pkgs/development/python-modules/torch-tensorrt/default.nix
new file mode 100644
index 000000000000..f70b9f7ca579
--- /dev/null
+++ b/pkgs/development/python-modules/torch-tensorrt/default.nix
@@ -0,0 +1,153 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  cudaPackages,
+
+  # build-system
+  pyyaml,
+  setuptools,
+
+  # dependencies
+  dllist,
+  filelock,
+  numpy,
+  packaging,
+  psutil,
+  tensorrt,
+  torch,
+  typing-extensions,
+
+  # optional-dependencies
+  cuda-core,
+
+  # tests
+  expecttest,
+  parameterized,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torch-tensorrt";
+  # Releases track PyTorch minor versions (each requires torch>=X.Y,<X.(Y+1)); keep this in step with torch.
+  version = "2.13.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "TensorRT";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZDfYZev9NdvWKmo76iUEKA8vmxJT6AmL8FklD3Hu2Tk=";
+  };
+
+  patches = [
+    # Don't query the CUDA device on import (`import torch_tensorrt` fails without a GPU, as in pythonImportsCheck)
+    # https://github.com/pytorch/TensorRT/pull/4504
+    (fetchpatch {
+      name = "fix-cpu-only-import.patch";
+      url = "https://github.com/pytorch/TensorRT/commit/1caa73d0748391700d53ef4c3c66d1a78650766f.patch";
+      hash = "sha256-wCv+xXjjohW/b2WciwWCJVOe9qkYB8icttxFDDKqOo4=";
+    })
+  ];
+
+  postPatch =
+    # cffi, ninja and pybind11 (pinned to 2.6.2) are only used to build the C++ extension, which isn't built here.
+    ''
+      sed -i -E '/^ *"(cffi|ninja|pybind11)[<>=]/d' pyproject.toml
+    ''
+    # The version of TensorRT recorded in torch_tensorrt._version, which is only used to find libnvinfer.so.<major> on
+    # the host when `import tensorrt` fails.
+    + ''
+      sed -i 's/^__tensorrt_version__: .*/__tensorrt_version__: "${tensorrt.version}"/' dev_dep_versions.yml
+    '';
+
+  env = {
+    # Build only the Python package: the dynamo and torch.compile frontends with the Python TensorRT runtime. The C++
+    # parts (libtorchtrt_runtime, used by the C++ runtime, and libtorchtrt, for the TorchScript frontend) need Bazel
+    # with dependencies fetched from the network, and the CMake build upstream ships is not maintained (it is missing
+    # sources Bazel builds). Without the C++ runtime, compiled modules use the Python runtime
+    # (`use_python_runtime=True`) and can't be serialized with TorchScript or torch.export's C++ ops, or run from C++;
+    # `ENABLED_FEATURES.torch_tensorrt_runtime` and `.torchscript_frontend` are False.
+    PYTHON_ONLY = "1";
+
+    # Use `version` rather than `<version.txt>.dev0+<git hash>`.
+    RELEASE = "1";
+    BUILD_VERSION = finalAttrs.version;
+
+    # The NGC container ("DLFW") build mode: torch and tensorrt are left out of the requirements, as they come from the
+    # environment. Otherwise setup.py pins them to the release's minor versions and adds the CUDA-specific
+    # tensorrt-cu1x(-bindings,-libs) wheels, which Nixpkgs' tensorrt doesn't provide as separate distributions.
+    CI_PIPELINE_ID = "nixpkgs";
+
+    # Recorded in torch_tensorrt.__cuda_version__ instead of the version in dev_dep_versions.yml.
+    CU_VERSION = "cu${lib.replaceStrings [ "." ] [ "" ] cudaPackages.cudaMajorMinorVersion}";
+  };
+
+  # setup.py imports torch.
+  build-system = [
+    packaging
+    pyyaml
+    setuptools
+    torch
+  ];
+
+  dependencies = [
+    dllist
+    filelock
+    numpy
+    packaging
+    psutil
+    tensorrt
+    torch
+    typing-extensions
+  ];
+
+  # Leaves out the executorch extra, which needs the C++ runtime.
+  optional-dependencies = {
+    # Upstream lists cuda-python; torch_tensorrt.kernels uses cuda.core.
+    kernels = [ cuda-core ];
+  };
+
+  pythonImportsCheck = [ "torch_tensorrt" ];
+
+  nativeCheckInputs = [
+    expecttest
+    parameterized
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    # Drop upstream's `-n auto` (pytest-xdist), which runs a process per core on one GPU.
+    "--override-ini=addopts="
+  ];
+
+  enabledTestPaths = [
+    "tests/py/dynamo/backend"
+    "tests/py/dynamo/runtime"
+  ];
+
+  # Tests need a GPU.
+  doCheck = false;
+
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    doInstallCheck = true;
+  };
+
+  meta = {
+    description = "PyTorch compiler for NVIDIA GPUs using TensorRT";
+    homepage = "https://docs.pytorch.org/TensorRT/";
+    downloadPage = "https://github.com/pytorch/TensorRT";
+    changelog = "https://github.com/pytorch/TensorRT/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    # Needs a CUDA build of torch, and a torch of the minor version the release is made for.
+    broken =
+      !torch.cudaSupport
+      || lib.versions.majorMinor torch.version != lib.versions.majorMinor finalAttrs.version;
+    maintainers = with lib.maintainers; [ connorbaker ];
+    teams = [ lib.teams.cuda ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f7442d7e2f4..7992f1195e28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21027,6 +21027,8 @@ self: super: with self; {
 
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
+  torch-tensorrt = callPackage ../development/python-modules/torch-tensorrt { };
+
   torchWithCuda = self.torch.override {
     triton = self.triton-cuda;
     cudaSupport = true;
