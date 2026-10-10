From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-bindings: fix tests with cuda 13.4
Date: Sat, 10 Oct 2026 22:37:10 +0000
Message-ID: <572628.patch.e9cd6b8f03eb@nixpkgs.nixlore.dev>
In-Reply-To: <572628@nixpkgs.nixlore.dev>
References: <572628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572628/commits/e9cd6b8f03eb2f5f6ea1c8b4208b95d59fc701b2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-bindings/default.nix     | 16 +++++++++++-----
 .../patch-nvidia-libs-paths_13_4.patch           | 15 ++++++++++++---
 2 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index 1ad0600740ed..55e17e2cf7d7 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -138,11 +138,17 @@ buildPythonPackage (finalAttrs: {
 
     CUDA_HOME = symlinkJoin {
       name = "cuda-redist";
-      paths = with cudaPackages; [
-        (lib.getInclude cuda_cudart) # cuda_runtime.h
-        (lib.getInclude cuda_nvrtc) # nvrtc.h
-        (lib.getInclude cuda_profiler_api) # cudaProfiler.h, cuda_profiler_api.h
-      ];
+      paths =
+        with cudaPackages;
+        [
+          (lib.getInclude cuda_cudart) # cuda_runtime.h
+          (lib.getInclude cuda_nvrtc) # nvrtc.h
+          (lib.getInclude cuda_profiler_api) # cudaProfiler.h, cuda_profiler_api.h
+        ]
+        ++ lib.optionals finalAttrs.doInstallCheck [
+          # Examples (run by tests/test_examples.py) locate <cuda/std/version> via cuda.pathfinder
+          (lib.getInclude cccl)
+        ];
     };
   };
 
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
index 6beba770d85c..98f26a5fba8b 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
@@ -175,10 +175,10 @@ index 39329bc9b64..220577dbc4a 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
-index 1ae37127bd1..17e79e19041 100644
+index 1ae37127bd1..9d012257a2f 100644
 --- a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
-@@ -9,7 +9,7 @@ import os
+@@ -9,11 +9,16 @@ import os
  
  from libc.stdint cimport uintptr_t
  
@@ -187,7 +187,16 @@ index 1ae37127bd1..17e79e19041 100644
  cimport cuda.bindings._lib.dlfcn as dlfcn
  cimport cuda.bindings._internal.runtime_ptds as ptds
  cimport cython
-@@ -50,14 +50,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
+ 
++try:
++    CDLL("@libcuda@/lib/libcuda.so.1")
++except OSError:
++    pass
++
+ 
+ ###############################################################################
+ # Per-thread default stream dispatch
+@@ -50,14 +55,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
  cdef cudaError_t _getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
      # Load cudart dynamically to read its embedded version number.
      with gil:
