From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.cuda-tile: init at 1.4.0
Date: Mon, 01 Jun 2026 11:15:40 +0000
Message-ID: <526703.patch.bc45cdf30464@nixpkgs.nixlore.dev>
In-Reply-To: <526703@nixpkgs.nixlore.dev>
References: <526703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526703/commits/bc45cdf304648825a9f0416419de7d336cd2d79e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-tile/default.nix      | 103 ++++++++++++++++++
 .../python-modules/cuda-tile/link-libc.patch  |  11 ++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 116 insertions(+)
 create mode 100644 pkgs/development/python-modules/cuda-tile/default.nix
 create mode 100644 pkgs/development/python-modules/cuda-tile/link-libc.patch

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
new file mode 100644
index 000000000000..8864f17ae30f
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+
+  # nativeBuildInputs
+  cmake,
+  cudaPackages,
+
+  # buildInputs
+  dlpack,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+  torch,
+}:
+let
+  # https://github.com/NVIDIA/cutile-python/blob/v1.4.0/cmake/FetchXLAHeaders.cmake#L5-L6
+  xla = fetchFromGitHub {
+    owner = "openxla";
+    repo = "xla";
+    rev = "b6f37ab7767f428fd6f993de5e211643d47d4deb";
+    hash = "sha256-U4e3k4nm9gB1x5hahXwycWSryBQuxIPmOzVf6kuahY0=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "cuda-tile";
+  version = "1.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutile-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R5V69nJLQ3/1995ezH1/WuueA6cm1vhKZdOECqbwPbU=";
+  };
+
+  patches = [
+    ./link-libc.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools==80.10.2"' '"setuptools"'
+
+    rm cmake/FindCUDAToolkit.cmake
+    echo "${finalAttrs.version}" >src/cuda/tile/VERSION
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    cudaPackages.cuda_cudart # cuda.h
+  ];
+
+  pythonImportsCheck = [ "cuda.tile" ];
+
+  # libcuda.so.1
+  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    torch
+  ];
+
+  env = {
+    CUDA_TILE_CMAKE_DLPACK_PATH = dlpack;
+    CUDA_TILE_CMAKE_XLA_PATH = xla;
+  };
+
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    doCheck = true;
+  };
+
+  meta = {
+    description = "CUDA Tile Compiler";
+    homepage = "https://docs.nvidia.com/cuda/cutile-python/";
+    downloadPage = "https://github.com/NVIDIA/cutile-python/tags";
+    changelog = "https://docs.nvidia.com/cuda/cutile-python/generated/release_notes.html";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/development/python-modules/cuda-tile/link-libc.patch b/pkgs/development/python-modules/cuda-tile/link-libc.patch
new file mode 100644
index 000000000000..1b90308e008c
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-tile/link-libc.patch
@@ -0,0 +1,11 @@
+--- a/cext/CMakeLists.txt
++++ b/cext/CMakeLists.txt
+@@ -92,7 +92,7 @@
+ endif()
+ 
+ add_library(_cext_shared SHARED module.cpp)
+-target_link_libraries(_cext_shared _cext_static ${Python_LIBRARIES} ${asan_library})
++target_link_libraries(_cext_shared _cext_static ${Python_LIBRARIES} ${asan_library} c)
+ target_compile_options(_cext_shared PUBLIC ${cext_compile_flags} ${nostdlib_flags})
+ target_include_directories(_cext_shared PRIVATE ${cext_include_dirs})
+ target_link_options(_cext_shared PUBLIC ${cext_link_flags} ${nostdlib_flags} -Wl,--no-undefined)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f166896e237..6f49bc2055e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3438,6 +3438,8 @@ self: super: with self; {
 
   cuda-pathfinder = callPackage ../development/python-modules/cuda-pathfinder { };
 
+  cuda-tile = callPackage ../development/python-modules/cuda-tile { };
+
   cupy = callPackage ../development/python-modules/cupy { };
 
   curated-tokenizers = callPackage ../development/python-modules/curated-tokenizers { };
