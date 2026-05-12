From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-cutlass: init at 4.2.0
Date: Tue, 12 May 2026 23:07:09 +0000
Message-ID: <519579.patch.13f51205fbf6@nixpkgs.nixlore.dev>
In-Reply-To: <519579@nixpkgs.nixlore.dev>
References: <519579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519579/commits/13f51205fbf6a6a7a0e44243f0e1bd48dc2313c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvidia-cutlass/default.nix | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-cutlass/default.nix

diff --git a/pkgs/development/python-modules/nvidia-cutlass/default.nix b/pkgs/development/python-modules/nvidia-cutlass/default.nix
new file mode 100644
index 000000000000..9bb17e3cf1a0
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cuda-bindings,
+  cuda-pathfinder,
+  networkx,
+  numpy,
+  pydot,
+  scipy,
+  treelib,
+
+  # tests
+  pytestCheckHook,
+  torch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nvidia-cutlass";
+  version = "4.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutlass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XicHeV9ni9bSOWcUJM8HrCuz61mVK1EdZ9uxNvgWmvk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRemoveDeps = [
+    # Replaced with the cuda-python sub-packages we actually need
+    "cuda-python"
+  ];
+  dependencies = [
+    cuda-bindings
+    cuda-pathfinder
+    networkx
+    numpy
+    pydot
+    scipy
+    treelib
+  ];
+
+  pythonImportsCheck = [
+    "cutlass_cppgen"
+    "cutlass_library"
+    "pycute"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    torch
+  ];
+
+  enabledTestPaths = [
+    "test"
+  ];
+
+  meta = {
+    description = "Python bindings for NVIDIA's CUTLASS library";
+    homepage = "https://github.com/NVIDIA/cutlass";
+    changelog = "https://github.com/NVIDIA/cutlass/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 358f80d4d22b..42a685da2094 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11437,6 +11437,8 @@ self: super: with self; {
 
   nvdlib = callPackage ../development/python-modules/nvdlib { };
 
+  nvidia-cutlass = callPackage ../development/python-modules/nvidia-cutlass { };
+
   nvidia-dlprof-pytorch-nvtx =
     callPackage ../development/python-modules/nvidia-dlprof-pytorch-nvtx
       { };
