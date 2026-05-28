From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3Packages.tilelang: init at 0.1.10
Date: Thu, 28 May 2026 08:39:38 +0000
Message-ID: <525141.patch.b8e58af8bb1b@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/b8e58af8bb1be068aae157cad341f7278249a6f2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tilelang/build-system.patch               |  15 +++
 .../python-modules/tilelang/default.nix       | 122 ++++++++++++++++++
 .../tilelang/version-provider.patch           |  11 ++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 150 insertions(+)
 create mode 100644 pkgs/development/python-modules/tilelang/build-system.patch
 create mode 100644 pkgs/development/python-modules/tilelang/default.nix
 create mode 100644 pkgs/development/python-modules/tilelang/version-provider.patch

diff --git a/pkgs/development/python-modules/tilelang/build-system.patch b/pkgs/development/python-modules/tilelang/build-system.patch
new file mode 100644
index 000000000000..e3d9d5f9fad9
--- /dev/null
+++ b/pkgs/development/python-modules/tilelang/build-system.patch
@@ -0,0 +1,15 @@
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -76,10 +76,10 @@
+ requires = [
+     "cython>=3.1.0",
+     "scikit-build-core",
+-    "z3-solver>=4.13.0,<4.15.5",
++    # "z3-solver>=4.13.0,<4.15.5",
+     # Not for auditwheel, explicitly add patchelf for repairing libz3.so.
+     # See tvm's CMakeLists.txt for more information.
+-    "patchelf>=0.17.2; platform_system == 'Linux'",
++    # "patchelf>=0.17.2; platform_system == 'Linux'",
+     # Under PEP 517 build isolation on Windows, provide nvcc and CUDA headers so
+     # CMake's find_package(CUDAToolkit) succeeds without a host CUDA install.
+     "nvidia-cuda-nvcc>=13; platform_system == 'Windows'",
diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
new file mode 100644
index 000000000000..1dc02ff916ce
--- /dev/null
+++ b/pkgs/development/python-modules/tilelang/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  autoPatchelfHook,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+  python,
+  pythonOlder,
+  writableTmpDirAsHomeHook,
+
+  apache-tvm-ffi,
+  cloudpickle,
+  cmake,
+  cython,
+  matplotlib,
+  ml-dtypes,
+  ninja,
+  numpy,
+  psutil,
+  scikit-build-core,
+  torch,
+  torch-c-dlpack-ext,
+  tqdm,
+  typing-extensions,
+  z3-solver,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "tilelang";
+  version = "0.1.10";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tile-ai";
+    repo = "tilelang";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-ZxdmKyq21wMxXNbae/jiayPjZu48he0sutGIc06++lI=";
+  };
+
+  patches = [
+    ./build-system.patch
+    ./version-provider.patch
+  ];
+
+  build-system = [
+    cmake
+    cython
+    ninja
+    scikit-build-core
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvrtc # nvrtc.h
+    z3-solver.lib
+  ];
+
+  dontUseCmakeConfigure = true;
+  cmakeFlags = [
+    (lib.cmakeFeature "Z3_INCLUDE_DIR" "${z3-solver.dev}/include")
+  ];
+
+  dependencies = [
+    apache-tvm-ffi
+    cloudpickle
+    ml-dtypes
+    numpy
+    psutil
+    torch
+    tqdm
+    typing-extensions
+    z3-solver
+  ]
+  ++ z3-solver.requiredPythonModules
+  ++ (lib.optional (pythonOlder "3.14") torch-c-dlpack-ext);
+
+  optional-dependencies = {
+    vis = [
+      matplotlib
+    ];
+  };
+
+  # z3 does not provide a dist-info, so python-runtime-deps-check will fail
+  pythonRemoveDeps = [ "z3-solver" ];
+
+  extraAutoPatchelfLibs = [
+    # libtvm_ffi.so
+    "${apache-tvm-ffi}/${python.sitePackages}/tvm_ffi/lib"
+  ];
+
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "tilelang"
+  ];
+
+  # __main__.py: error: the following arguments are required: example_exe
+  # doCheck = false;
+
+  env.NO_VERSION_LABEL = true;
+
+  meta = {
+    description = "Tile level programming language to generate high performance code";
+    homepage = "https://tilelang.com/";
+    downloadPage = "https://github.com/tile-ai/tilelang/releases";
+    changelog = "https://github.com/tile-ai/tilelang/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20 # 3rdparty/tvm
+    ];
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/development/python-modules/tilelang/version-provider.patch b/pkgs/development/python-modules/tilelang/version-provider.patch
new file mode 100644
index 000000000000..ddde449ec041
--- /dev/null
+++ b/pkgs/development/python-modules/tilelang/version-provider.patch
@@ -0,0 +1,11 @@
+--- a/version_provider.py
++++ b/version_provider.py
+@@ -45,7 +45,7 @@
+     version = base_version
+ 
+     # generate git version for sdist
+-    get_git_commit_id()
++    # get_git_commit_id()
+ 
+     if not _read_cmake_bool(os.environ.get("NO_VERSION_LABEL")):
+         exts = []
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32649d0a8cf6..bfc4fee42275 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19660,6 +19660,8 @@ self: super: with self; {
 
   tiledb = callPackage ../development/python-modules/tiledb { inherit (pkgs) tiledb; };
 
+  tilelang = callPackage ../development/python-modules/tilelang { };
+
   tilequant = callPackage ../development/python-modules/tilequant { };
 
   tiler = callPackage ../development/python-modules/tiler { };
