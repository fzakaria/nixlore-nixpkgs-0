From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvmath-python: use the default cudaPackages
Date: Sun, 18 Oct 2026 07:50:56 +0000
Message-ID: <575518.patch.1dd993dbcbb3@nixpkgs.nixlore.dev>
In-Reply-To: <575518@nixpkgs.nixlore.dev>
References: <575518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575518/commits/1dd993dbcbb308fa1f19d9740ee111f17111185e
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvmath-python` pinned `cudaPackages_13_1` because it needs CUDA >= 13.1, but < 14. CUDA 13.0 and 13.1 cannot target Jetson Orin, so `cudaCapabilities = [ "8.7" ]` throws and aborts the nixpkgs CI evaluation.

Now it uses the default package set and marks the package broken outside the support range, just like `cupti-python`.

Assisted-By: Claude Opus 5.5
---
 .../python-modules/nvmath-python/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
index 86176121cc59..a2250626bb34 100644
--- a/pkgs/development/python-modules/nvmath-python/default.nix
+++ b/pkgs/development/python-modules/nvmath-python/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   # build-system
-  cudaPackages_13_1,
+  cudaPackages,
   cython,
   setuptools,
   tomli,
@@ -19,7 +19,7 @@
   cudaSupport ? config.cudaSupport,
 }:
 
-buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (finalAttrs: {
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "nvmath-python";
   version = "1.0.0";
   pyproject = true;
@@ -55,11 +55,11 @@ buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (final
   ];
 
   nativeBuildInputs = [
-    cudaPackages_13_1.cuda_nvcc
+    cudaPackages.cuda_nvcc
   ];
 
   buildInputs = [
-    cudaPackages_13_1.cuda_cudart
+    cudaPackages.cuda_cudart
   ];
 
   pythonImportsCheck = [
@@ -75,6 +75,6 @@ buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (final
       cuda
       ngi
     ];
-    broken = !cudaSupport;
+    broken = !cudaSupport || cudaPackages.cudaOlder "13.1" || cudaPackages.cudaAtLeast "14";
   };
 })
