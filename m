From: "Povl Filip Sonne-Frederiksen" <22501790+pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorch: init at 2.9.0
Date: Wed, 29 Oct 2025 10:02:33 +0000
Message-ID: <456693.patch.213364cce46f@nixpkgs.nixlore.dev>
In-Reply-To: <456693@nixpkgs.nixlore.dev>
References: <456693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456693/commits/213364cce46fdbfbc30984f34e4db34afeade0d1
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Povl Filip Sonne-Frederiksen <22501790+pfmephisto@users.noreply.github.com>
---
 .../li/libtorch/disable-cmake-mkl-rpath.patch |  17 ++
 pkgs/by-name/li/libtorch/package.nix          | 154 ++++++++++++++++++
 2 files changed, 171 insertions(+)
 create mode 100644 pkgs/by-name/li/libtorch/disable-cmake-mkl-rpath.patch
 create mode 100644 pkgs/by-name/li/libtorch/package.nix

diff --git a/pkgs/by-name/li/libtorch/disable-cmake-mkl-rpath.patch b/pkgs/by-name/li/libtorch/disable-cmake-mkl-rpath.patch
new file mode 100644
index 000000000000..bbb1bc2e5b9f
--- /dev/null
+++ b/pkgs/by-name/li/libtorch/disable-cmake-mkl-rpath.patch
@@ -0,0 +1,17 @@
+diff --git a/cmake/public/mkl.cmake b/cmake/public/mkl.cmake
+index 2f6d1fd905..f30464be07 100644
+--- a/cmake/public/mkl.cmake
++++ b/cmake/public/mkl.cmake
+@@ -16,12 +16,6 @@ foreach(MKL_LIB IN LISTS MKL_LIBRARIES)
+   endif()
+ endforeach()
+ 
+-# TODO: This is a hack, it will not pick up architecture dependent
+-# MKL libraries correctly; see https://github.com/pytorch/pytorch/issues/73008
+-set_property(
+-  TARGET caffe2::mkl PROPERTY INTERFACE_LINK_DIRECTORIES
+-  ${MKL_ROOT}/lib ${MKL_ROOT}/lib/intel64 ${MKL_ROOT}/lib/intel64_win ${MKL_ROOT}/lib/win-x64)
+-
+ if(UNIX)
+   if(USE_STATIC_MKL)
+     foreach(MKL_LIB_PATH IN LISTS MKL_LIBRARIES)
diff --git a/pkgs/by-name/li/libtorch/package.nix b/pkgs/by-name/li/libtorch/package.nix
new file mode 100644
index 000000000000..7cc0f94e03b5
--- /dev/null
+++ b/pkgs/by-name/li/libtorch/package.nix
@@ -0,0 +1,154 @@
+{
+  stdenv,
+  config,
+  lib,
+  cmake,
+  eigen,
+  cpuinfo,
+  fp16,
+  zlib,
+  numactl,
+  mpich,
+  fmt,
+  openssl_oqs,
+  autoPatchelfHook,
+  removeReferencesTo,
+  opentelemetry-cpp,
+  gbenchmark,
+  python3,
+  python3Packages,
+  protobuf,
+  fetchFromGitHub,
+  cudaSupport ? config.cudaSupport,
+  rocmSupport ? config.rocmSupport,
+  cudaPackages,
+}:
+let
+
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  pythonEnv = python3.withPackages (ps: [
+    ps.pybind11
+    ps.setuptools
+
+    ps.six # dependency chain: NNPACK -> PeachPy -> six
+    ps.typing-extensions
+    ps.pyyaml
+  ]);
+  setBool = v: if v then "1" else "0";
+in
+effectiveStdenv.mkDerivation rec {
+  name = "libtorch";
+  version = "2.9.0";
+
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "pytorch";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-Jszhe67FteiSbkbUEjVIkWVUjUY8IS5qVHct4HvcfIg=";
+  };
+
+  patches = [
+    # The CMake install tries to add some hardcoded rpaths, incompatible
+    # with the Nix store, which fails. Simply remove this step to get
+    # rpaths that point to the Nix store.
+    ./disable-cmake-mkl-rpath.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    autoPatchelfHook
+    removeReferencesTo
+  ];
+  buildInputs = [
+    eigen
+    cpuinfo
+    fp16
+    zlib
+    numactl
+    fmt
+    mpich
+    openssl_oqs
+    opentelemetry-cpp
+    gbenchmark
+    protobuf
+    pythonEnv
+  ]
+  ++ lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cudatoolkit
+      #cudaPackages.libcudss
+      nccl
+
+      cudnn
+      cuda_cccl # <thrust/*>
+      cuda_cudart # cuda_runtime.h and libraries
+      cuda_cupti # For kineto
+      cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too
+      cuda_nvml_dev # <nvml.h>
+      cuda_nvrtc
+      cuda_nvtx # -llibNVToolsExt
+      libcublas
+      libcufft
+      libcufile
+      libcurand
+      libcusolver
+      libcusparse
+      libcusparse_lt
+    ]
+  )
+  ++ lib.optionals rocmSupport [
+  ];
+
+  propagateBuildInputs = [
+    fmt
+    protobuf
+  ];
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  USE_MKLDNN = setBool true;
+  USE_MKLDNN_CBLAS = setBool true;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    # file RPATH_CHANGE could not write new RPATH
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+    (lib.cmakeBool "USE_CUDA" cudaSupport)
+    (lib.cmakeBool "DBUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "BUILD_PYTHON" false)
+    (lib.cmakeBool "USE_SYSTEM_CPUINFO" true)
+    (lib.cmakeBool "USE_SYSTEM_EIGEN_INSTALL" true)
+    (lib.cmakeBool "USE_SYSTEM_FP16" true)
+    (lib.cmakeBool "USE_SYSTEM_PYBIND11" true)
+    (lib.cmakeBool "BUILD_CUSTOM_PROTOBUF" false)
+    (lib.cmakeOptionType "path" "PYTHON_SIX_SOURCE_DIR"
+      "${python3Packages.six}/${python3.sitePackages}/six"
+    )
+    (lib.cmakeOptionType "path" "PYTHON_EXECUTABLE" "${pythonEnv}/bin/python3")
+  ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeBool "USE_SYSTEM_NCCL" true)
+  ]
+  ++ lib.optionals rocmSupport [
+  ];
+
+  meta = with lib; {
+    description = "C++ API of the PyTorch machine learning framework";
+    homepage = "https://pytorch.org/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
+    # https://docs.nvidia.com/cuda/eula/index.html
+    # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
+    license = licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pfmephisto
+      junjihashimoto
+    ];
+    platforms = [
+      #"aarch64-darwin"
+      "x86_64-linux"
+    ];
+  };
+}
