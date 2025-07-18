From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-scatter: init at 2.1.2
Date: Fri, 18 Jul 2025 13:24:02 +0000
Message-ID: <426378.patch.ec7a75b42834@nixpkgs.nixlore.dev>
In-Reply-To: <426378@nixpkgs.nixlore.dev>
References: <426378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426378/commits/ec7a75b4283471b7c1d4ed5fc4beb49cb2baa0e6
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytorch-scatter/default.nix               | 97 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-scatter/default.nix

diff --git a/pkgs/development/python-modules/pytorch-scatter/default.nix b/pkgs/development/python-modules/pytorch-scatter/default.nix
new file mode 100644
index 000000000000..a6c147584a01
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-scatter/default.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  autoAddDriverRunpath,
+  which,
+  wheel,
+  packaging,
+  pytestCheckHook,
+  setuptools,
+
+  pybind11,
+  torch,
+
+  cudaPackages ? { },
+}:
+
+let
+  inherit (torch) cudaCapabilities cudaSupport;
+
+  cudaLibs = [
+    cudaPackages.cuda_cccl
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
+    cudaPackages.libcusparse
+    cudaPackages.libcublas
+    cudaPackages.libcusolver
+  ];
+
+  cudaIncludes = lib.concatMapStringsSep " " (l: "-I${lib.getInclude l}/include") cudaLibs;
+  cudaLibDirs = lib.concatMapStringsSep " " (l: "-L${lib.getLib l}/lib") cudaLibs;
+in
+buildPythonPackage rec {
+  pname = "pytorch_scatter";
+  version = "2.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_scatter";
+    tag = version;
+    hash = "sha256-dmJrsWoFsqFlrgfbFHeD5f//qUg0elmksIZG8vXXShc=";
+  };
+
+  preConfigure = ''
+    export NVCC_THREADS="$NIX_BUILD_CORES"
+    export MAX_JOBS="$NIX_BUILD_CORES"
+  '';
+
+  preBuild = lib.optionalString cudaSupport ''
+    export FORCE_CUDA=1
+    export NVCC_FLAGS="${cudaIncludes} ${cudaLibDirs}"
+    export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
+    export CUDA_VERSION=${cudaPackages.cudaMajorMinorVersion}
+    export CC=${cudaPackages.backendStdenv.cc}/bin/cc
+    export CXX=${cudaPackages.backendStdenv.cc}/bin/c++
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    packaging
+    torch
+    wheel
+    which
+  ]
+  ++ lib.optionals cudaSupport (
+    [
+      autoAddDriverRunpath
+    ]
+    ++ cudaLibs
+  );
+
+  buildInputs = [
+    pybind11
+  ]
+  ++ lib.optionals cudaSupport cudaLibs;
+
+  dependencies = [ torch ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    # Ensure tests import the installed module, not the source subdir
+    rm -rf torch_scatter
+  '';
+
+  pythonImportsCheck = [ "torch_scatter" ];
+
+  meta = {
+    description = "Small extension library of highly optimized sparse update (scatter and segment) operations for use in PyTorch";
+    homepage = "https://github.com/rusty1s/pytorch_scatter";
+    changelog = "https://github.com/rusty1s/pytorch_scatter/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5655cb7d68b2..849b15a176b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15306,6 +15306,8 @@ self: super: with self; {
 
   pytorch-pfn-extras = callPackage ../development/python-modules/pytorch-pfn-extras { };
 
+  pytorch-scatter = callPackage ../development/python-modules/pytorch-scatter { };
+
   pytorch-tabnet = callPackage ../development/python-modules/pytorch-tabnet { };
 
   pytorch3d = callPackage ../development/python-modules/pytorch3d { };
