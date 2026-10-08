From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.cuda-tile: load libcuda from the driver path
Date: Thu, 08 Oct 2026 23:18:06 +0000
Message-ID: <571916.patch.b55f3d9f8940@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916/commits/b55f3d9f8940e66b086d700cd1af89791170d994
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuTile loads `libcuda.so.1` by name, which the dynamic loader doesn't find
outside of FHS dirs:

    OSError: libcuda.so.1: cannot open shared object file: No such file or directory

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/cuda-tile/default.nix         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index b18749cd634a..7e4baa83da35 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  addDriverRunpath,
   config,
   buildPythonPackage,
   fetchFromGitHub,
@@ -31,6 +32,14 @@
   cuda-tile,
 }:
 let
+  libCudaDir =
+    # `cuda_compat` provides a newer `libcuda.so` in its `compat` directory
+    if (cudaPackages.cuda_compat.meta.available or false) then
+      "${cudaPackages.cuda_compat}/compat"
+    # Else: the host driver library
+    else
+      "${addDriverRunpath.driverLink}/lib";
+
   # https://github.com/NVIDIA/cutile-python/blob/v1.4.0/cmake/FetchXLAHeaders.cmake#L5-L6
   xla = fetchFromGitHub {
     owner = "openxla";
@@ -78,6 +87,13 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   + ''
     echo "${finalAttrs.version}" >src/cuda/tile/VERSION
   ''
+  # `libcuda.so.1` is loaded by name, which the dynamic loader doesn't find outside of FHS dirs
+  + ''
+    substituteInPlace src/cuda/tile/_load_libcuda.py \
+      --replace-fail \
+        '_dll = CDLL("libcuda.so.1")' \
+        '_dll = CDLL("${libCudaDir}/libcuda.so.1")'
+  ''
   # Use tileiras from Nixpkgs instead of searching for it in /usr/local/cuda*, which is the last place cuTile looks
   # (after the nvidia-cuda-tileiras Python package, PATH, and $CUDA_HOME/bin).
   + lib.optionalString cudaPackages.cuda_tileiras.meta.available ''
