From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.sgl-deep-gemm: init at 0.1.1
Date: Thu, 28 May 2026 08:39:34 +0000
Message-ID: <525141.patch.6a7c0dfa4ebb@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/6a7c0dfa4ebbfb07bca445ceb0e7ecb2445401e9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sgl-deep-gemm/default.nix  | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/python-modules/sgl-deep-gemm/default.nix

diff --git a/pkgs/development/python-modules/sgl-deep-gemm/default.nix b/pkgs/development/python-modules/sgl-deep-gemm/default.nix
new file mode 100644
index 000000000000..1d10f1394868
--- /dev/null
+++ b/pkgs/development/python-modules/sgl-deep-gemm/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+
+  apache-tvm-ffi,
+  pybind11,
+  pytestCheckHook,
+  setuptools,
+  torch,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "sgl-deep-gemm";
+  version = "0.1.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sgl-project";
+    repo = "DeepGEMM";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OK6/0j7NmXbdr9RlSpsFlEZqVqYcQgmsmJzYJOvvLb0=";
+  };
+
+  # build_sgl_deep_gemm.sh
+  postPatch = ''
+    mkdir build
+
+    cp -r deep_gemm build/
+    cp -r sgl_deep_gemm/{LICENSE,README.md,pyproject.toml} build/
+    cp -r sgl_deep_gemm/__init__.py build/deep_gemm/
+
+    echo "${finalAttrs.version}" >build/deep_gemm/VERSION
+
+    awk "/PY/{p=0}p;/<<'PY'/{p=1}" build_sgl_deep_gemm.sh >build.py
+  '';
+
+  preBuild = ''
+    ROOT_DIR="$PWD" PKG_DIR="$PWD/build/deep_gemm" python3 -u build.py
+
+    cd build
+  '';
+
+  nativeBuildInputs = [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    cudaPackages.cuda_cudart # cuda.h
+    cudaPackages.cuda_nvrtc # nvrtc.h
+    cudaPackages.cutlass # cute/arch/mma_sm100_desc.hpp
+    cudaPackages.libcublas # cublas_v2.h
+    cudaPackages.libcusolver # cusolverDn.h
+    cudaPackages.libcusparse # cusparse.h
+    pybind11 # pybind11/pybind11.h
+  ];
+
+  build-system = [
+    apache-tvm-ffi
+    setuptools
+    torch
+  ];
+
+  dependencies = [
+    apache-tvm-ffi
+  ];
+
+  pythonRelaxDeps = [
+    "apache-tvm-ffi"
+  ];
+
+  pythonImportsCheck = [
+    "deep_gemm"
+  ];
+
+  # pythonImportsCheckPhase
+  env.CUDA_HOME = "${cudaPackages.cuda_nvcc}";
+
+  meta = {
+    description = "Unified, high-performance tensor core kernel library";
+    homepage = "https://github.com/sgl-project/DeepGEMM";
+    downloadPage = "https://github.com/sgl-project/DeepGEMM/tags";
+    license = with lib.licenses; [
+      asl20 # sgl_deep_gemm/LICENSE
+      mit # ICENSE
+    ];
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf4f140995a..f7b62617f6d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17859,6 +17859,8 @@ self: super: with self; {
 
   sfrbox-api = callPackage ../development/python-modules/sfrbox-api { };
 
+  sgl-deep-gemm = callPackage ../development/python-modules/sgl-deep-gemm { };
+
   sgmllib3k = callPackage ../development/python-modules/sgmllib3k { };
 
   sgp4 = callPackage ../development/python-modules/sgp4 { };
