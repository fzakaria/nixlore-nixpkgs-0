From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.sgl-deep-gemm: init at 0.1.1
Date: Mon, 02 Nov 2026 02:35:49 +0000
Message-ID: <582056.patch.8a5d0fc85a92@nixpkgs.nixlore.dev>
In-Reply-To: <582056@nixpkgs.nixlore.dev>
References: <582056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582056/commits/8a5d0fc85a92b487efc255607027c29039271835
X-GitHub-Login: kaashmonee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a7c0dfa4ebbfb07bca445ceb0e7ecb2445401e9)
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
index fcdcc56c2f4c..58a092e9fc6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19120,6 +19120,8 @@ self: super: with self; {
 
   sfrbox-api = callPackage ../development/python-modules/sfrbox-api { };
 
+  sgl-deep-gemm = callPackage ../development/python-modules/sgl-deep-gemm { };
+
   sgmllib3k = callPackage ../development/python-modules/sgmllib3k { };
 
   sgp4 = callPackage ../development/python-modules/sgp4 { };
