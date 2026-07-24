From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] python3Packages.pycuda: select installed runtime compilation tools
Date: Fri, 24 Jul 2026 02:02:53 +0000
Message-ID: <545092.patch.8c15b9a86beb@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/8c15b9a86bebe182c7494b22f39ba7e690686290
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep BUILD extension tools separate from the HOST compiler embedded for runtime compilation, and use declared CUDA header and library outputs.

Assisted-by: Codex
---
 .../python-modules/pycuda/default.nix         | 59 +++++++-----------
 .../pycuda/dynamic-source-module-test.py      | 62 +++++++++++++++++++
 .../python-modules/pycuda/jit-test.nix        | 48 ++++++++++++++
 .../pycuda/runtime-compiler.patch             | 29 +++++++++
 4 files changed, 163 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/python-modules/pycuda/dynamic-source-module-test.py
 create mode 100644 pkgs/development/python-modules/pycuda/jit-test.nix
 create mode 100644 pkgs/development/python-modules/pycuda/runtime-compiler.patch

diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index 8c502acbbff6..877f5e398e3e 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -18,7 +18,6 @@
 let
   inherit (_cuda.lib) dropDots;
   inherit (cudaPackages)
-    backendStdenv
     cuda_cudart
     cccl
     cuda_crt
@@ -37,20 +36,11 @@ let
     teams
     ;
 
-  # Headers made available to kernels compiled at runtime by pycuda.compiler.
-  runtimeIncludeDirs = map (pkg: "${getInclude pkg}/include") (
-    [
-      cuda_nvcc
-      cuda_cudart
-      cccl
-      cuda_profiler_api
-      libcurand
-    ]
-    # On CUDA 13 and later, crt/host_config.h (included by cuda_runtime.h) is shipped in cuda_crt.
-    ++ optionals cuda_crt.meta.available [ cuda_crt ]
-  );
+  # Installed NVCC runs on HOST independently of the build compiler.
+  jitCompiler = cuda_nvcc.__spliced.hostHost or cuda_nvcc;
+
 in
-buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
+buildPythonPackage (finalAttrs: {
 
   pname = "pycuda";
   version = "2026.1";
@@ -69,31 +59,22 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    cuda_nvcc
+  nativeBuildInputs = [ ];
+
+  patches = [
+    ./runtime-compiler.patch
   ];
 
   prePatch = ''
-    nixLog "removing vendored boost source"
     rm -rf "$PWD/bpl-subset"
+  '';
 
-    nixLog "patching $PWD/pycuda/compiler.py::compile to fix CUDA include paths"
-    substituteInPlace "$PWD/pycuda/compiler.py" \
-      --replace-fail \
-        'include_dirs = [*include_dirs, _find_pycuda_include_path()]' \
-        'include_dirs = [*include_dirs, *${builtins.toJSON runtimeIncludeDirs}, _find_pycuda_include_path()]'
-
-    nixLog "patching $PWD/pycuda/compiler.py::compile to fix NVCC path"
-    substituteInPlace "$PWD/pycuda/compiler.py" \
-      --replace-fail \
-        'nvcc="nvcc"' \
-        'nvcc="${getBin cuda_nvcc}/bin/nvcc"'
-
-    nixLog "patching $PWD/pycuda/compiler.py::DynamicModule.__init__ to fix CUDA runtime library path"
-    substituteInPlace "$PWD/pycuda/compiler.py" \
-      --replace-fail \
-        'cuda_libdir=None,' \
-        'cuda_libdir="${getLib cuda_cudart}/lib",'
+  postPatch = ''
+    substituteInPlace pycuda/compiler.py \
+      --replace-fail 'nvcc="nvcc"' 'nvcc="${lib.getExe' (lib.getOutput jitCompiler.outputBin jitCompiler) "nvcc"}"' \
+      --replace-fail 'include_dirs = [*include_dirs, _find_pycuda_include_path()]' \
+        'include_dirs = [*include_dirs, _find_pycuda_include_path(), "${lib.getOutput libcurand.outputInclude libcurand}/include", "${lib.getOutput cuda_profiler_api.outputInclude cuda_profiler_api}/include"]' \
+      --replace-fail '@cudaLibraryDir@' '${lib.getOutput cuda_cudart.outputStatic cuda_cudart}/lib'
   '';
 
   dependencies = [
@@ -107,13 +88,15 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     boost
     cccl
     cuda_cudart
-    cuda_nvcc
     cuda_profiler_api
     libcurand
   ];
 
   configureScript = "./configure.py";
 
+  # This Python frontend does not accept Autoconf's --build and --host flags.
+  configurePlatforms = [ ];
+
   # configure.py doesn't support the installation directory arguments _multioutConfig sets.
   # The other argument provided by configurePhase, like --prefix, --enable-shared, and --disable-static are ignored.
   setOutputFlags = false;
@@ -215,6 +198,12 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
           "-k"
           "test_curand_wrappers"
         ];
+      }
+      // lib.optionalAttrs (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) {
+        jit = python.pkgs.callPackage ./jit-test.nix {
+          pycuda = finalAttrs.finalPackage;
+          inherit cudaPackages;
+        };
       };
   };
 
diff --git a/pkgs/development/python-modules/pycuda/dynamic-source-module-test.py b/pkgs/development/python-modules/pycuda/dynamic-source-module-test.py
new file mode 100644
index 000000000000..a06b16ca4e1f
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/dynamic-source-module-test.py
@@ -0,0 +1,62 @@
+"""Run with installed PyCUDA and a real driver: python this-file.py --arch sm_89.
+
+Use a clean environment with only Bash/coreutils on PATH to test installed NVCC
+and device-runtime defaults. PTX must target an architecture supported by both
+the selected toolkit and the runtime GPU; the driver links it for that GPU.
+"""
+
+import argparse
+
+import numpy as np
+import pycuda.compiler as compiler
+import pycuda.driver as cuda
+
+
+def main():
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument("--arch", required=True)
+    args = parser.parse_args()
+    cuda.init()
+    device = cuda.Device(0)
+    context = device.make_context()
+    try:
+        module = compiler.DynamicSourceModule(
+            r'''
+            #include <curand_kernel.h>
+            #include <cuda/std/type_traits>
+            static_assert(cuda::std::is_same<float, float>::value, "CCCL");
+            extern "C" __global__ void saxpy(int n, float a, const float *x, float *y) {
+                int i = blockIdx.x * blockDim.x + threadIdx.x;
+                if (i < n) y[i] = a * x[i] + y[i];
+            }
+            extern "C" __global__ void launch(int n, float a, const float *x,
+                                            float *y, int *status) {
+                if (blockIdx.x == 0 && threadIdx.x == 0) {
+                    saxpy<<<(n + 255) / 256, 256>>>(n, a, x, y);
+                    *status = (int) cudaGetLastError();
+                }
+            }
+            ''',
+            arch=args.arch, no_extern_c=True,
+        )
+        count = 4097
+        a = np.float32(1.75)
+        x = np.arange(count, dtype=np.float32) * np.float32(0.25)
+        y = np.arange(count, dtype=np.float32) * np.float32(0.125)
+        expected = a * x + y
+        status = np.array([-1], dtype=np.int32)
+        module.get_function("launch")(
+            np.int32(count), a, cuda.In(x), cuda.InOut(y), cuda.InOut(status),
+            block=(1, 1, 1), grid=(1, 1, 1),
+        )
+        context.synchronize()
+        assert status[0] == 0, status
+        np.testing.assert_array_equal(y, expected)
+        print(f"DynamicSourceModule child SAXPY passed: {device.name()}, {module.nvcc}, {module.libdir}")
+    finally:
+        context.pop()
+        context.detach()
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/python-modules/pycuda/jit-test.nix b/pkgs/development/python-modules/pycuda/jit-test.nix
new file mode 100644
index 000000000000..1f01b3060b0c
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/jit-test.nix
@@ -0,0 +1,48 @@
+{
+  bash,
+  coreutils,
+  cudaPackages,
+  lib,
+  pycuda,
+  python,
+  runCommand,
+}:
+let
+  pythonEnv = python.withPackages (_: [ pycuda ]);
+  arch = lib.replaceStrings [ "." ] [ "" ] (lib.head cudaPackages.cudaConfig.cudaCapabilities);
+in
+runCommand "${pycuda.name}-jit" { } ''
+  mkdir -p "$out"
+  # Loading PyCUDA's extension needs libcuda, but compiling with an explicit
+  # architecture does not need a GPU or a driver context. Use the SDK stub.
+  env -i HOME="$TMPDIR" TMPDIR="$TMPDIR" \
+    PATH=${
+      lib.makeBinPath [
+        coreutils
+        bash
+      ]
+    } \
+    LD_LIBRARY_PATH=${lib.getOutput cudaPackages.cuda_cudart.outputStubs cudaPackages.cuda_cudart}/lib/stubs \
+    ${pythonEnv.interpreter} - "$out" <<'PYTHON'
+  from pathlib import Path
+  import shutil
+  import sys
+  from pycuda.compiler import compile
+
+  assert shutil.which("nvcc") is None
+  source = """
+  #include <cudaProfiler.h>
+  #include <curand_kernel.h>
+  #include <cuda/std/type_traits>
+  extern "C" __global__ void saxpy(int n, float a, const float *x, float *y) {
+    int i = blockIdx.x * blockDim.x + threadIdx.x;
+    if (i < n) y[i] = a * x[i] + y[i];
+  }
+  """
+  for target in ("ptx", "cubin"):
+      data = compile(source, arch="sm_${arch}", target=target, no_extern_c=True)
+      assert data
+      Path(sys.argv[1], "saxpy." + target).write_bytes(data)
+  assert list(Path.home().glob(".cache/pycuda/compiler-cache-v1/*"))
+  PYTHON
+''
diff --git a/pkgs/development/python-modules/pycuda/runtime-compiler.patch b/pkgs/development/python-modules/pycuda/runtime-compiler.patch
new file mode 100644
index 000000000000..8998b55738af
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/runtime-compiler.patch
@@ -0,0 +1,29 @@
+From 1dce799f3207f71d280afdd8a6e0eade6130b660 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:49 -0700
+Subject: [PATCH] compiler: configure the static CUDA runtime library directory
+
+DynamicModule invokes the installed compiler at runtime. The CUDA
+static runtime need not share its installation prefix with NVCC;
+provide its library directory separately at package build time.
+
+Generated against PyCUDA 2026.1.
+---
+ pycuda/compiler.py | 4 +---
+ 1 file changed, 1 insertion(+), 3 deletions(-)
+
+diff --git a/pycuda/compiler.py b/pycuda/compiler.py
+index 5715462..df84a39 100644
+--- a/pycuda/compiler.py
++++ b/pycuda/compiler.py
+@@ -487,9 +487,7 @@ class DynamicModule(CudaModule):
+                 libdir = "/usr/lib/x86_64-linux-gnu"
+ 
+             if libdir is None:
+-                nvcc_path = _find_nvcc_on_path()
+-                if nvcc_path is not None:
+-                    libdir = join(os.path.dirname(nvcc_path), "..", "lib64")
++                libdir = "@cudaLibraryDir@"
+ 
+             libptn = "lib%s.a"
+         if libdir is None:
