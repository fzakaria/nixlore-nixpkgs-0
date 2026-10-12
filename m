From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages.nvpl_*: point CMake configs at the include and lib outputs
Date: Mon, 12 Oct 2026 04:46:54 +0000
Message-ID: <573071.patch.5036c6861550@nixpkgs.nixlore.dev>
In-Reply-To: <573071@nixpkgs.nixlore.dev>
References: <573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573071/commits/5036c68615503819b7d0b4766dc7e907356ce667
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVPL's CMake config files locate their headers and libraries with
find_path(... PATHS <search prefix> NO_DEFAULT_PATH), where the search
prefix is computed relative to the config file's own directory. Since
the configs live in the dev output and the headers and libraries in the
include and lib outputs, find_package(nvpl_*) always fails.

Set the search prefix to the include and lib outputs instead, as
libcudss does.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../cuda-modules/packages/nvpl_blas.nix            | 14 ++++++++++++++
 .../development/cuda-modules/packages/nvpl_fft.nix | 14 ++++++++++++++
 .../cuda-modules/packages/nvpl_lapack.nix          | 14 ++++++++++++++
 .../cuda-modules/packages/nvpl_rand.nix            | 14 ++++++++++++++
 .../cuda-modules/packages/nvpl_scalapack.nix       | 14 ++++++++++++++
 .../cuda-modules/packages/nvpl_sparse.nix          | 14 ++++++++++++++
 .../cuda-modules/packages/nvpl_tensor.nix          | 14 ++++++++++++++
 7 files changed, 98 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/nvpl_blas.nix b/pkgs/development/cuda-modules/packages/nvpl_blas.nix
index 114bb9a436f8..be14c139b26d 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_blas.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_blas.nix
@@ -10,6 +10,20 @@ buildRedist {
     "lib"
   ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_blas" >/dev/null
+
+    nixLog "patching $PWD/nvpl_blas-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_blas-config.cmake" \
+      --replace-fail \
+        'get_filename_component(_nvpl_blas_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(_nvpl_blas_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Part of NVIDIA Performance Libraries that provides standard Fortran 77 BLAS APIs as well as C (CBLAS)";
     homepage = "https://developer.nvidia.com/nvpl";
diff --git a/pkgs/development/cuda-modules/packages/nvpl_fft.nix b/pkgs/development/cuda-modules/packages/nvpl_fft.nix
index 624eac9d7724..4a5209d111a8 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_fft.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_fft.nix
@@ -10,6 +10,20 @@ buildRedist {
     "lib"
   ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_fft" >/dev/null
+
+    nixLog "patching $PWD/nvpl_fft-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_fft-config.cmake" \
+      --replace-fail \
+        'get_filename_component(_nvpl_fft_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(_nvpl_fft_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Perform Fast Fourier Transform (FFT) calculations on ARM CPUs";
     homepage = "https://developer.nvidia.com/nvpl";
diff --git a/pkgs/development/cuda-modules/packages/nvpl_lapack.nix b/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
index f51a3c01632a..a1b59eb39fa6 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_lapack.nix
@@ -12,6 +12,20 @@ buildRedist {
 
   buildInputs = [ nvpl_blas ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_lapack" >/dev/null
+
+    nixLog "patching $PWD/nvpl_lapack-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_lapack-config.cmake" \
+      --replace-fail \
+        'get_filename_component(_nvpl_lapack_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(_nvpl_lapack_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Part of NVIDIA Performance Libraries that provides standard Fortran 90 LAPACK and LAPACKE APIs";
     homepage = "https://developer.nvidia.com/nvpl";
diff --git a/pkgs/development/cuda-modules/packages/nvpl_rand.nix b/pkgs/development/cuda-modules/packages/nvpl_rand.nix
index 5a5e93f07343..f8f443cc6b8f 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_rand.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_rand.nix
@@ -10,6 +10,20 @@ buildRedist {
     "lib"
   ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_rand" >/dev/null
+
+    nixLog "patching $PWD/nvpl_rand-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_rand-config.cmake" \
+      --replace-fail \
+        'get_filename_component(nvpl_rand_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(nvpl_rand_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Collection of efficient pseudorandom and quasirandom number generators for ARM CPUs";
     homepage = "https://developer.nvidia.com/nvpl";
diff --git a/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix b/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix
index ba9aa0719e4e..2048b11c4b48 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_scalapack.nix
@@ -10,6 +10,20 @@ buildRedist {
     "lib"
   ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_scalapack" >/dev/null
+
+    nixLog "patching $PWD/nvpl_scalapack-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_scalapack-config.cmake" \
+      --replace-fail \
+        'get_filename_component(_nvpl_scalapack_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(_nvpl_scalapack_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Provides an optimized implementation of ScaLAPACK for distributed-memory architectures";
     homepage = "https://developer.nvidia.com/nvpl";
diff --git a/pkgs/development/cuda-modules/packages/nvpl_sparse.nix b/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
index 007b14447dc4..de4fb6e9e802 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
@@ -10,6 +10,20 @@ buildRedist {
     "lib"
   ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_sparse" >/dev/null
+
+    nixLog "patching $PWD/nvpl_sparse-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_sparse-config.cmake" \
+      --replace-fail \
+        'get_filename_component(_nvpl_sparse_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(_nvpl_sparse_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Provides a set of CPU-accelerated basic linear algebra subroutines used for handling sparse matrices";
     homepage = "https://developer.nvidia.com/nvpl";
diff --git a/pkgs/development/cuda-modules/packages/nvpl_tensor.nix b/pkgs/development/cuda-modules/packages/nvpl_tensor.nix
index e5ed3fb52144..5d203e544a67 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_tensor.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_tensor.nix
@@ -12,6 +12,20 @@ buildRedist {
 
   buildInputs = [ nvpl_blas ];
 
+  # The CMake config finds headers and libraries with find_path(... NO_DEFAULT_PATH) relative to the config file itself,
+  # which lives in a different output; point the search prefix at the include and lib outputs instead.
+  postFixup = ''
+    pushd "''${!outputDev:?}/lib/cmake/nvpl_tensor" >/dev/null
+
+    nixLog "patching $PWD/nvpl_tensor-config.cmake to fix the search prefix"
+    substituteInPlace "$PWD/nvpl_tensor-config.cmake" \
+      --replace-fail \
+        'get_filename_component(_nvpl_tensor_search_prefix "''${CMAKE_CURRENT_LIST_DIR}/../../" ABSOLUTE)' \
+        "set(_nvpl_tensor_search_prefix \"''${!outputInclude:?}/include;''${!outputLib:?}\")"
+
+    popd >/dev/null
+  '';
+
   meta = {
     description = "Part of NVIDIA Performance Libraries that provides tensor primitives";
     homepage = "https://developer.nvidia.com/nvpl";
