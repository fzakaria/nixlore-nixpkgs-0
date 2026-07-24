From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] python3Packages.pycuda: preserve managed memory and buffer contracts
Date: Fri, 24 Jul 2026 02:02:54 +0000
Message-ID: <545092.patch.df544e0f53e6@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/df544e0f53e621722471a4951d3a6cdbd144f104
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default managed arrays consistently to global attachment and validate cuRAND destination capacities without overflow. Preserve buffer ownership across exceptional paths.

Assisted-by: Codex
---
 .../pycuda/curand-buffer-test.nix             |  18 ++
 .../pycuda/curand-buffer-test.py              |  93 +++++++++++
 .../pycuda/curand-buffer-validation.patch     | 155 ++++++++++++++++++
 .../python-modules/pycuda/default.nix         |   6 +
 .../pycuda/managed-memory-defaults.patch      | 125 ++++++++++++++
 .../pycuda/managed-memory-test.py             |  62 +++++++
 6 files changed, 459 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycuda/curand-buffer-test.nix
 create mode 100644 pkgs/development/python-modules/pycuda/curand-buffer-test.py
 create mode 100644 pkgs/development/python-modules/pycuda/curand-buffer-validation.patch
 create mode 100644 pkgs/development/python-modules/pycuda/managed-memory-defaults.patch
 create mode 100644 pkgs/development/python-modules/pycuda/managed-memory-test.py

diff --git a/pkgs/development/python-modules/pycuda/curand-buffer-test.nix b/pkgs/development/python-modules/pycuda/curand-buffer-test.nix
new file mode 100644
index 000000000000..f17f094e2bf6
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/curand-buffer-test.nix
@@ -0,0 +1,18 @@
+{
+  cudaPackages,
+  lib,
+  pycuda,
+  python,
+  runCommand,
+}:
+let
+  pythonEnv = python.withPackages (_: [ pycuda ]);
+in
+runCommand "${pycuda.name}-curand-buffers" { } ''
+  # cuRAND's host tables need no GPU context. The stub only satisfies the
+  # installed PyCUDA extension's dependency on libcuda at import time.
+  env -i HOME="$TMPDIR" \
+    LD_LIBRARY_PATH=${lib.getOutput cudaPackages.cuda_cudart.outputStubs cudaPackages.cuda_cudart}/lib/stubs \
+    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 \
+    ${pythonEnv.interpreter} ${./curand-buffer-test.py} > "$out"
+''
diff --git a/pkgs/development/python-modules/pycuda/curand-buffer-test.py b/pkgs/development/python-modules/pycuda/curand-buffer-test.py
new file mode 100644
index 000000000000..b5aeac3b7903
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/curand-buffer-test.py
@@ -0,0 +1,93 @@
+"""Exercise the guarded cuRAND table bindings without a GPU context."""
+
+import argparse
+import importlib
+import json
+
+import numpy as np
+
+
+def main():
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument("--module", default="pycuda._driver")
+    args = parser.parse_args()
+    driver = importlib.import_module(args.module)
+    cases = []
+    for bits in (32, 64):
+        dtype = np.dtype(f"uint{bits}")
+        cases.append(
+            (f"scramble{bits}", getattr(driver, f"_get_scramble_constants{bits}"), dtype, 1)
+        )
+        for prefix in ("", "SCRAMBLED_"):
+            name = f"{prefix}VECTOR_{bits}"
+            direction = getattr(driver.direction_vector_set, name)
+            cases.append(
+                (
+                    name,
+                    lambda dst, count, direction=direction: driver._get_direction_vectors(
+                        direction, dst, count
+                    ),
+                    dtype,
+                    bits,
+                )
+            )
+
+    results = []
+    for name, fill, dtype, width in cases:
+        reference = np.empty((20000, width), dtype=dtype)
+        fill(reference, 20000)
+        for count in (0, 1, 17, 19999, 20000, 20001, 40003):
+            result = np.empty((count, width), dtype=dtype)
+            fill(result, count)
+            np.testing.assert_array_equal(result, reference[np.arange(count) % 20000])
+            results.append({"case": name, "count": count, "result": "table matches"})
+
+        oversized = np.full((3, width), 123, dtype=dtype)
+        fill(oversized, 1)
+        np.testing.assert_array_equal(oversized[:1], reference[:1])
+        assert np.all(oversized[1:] == 123)
+        results.append({"case": name, "result": "unused destination tail preserved"})
+
+        # These rejected-input controls must only run against the patched binding.
+        for count, capacity in ((-1, 1), (1, 0), (2, 1), (2147483647, 1)):
+            result = np.zeros((capacity, width), dtype=dtype)
+            before = result.tobytes()
+            try:
+                fill(result, count)
+            except ValueError as error:
+                assert "count" in str(error) and "buffer" in str(error)
+            else:
+                raise AssertionError(f"{name} accepted invalid count/capacity")
+            assert result.tobytes() == before
+            results.append({"case": name, "count": count, "capacity": capacity, "result": "rejected"})
+
+        for count in (1, 2):
+            raw = bytearray(width * dtype.itemsize)
+            try:
+                fill(raw, count)
+            except ValueError:
+                assert count == 2
+            else:
+                assert count == 1
+            # Resizing fails if a Py_buffer export was retained after the call.
+            raw.extend(b"x")
+            results.append({"case": name, "count": count, "result": "buffer released"})
+
+        # The buffer protocol still enforces writable, contiguous storage.
+        readonly = np.zeros((1, width), dtype=dtype)
+        readonly.flags.writeable = False
+        noncontiguous = np.zeros((4, width), dtype=dtype)[::2]
+        for label, result in (("readonly", readonly), ("noncontiguous", noncontiguous)):
+            try:
+                fill(result, 1)
+            except (ValueError, BufferError):
+                pass
+            else:
+                raise AssertionError(f"{name} accepted {label} buffer")
+            results.append({"case": name, "buffer": label, "result": "rejected"})
+
+    print(json.dumps({"curandVersion": list(driver.get_curand_version()), "checks": results}))
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/python-modules/pycuda/curand-buffer-validation.patch b/pkgs/development/python-modules/pycuda/curand-buffer-validation.patch
new file mode 100644
index 000000000000..01f940cc8cb7
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/curand-buffer-validation.patch
@@ -0,0 +1,155 @@
+From 712b2baf67ed233a5aed2944f583259e6dd25b62 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:49 -0700
+Subject: [PATCH] curand: validate table buffer capacities before copying
+
+Require writable contiguous buffers and bound the requested element
+count by their byte capacity before copying. Divide by element size
+to avoid multiplication overflow, and copy repeated 20000-entry tables
+in bounded chunks while keeping the buffer export alive through RAII.
+---
+ src/cpp/curand.hpp | 98 ++++++++++++++++++++++------------------------
+ 1 file changed, 46 insertions(+), 52 deletions(-)
+
+diff --git a/src/cpp/curand.hpp b/src/cpp/curand.hpp
+index b798a5e..9a5e522 100644
+--- a/src/cpp/curand.hpp
++++ b/src/cpp/curand.hpp
+@@ -43,41 +43,64 @@ namespace pycuda { namespace curandom {
+   }
+ 
+ #if CUDAPP_CUDA_VERSION >= 3020
+-  void py_curand_get_direction_vectors(
+-      curandDirectionVectorSet_t set, py::object dst, int count)
++  template <class T>
++  class curand_table_buffer
+   {
+-    int n = 0;
+-
+-    py_buffer_wrapper buf_wrapper;
+-    buf_wrapper.get(dst.ptr(), PyBUF_ANY_CONTIGUOUS | PyBUF_WRITABLE);
++    py_buffer_wrapper m_buffer;
++    int m_count;
++
++    public:
++      curand_table_buffer(py::object dst, int count) : m_count(count)
++      {
++        m_buffer.get(dst.ptr(), PyBUF_ANY_CONTIGUOUS | PyBUF_WRITABLE);
++        // Divide the byte capacity before comparing, avoiding count * sizeof(T)
++        // overflow. Direction-vector elements are themselves arrays.
++        if (count < 0 || count > m_buffer.m_buf.len
++            / static_cast<PYCUDA_BUFFER_SIZE_T>(sizeof(T)))
++        {
++          PyErr_SetString(PyExc_ValueError,
++              "count must be non-negative and fit in the destination buffer");
++          throw py::error_already_set();
++        }
++      }
+ 
+-    void *buf = buf_wrapper.m_buf.buf;
++      void copy(const T *table)
++      {
++        char *dst = static_cast<char *>(m_buffer.m_buf.buf);
++        int remaining = m_count;
++        // cuRAND supplies 20,000 dimensions. Preserve PyCUDA's existing
++        // repetition of that table when more entries are requested.
++        while (remaining > 0)
++        {
++          int entries = remaining > 20000 ? 20000 : remaining;
++          size_t bytes = entries * sizeof(T);
++          memcpy(dst, table, bytes);
++          dst += bytes;
++          remaining -= entries;
++        }
++      }
++  };
+ 
++  void py_curand_get_direction_vectors(
++      curandDirectionVectorSet_t set, py::object dst, int count)
++  {
+     if (CURAND_DIRECTION_VECTORS_32_JOEKUO6 == set
+ #if CUDAPP_CUDA_VERSION >= 4000
+       || CURAND_SCRAMBLED_DIRECTION_VECTORS_32_JOEKUO6 == set
+ #endif
+     ) {
++      curand_table_buffer<curandDirectionVectors32_t> buffer(dst, count);
+       curandDirectionVectors32_t *vectors;
+       CURAND_CALL_GUARDED(curandGetDirectionVectors32, (&vectors, set));
+-      while (count > 0) {
+-        int size = ((count > 20000) ? 20000 : count)*sizeof(curandDirectionVectors32_t);
+-        memcpy((unsigned int *)buf+n*20000*sizeof(curandDirectionVectors32_t)/sizeof(unsigned int), vectors, size);
+-	count -= size/sizeof(curandDirectionVectors32_t);
+-        n++;
+-      }
++      buffer.copy(vectors);
+     }
+ #if CUDAPP_CUDA_VERSION >= 4000
+     if (CURAND_DIRECTION_VECTORS_64_JOEKUO6 == set
+       || CURAND_SCRAMBLED_DIRECTION_VECTORS_64_JOEKUO6 == set) {
++      curand_table_buffer<curandDirectionVectors64_t> buffer(dst, count);
+       curandDirectionVectors64_t *vectors;
+       CURAND_CALL_GUARDED(curandGetDirectionVectors64, (&vectors, set));
+-      while (count > 0) {
+-        int size = ((count > 20000) ? 20000 : count)*sizeof(curandDirectionVectors64_t);
+-        memcpy((unsigned long long *)buf+n*20000*sizeof(curandDirectionVectors64_t)/sizeof(unsigned long long), vectors, size);
+-	count -= size/sizeof(curandDirectionVectors64_t);
+-        n++;
+-      }
++      buffer.copy(vectors);
+     }
+ #endif
+   }
+@@ -86,49 +109,20 @@ namespace pycuda { namespace curandom {
+ #if CUDAPP_CUDA_VERSION >= 4000
+   void py_curand_get_scramble_constants32(py::object dst, int count)
+   {
+-    int n = 0;
+-
+-    py_buffer_wrapper buf_wrapper;
+-    buf_wrapper.get(dst.ptr(), PyBUF_ANY_CONTIGUOUS | PyBUF_WRITABLE);
+-
+-    void *buf = buf_wrapper.m_buf.buf;
+-    PYCUDA_BUFFER_SIZE_T len = buf_wrapper.m_buf.len;
+-
++    curand_table_buffer<unsigned int> buffer(dst, count);
+     unsigned int *vectors;
+     CURAND_CALL_GUARDED(curandGetScrambleConstants32, (&vectors));
+-// Documentation does not mention number of dimensions
+-// Assuming the same as in getDirectionVectors*
+-    while (count > 0) {
+-      int size = ((count > 20000) ? 20000 : count)*sizeof(unsigned int);
+-      memcpy((unsigned int *)buf+n*20000, vectors, size);
+-      count -= size/sizeof(unsigned int);
+-      n++;
+-    }
++    buffer.copy(vectors);
+   }
+ 
+   void py_curand_get_scramble_constants64(py::object dst, int count)
+   {
+-    int n = 0;
+-
+-    py_buffer_wrapper buf_wrapper;
+-    buf_wrapper.get(dst.ptr(), PyBUF_ANY_CONTIGUOUS | PyBUF_WRITABLE);
+-
+-    void *buf = buf_wrapper.m_buf.buf;
+-    PYCUDA_BUFFER_SIZE_T len = buf_wrapper.m_buf.len;
+-
++    curand_table_buffer<unsigned long long> buffer(dst, count);
+     unsigned long long *vectors;
+     CURAND_CALL_GUARDED(curandGetScrambleConstants64, (&vectors));
+-// Documentation does not mention number of dimensions
+-// Assuming the same as in getDirectionVectors*
+-    while (count > 0) {
+-      int size = ((count > 20000) ? 20000 : count)*sizeof(unsigned long long);
+-      memcpy((unsigned long long *)buf+n*20000, vectors, size);
+-      count -= size/sizeof(unsigned long long);
+-      n++;
+-    }
++    buffer.copy(vectors);
+   }
+ #endif
+ } }
+ 
+ #endif
+-
diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index 877f5e398e3e..bb6780ed6f54 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -63,6 +63,8 @@ buildPythonPackage (finalAttrs: {
 
   patches = [
     ./runtime-compiler.patch
+    ./managed-memory-defaults.patch
+    ./curand-buffer-validation.patch
   ];
 
   prePatch = ''
@@ -200,6 +202,10 @@ buildPythonPackage (finalAttrs: {
         ];
       }
       // lib.optionalAttrs (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) {
+        curandBuffers = python.pkgs.callPackage ./curand-buffer-test.nix {
+          pycuda = finalAttrs.finalPackage;
+          inherit cudaPackages;
+        };
         jit = python.pkgs.callPackage ./jit-test.nix {
           pycuda = finalAttrs.finalPackage;
           inherit cudaPackages;
diff --git a/pkgs/development/python-modules/pycuda/managed-memory-defaults.patch b/pkgs/development/python-modules/pycuda/managed-memory-defaults.patch
new file mode 100644
index 000000000000..e378561a175c
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/managed-memory-defaults.patch
@@ -0,0 +1,125 @@
+From 0507b86ae5398e0f73143bc0c904ea3767dba9da Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:49 -0700
+Subject: [PATCH] driver: use a valid default for managed memory allocation
+
+cuMemAllocManaged requires an attachment flag; zero is not a valid
+default. Use CU_MEM_ATTACH_GLOBAL across the allocation APIs while
+preserving explicitly supplied flags and document that default.
+
+Related issue: https://github.com/inducer/pycuda/issues/222
+---
+ doc/driver.rst               | 11 ++++++-----
+ pycuda/driver.py             |  6 +++---
+ src/cpp/cuda.hpp             |  4 ++--
+ src/wrapper/wrap_cudadrv.cpp |  2 +-
+ 4 files changed, 12 insertions(+), 11 deletions(-)
+
+diff --git a/doc/driver.rst b/doc/driver.rst
+index d1fb596..b0a210d 100644
+--- a/doc/driver.rst
++++ b/doc/driver.rst
+@@ -1183,11 +1183,12 @@ to and from the device.
+ Managed Memory Allocation
+ ~~~~~~~~~~~~~~~~~~~~~~~~~
+ 
+-.. function:: managed_empty(shape, dtype, order="C", mem_flags=0)
++.. function:: managed_empty(shape, dtype, order="C", mem_flags=mem_attach_flags.GLOBAL)
+ 
+     Allocate a managed :class:`numpy.ndarray` of *shape*, *dtype* and *order*.
+ 
+-    *mem_flags* may be one of the values in :class:`mem_attach_flags`.
++    *mem_flags* must be :attr:`mem_attach_flags.GLOBAL` (the default) or
++    :attr:`mem_attach_flags.HOST`.
+ 
+     For the meaning of the other parameters, please refer to the :mod:`numpy`
+     documentation.
+@@ -1196,7 +1197,7 @@ Managed Memory Allocation
+ 
+     .. versionadded:: 2014.1
+ 
+-.. function:: managed_zeros(shape, dtype, order="C", mem_flags=0)
++.. function:: managed_zeros(shape, dtype, order="C", mem_flags=mem_attach_flags.GLOBAL)
+ 
+     Like :func:`managed_empty`, but initialized to zero.
+ 
+@@ -1204,13 +1205,13 @@ Managed Memory Allocation
+ 
+     .. versionadded:: 2014.1
+ 
+-.. function:: managed_empty_like(array, mem_flags=0)
++.. function:: managed_empty_like(array, mem_flags=mem_attach_flags.GLOBAL)
+ 
+     Only available on CUDA 6.0 and newer.
+ 
+     .. versionadded:: 2014.1
+ 
+-.. function:: managed_zeros_like(array, mem_flags=0)
++.. function:: managed_zeros_like(array, mem_flags=mem_attach_flags.GLOBAL)
+ 
+     Only available on CUDA 6.0 and newer.
+ 
+diff --git a/pycuda/driver.py b/pycuda/driver.py
+index 36a1c3f..1fcabf5 100644
+--- a/pycuda/driver.py
++++ b/pycuda/driver.py
+@@ -778,13 +778,13 @@ def aligned_zeros_like(array, alignment=4096):
+ # {{{ managed numpy arrays (CUDA Unified Memory)
+ 
+ 
+-def managed_zeros(shape, dtype, order="C", mem_flags=0):
++def managed_zeros(shape, dtype, order="C", mem_flags=mem_attach_flags.GLOBAL):
+     result = managed_empty(shape, dtype, order, mem_flags)
+     result.fill(0)
+     return result
+ 
+ 
+-def managed_empty_like(array, mem_flags=0):
++def managed_empty_like(array, mem_flags=mem_attach_flags.GLOBAL):
+     if array.flags.c_contiguous:
+         order = "C"
+     elif array.flags.f_contiguous:
+@@ -795,7 +795,7 @@ def managed_empty_like(array, mem_flags=0):
+     return managed_empty(array.shape, array.dtype, order, mem_flags)
+ 
+ 
+-def managed_zeros_like(array, mem_flags=0):
++def managed_zeros_like(array, mem_flags=mem_attach_flags.GLOBAL):
+     result = managed_empty_like(array, mem_flags)
+     result.fill(0)
+     return result
+diff --git a/src/cpp/cuda.hpp b/src/cpp/cuda.hpp
+index 685216d..b06c340 100644
+--- a/src/cpp/cuda.hpp
++++ b/src/cpp/cuda.hpp
+@@ -1889,7 +1889,7 @@ namespace pycuda
+   }
+ 
+ #if CUDAPP_CUDA_VERSION >= 6000
+-  inline CUdeviceptr mem_managed_alloc(size_t size, unsigned flags=0)
++  inline CUdeviceptr mem_managed_alloc(size_t size, unsigned flags=CU_MEM_ATTACH_GLOBAL)
+   {
+     CUdeviceptr m_data;
+     CUDAPP_CALL_GUARDED(cuMemAllocManaged, (&m_data, size, flags));
+@@ -2044,7 +2044,7 @@ namespace pycuda
+   struct managed_allocation : public device_allocation
+   {
+     public:
+-      managed_allocation(size_t bytesize, unsigned flags=0)
++      managed_allocation(size_t bytesize, unsigned flags=CU_MEM_ATTACH_GLOBAL)
+         : device_allocation(mem_managed_alloc(bytesize, flags))
+       { }
+ 
+diff --git a/src/wrapper/wrap_cudadrv.cpp b/src/wrapper/wrap_cudadrv.cpp
+index e881d68..00e331e 100644
+--- a/src/wrapper/wrap_cudadrv.cpp
++++ b/src/wrapper/wrap_cudadrv.cpp
+@@ -1455,7 +1455,7 @@ BOOST_PYTHON_MODULE(_driver)
+ #if CUDAPP_CUDA_VERSION >= 6000
+   py::def("managed_empty", numpy_empty<managed_allocation>,
+       (py::arg("shape"), py::arg("dtype"), py::arg("order")="C",
+-       py::arg("mem_flags")=0));
++       py::arg("mem_flags")=CU_MEM_ATTACH_GLOBAL));
+ #endif
+ 
+ #if CUDAPP_CUDA_VERSION >= 4000
diff --git a/pkgs/development/python-modules/pycuda/managed-memory-test.py b/pkgs/development/python-modules/pycuda/managed-memory-test.py
new file mode 100644
index 000000000000..ae6d78f30343
--- /dev/null
+++ b/pkgs/development/python-modules/pycuda/managed-memory-test.py
@@ -0,0 +1,62 @@
+"""Check managed allocation defaults and explicit flags on a real CUDA device."""
+import argparse
+import json
+
+import numpy as np
+import pycuda.autoinit
+import pycuda.driver as cuda
+from pycuda.compiler import SourceModule
+
+parser = argparse.ArgumentParser(description=__doc__)
+parser.add_argument("--arch", required=True)
+args = parser.parse_args()
+module = SourceModule(
+    """
+    __global__ void update(float *a, int n) {
+        int i = blockIdx.x * blockDim.x + threadIdx.x;
+        if (i < n) a[i] = 2*a[i] + 3;
+    }
+    """,
+    arch=args.arch,
+)
+update = module.get_function("update")
+results = []
+for name in ("managed_empty", "managed_zeros", "managed_empty_like", "managed_zeros_like"):
+    allocate = getattr(cuda, name)
+    for order in ("C", "F"):
+        template = np.empty((3, 5), dtype=np.float32, order=order)
+        positional = (template,) if name.endswith("_like") else ((3, 5), np.float32)
+        keywords = {} if name.endswith("_like") else {"order": order}
+        for mode in ("default", "GLOBAL", "HOST"):
+            flags = {} if mode == "default" else {"mem_flags": getattr(cuda.mem_attach_flags, mode)}
+            array = allocate(*positional, **keywords, **flags)
+            assert array.shape == template.shape
+            assert array.flags.c_contiguous if order == "C" else array.flags.f_contiguous
+            if "zeros" in name:
+                assert np.count_nonzero(array) == 0
+            flat = array.ravel(order=order)
+            flat[:] = np.arange(array.size, dtype=np.float32)
+            expected = flat.copy()
+            if mode != "HOST":
+                # Pass the managed array itself, without an In/Out copy helper.
+                update(array, np.int32(array.size), block=(32, 1, 1), grid=(1, 1))
+                cuda.Context.synchronize()
+                np.testing.assert_array_equal(flat, 2*expected + 3)
+            else:
+                # Explicit HOST association remains accepted without silently
+                # upgrading it to globally accessible device memory.
+                np.testing.assert_array_equal(flat, expected)
+            results.append({"api": name, "order": order, "flags": mode,
+                            "gpu_updated": mode != "HOST", "passed": True})
+            del flat, array
+        # Zero is still an invalid explicit flag; changing the default must not
+        # rewrite the caller's value or hide the driver's validation.
+        try:
+            allocate(*positional, **keywords, mem_flags=0)
+        except cuda.LogicError as error:
+            assert "invalid argument" in str(error), str(error)
+            results.append({"api": name, "order": order, "flags": 0,
+                            "rejected": True, "passed": True})
+        else:
+            raise AssertionError((name, "explicit zero unexpectedly accepted"))
+print(json.dumps({"passed": True, "checks": results, "arch": args.arch}))
