From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Wed, 28 Jan 2026 17:12:35 +0000
Message-ID: <484792.patch.691e49259092@nixpkgs.nixlore.dev>
In-Reply-To: <484792@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792/commits/691e492590924df4c39d90c8c1c58bfbe7333117
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @GZGavinZhao for providing continued support in the form of
the ISA compat patch set.

Co-Authored-By: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/amdsmi/default.nix           |   4 +-
 .../rocm-modules/aqlprofile/default.nix       |   4 +-
 pkgs/development/rocm-modules/clr/default.nix |   8 +-
 .../rocm-modules/composable_kernel/base.nix   |   4 +-
 .../composable_kernel/default.nix             |   2 +
 .../development/rocm-modules/half/default.nix |   2 +-
 .../rocm-modules/hip-common/default.nix       |   4 +-
 .../rocm-modules/hipblas-common/default.nix   |   4 +-
 .../rocm-modules/hipblas/default.nix          |   4 +-
 .../TensileCreateLibrary-refactor.patch       | 265 ++++++++----------
 .../rocm-modules/hipblaslt/default.nix        |  13 +-
 .../rocm-modules/hipcub/default.nix           |   4 +-
 .../rocm-modules/hipfft/default.nix           |   4 +-
 .../rocm-modules/hipfort/default.nix          |  14 +-
 .../rocm-modules/hipify/default.nix           |   4 +-
 .../rocm-modules/hiprand/default.nix          |   4 +-
 .../rocm-modules/hipsolver/default.nix        |   4 +-
 .../rocm-modules/hipsparse/default.nix        |   4 +-
 .../development/rocm-modules/llvm/default.nix |  65 +++--
 .../opt-offload-compress-on-by-default.patch  |   2 +-
 .../perf-shorten-gcclib-include-paths.patch   |  38 +--
 .../rocm-modules/migraphx/default.nix         |   4 +-
 .../rocm-modules/miopen/default.nix           |  82 ++----
 pkgs/development/rocm-modules/miopen/kdbs.nix |  26 ++
 .../rocm-modules/mivisionx/default.nix        |   4 +-
 .../development/rocm-modules/rccl/default.nix |   4 +-
 pkgs/development/rocm-modules/rdc/default.nix |   4 +-
 .../rocm-modules/rocalution/default.nix       |   4 +-
 .../rocm-modules/rocblas/default.nix          |  10 +-
 .../rocm-modules/rocdbgapi/default.nix        |   4 +-
 .../rocm-modules/rocfft/default.nix           |   4 +-
 .../rocm-modules/rocgdb/default.nix           |   4 +-
 .../rocm-modules/rocm-cmake/default.nix       |   4 +-
 .../rocm-modules/rocm-comgr/default.nix       |  12 +-
 .../rocm-modules/rocm-core/default.nix        |   5 +-
 .../rocm-modules/rocm-device-libs/default.nix |   6 -
 .../rocm-modules/rocm-runtime/default.nix     |  17 +-
 .../rocm-modules/rocm-smi/default.nix         |   4 +-
 .../rocm-modules/rocminfo/default.nix         |   4 +-
 .../rocm-modules/rocmlir/default.nix          |   4 +-
 .../rocm-modules/rocprim/default.nix          |   4 +-
 .../rocprofiler-register/default.nix          |   4 +-
 .../rocm-modules/rocprofiler/default.nix      |   4 +-
 .../rocm-modules/rocr-debug-agent/default.nix |   4 +-
 .../rocm-modules/rocrand/default.nix          |   4 +-
 .../rocm-modules/rocsolver/default.nix        |   4 +-
 .../rocm-modules/rocsparse/default.nix        |   6 +-
 .../rocm-modules/rocthrust/default.nix        |   4 +-
 .../rocm-modules/roctracer/default.nix        |   2 +-
 .../rocm-modules/rocwmma/default.nix          |   4 +-
 pkgs/development/rocm-modules/rpp/default.nix |   4 +-
 .../rocm-modules/tensile/default.nix          |   9 +-
 52 files changed, 346 insertions(+), 370 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/miopen/kdbs.nix

diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
index 16647a728bb8..ccd7e4d5062a 100644
--- a/pkgs/development/rocm-modules/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/amdsmi/default.nix
@@ -21,12 +21,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.1.1";
+  version = "7.2.0";
   src = fetchFromGitHub {
     owner = "rocm";
     repo = "amdsmi";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-BGe3+8YFwu41ZVAF+VtN5Cn9pfzGxmCg/Rpq8qWOEoM=";
+    hash = "sha256-3V3B9+B3cpg0ebvsmX6wwvKoTIHbXtvbpIQHs4tkeWU=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/rocm-modules/aqlprofile/default.nix b/pkgs/development/rocm-modules/aqlprofile/default.nix
index 8c5105348489..3b11e86862d5 100644
--- a/pkgs/development/rocm-modules/aqlprofile/default.nix
+++ b/pkgs/development/rocm-modules/aqlprofile/default.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "aqlprofile";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "aqlprofile";
-    tag = "rocm-7.1.1";
+    tag = "rocm-7.2.0";
     hash = "sha256-MAZUHo52gb0aZSFnKugMlXxcDkmMwhy1AFF1RDRgRVk=";
   };
 
diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
index 181102c6bd1a..8907b0050195 100644
--- a/pkgs/development/rocm-modules/clr/default.nix
+++ b/pkgs/development/rocm-modules/clr/default.nix
@@ -70,7 +70,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "clr";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-ofsq1uqMixtum5C6cp/UgTDpgGPfj+rAd6PoDx5iLLw=";
+    hash = "sha256-zz2O4Qsl1zXMC25L714azsFR2PROAvdpjgKhRolmt1w=";
   };
 
   nativeBuildInputs = [
@@ -148,8 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-find-x11-libgl.patch
     (fetchpatch {
       # [PATCH] rocclr: Extend HIP ISA compatibility checks
-      sha256 = "sha256-InUSIFI1MgkfocBEoZjO2BCgXNyfF10ehh9jkTtAPXs=";
-      url = "https://github.com/GZGavinZhao/rocm-systems/commit/937dcfdd316b589509c061809186fe5451d22431.patch";
+      sha256 = "sha256-3MsDL+OQg24wH1RDhbao74RuIbzEAmduwla9KOPzQ/M=";
+      url = "https://github.com/GZGavinZhao/rocm-systems/commit/039cb23b24d739adb8c0f9de8b550d9f557de031.patch";
       relative = "projects/clr";
     })
   ];
diff --git a/pkgs/development/rocm-modules/composable_kernel/base.nix b/pkgs/development/rocm-modules/composable_kernel/base.nix
index b3071460b6d6..8875a7d4b1b0 100644
--- a/pkgs/development/rocm-modules/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/base.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   pname = "composable_kernel_base";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "composable_kernel";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-exdkyTIK03dzlCXHm3j8ehEb9NxLOxPX9QyfMsiCgSs=";
+    hash = "sha256-ABL0MSmWtqAeY5uyw8Ib64npB2v82baUnzLpmrEgDn4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/composable_kernel/default.nix b/pkgs/development/rocm-modules/composable_kernel/default.nix
index 0a9dac5db87a..ae0707fabbd0 100644
--- a/pkgs/development/rocm-modules/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/default.nix
@@ -54,6 +54,7 @@ let
       targets = [
         "device_grouped_conv1d_fwd_instance"
         "device_grouped_conv2d_fwd_instance"
+        "device_grouped_conv2d_fwd_bias_bnorm_clamp_instance"
         "device_grouped_conv2d_fwd_bias_clamp_instance"
         "device_grouped_conv2d_fwd_clamp_instance"
         "device_grouped_conv2d_fwd_dynamic_op_instance"
@@ -77,6 +78,7 @@ let
       targets = [
         "device_grouped_conv3d_fwd_instance"
         "device_grouped_conv3d_fwd_clamp_instance"
+        "device_grouped_conv3d_fwd_bias_bnorm_clamp_instance"
         "device_grouped_conv3d_fwd_bias_clamp_instance"
         "device_grouped_conv3d_fwd_bilinear_instance"
         "device_grouped_conv3d_fwd_convinvscale_instance"
diff --git a/pkgs/development/rocm-modules/half/default.nix b/pkgs/development/rocm-modules/half/default.nix
index a7f73bde23fd..9f61563c37ae 100644
--- a/pkgs/development/rocm-modules/half/default.nix
+++ b/pkgs/development/rocm-modules/half/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "half";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/hip-common/default.nix b/pkgs/development/rocm-modules/hip-common/default.nix
index 750d539c6906..cc9b3a4e71d5 100644
--- a/pkgs/development/rocm-modules/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/hip-common/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hip-common";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "HIP";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-aI41HdyzyE5HtCbzFmTQYGMiFyQELM/MTVOAbQsg8So=";
+    hash = "sha256-eQ+jHc6MlZePPIwJQMB8NKiEcE26i83+U21vKgfGFFM=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/development/rocm-modules/hipblas-common/default.nix b/pkgs/development/rocm-modules/hipblas-common/default.nix
index 8343f3c256fb..c5c2bf902abe 100644
--- a/pkgs/development/rocm-modules/hipblas-common/default.nix
+++ b/pkgs/development/rocm-modules/hipblas-common/default.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas-common";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "hipBLAS-common";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-sswqYIv3c5ArT6dQ3MRru7ZZVA0VxoKW/a0pYTBpjgE=";
+    hash = "sha256-oOelDrk7TLe9/17fzaw6CDPL4MGAoITJL90ahHzhaAE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/hipblas/default.nix b/pkgs/development/rocm-modules/hipblas/default.nix
index 63998f5f2368..0138aa5fe84f 100644
--- a/pkgs/development/rocm-modules/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/hipblas/default.nix
@@ -24,7 +24,7 @@
 # Can also use cuBLAS
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipBLAS";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-2wDnYZapJ4fU/JZpy6qOf5+DYuatWmCw/hA8WO5x2T0=";
+    hash = "sha256-w7myy4FO2vKm91OOfSGWO3bxR8jAvjU68oqI7aJX82c=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/rocm-modules/hipblaslt/TensileCreateLibrary-refactor.patch b/pkgs/development/rocm-modules/hipblaslt/TensileCreateLibrary-refactor.patch
index eb50942a095d..1accf91426f4 100644
--- a/pkgs/development/rocm-modules/hipblaslt/TensileCreateLibrary-refactor.patch
+++ b/pkgs/development/rocm-modules/hipblaslt/TensileCreateLibrary-refactor.patch
@@ -1,53 +1,3 @@
-diff --git a/tensilelite/Tensile/SolutionStructs/Naming.py b/tensilelite/Tensile/SolutionStructs/Naming.py
-index 4f220960db1d..99535e246650 100644
---- a/tensilelite/Tensile/SolutionStructs/Naming.py
-+++ b/tensilelite/Tensile/SolutionStructs/Naming.py
-@@ -105,7 +105,6 @@ def _getName(state, requiredParameters: frozenset, splitGSU: bool, ignoreInterna
-     if splitGSU:
-       state["GlobalSplitU"] = "M" if (state["GlobalSplitU"] > 1 or state["GlobalSplitU"] == -1) else state["GlobalSplitU"]
- 
--
-   requiredParametersTemp = set(requiredParameters.union(["GlobalSplitU"]))
- 
-   if ignoreInternalArgs:
-diff --git a/tensilelite/Tensile/CustomYamlLoader.py b/tensilelite/Tensile/CustomYamlLoader.py
-index bab8c687509..e03f456fbec 100644
---- a/tensilelite/Tensile/CustomYamlLoader.py
-+++ b/tensilelite/Tensile/CustomYamlLoader.py
-@@ -1,3 +1,6 @@
-+# Copyright © Advanced Micro Devices, Inc., or its affiliates.
-+# SPDX-License-Identifier: MIT
-+
- import yaml
- from pathlib import Path
- 
-Author: Luna Nova <git@lunnova.dev>
-Date:   Sun Oct 12 11:52:10 2025 -0700
-
-    [hipblaslt] intern strings to reduce duplicate memory for solution keys
-
-diff --git a/tensilelite/Tensile/CustomYamlLoader.py b/tensilelite/Tensile/CustomYamlLoader.py
-index 685e69220c..9fdf38d8e5 100644
---- a/tensilelite/Tensile/CustomYamlLoader.py
-+++ b/tensilelite/Tensile/CustomYamlLoader.py
-@@ -1,6 +1,7 @@
- # Copyright © Advanced Micro Devices, Inc., or its affiliates.
- # SPDX-License-Identifier: MIT
- 
-+import sys
- import yaml
- from pathlib import Path
- 
-@@ -85,7 +86,7 @@ def parse_scalar(loader: yaml.Loader):
-         if not evt.style:
-             return None
- 
--    return value
-+    return sys.intern(value)
- 
- def load_yaml_stream(yaml_path: Path, loader_type: yaml.Loader):
-     with open(yaml_path, 'r') as f:
-
 diff --git a/tensilelite/Tensile/Common/Parallel.py b/tensilelite/Tensile/Common/Parallel.py
 index 1a2bf9e119..f46100c7b8 100644
 --- a/tensilelite/Tensile/Common/Parallel.py
@@ -55,7 +5,7 @@ index 1a2bf9e119..f46100c7b8 100644
 @@ -22,43 +22,58 @@
  #
  ################################################################################
- 
+
 -import concurrent.futures
 -import itertools
 +import multiprocessing
@@ -67,10 +17,10 @@ index 1a2bf9e119..f46100c7b8 100644
 -from joblib import Parallel, delayed
 +from functools import partial
 +from typing import Any, Callable
- 
+
  from .Utilities import tqdm
- 
- 
+
+
 -def joblibParallelSupportsGenerator():
 -    import joblib
 -    from packaging.version import Version
@@ -81,7 +31,7 @@ index 1a2bf9e119..f46100c7b8 100644
 +            return int(os.environ['CMAKE_BUILD_PARALLEL_LEVEL'])
 +        except ValueError:
 +            pass
- 
+
 -    joblibVer = joblib.__version__
 -    return Version(joblibVer) >= Version("1.4.0")
 +    # 2. Parse MAKEFLAGS for -jN
@@ -89,12 +39,12 @@ index 1a2bf9e119..f46100c7b8 100644
 +    match = re.search(r'-j\s*(\d+)', makeflags)
 +    if match:
 +        return int(match.group(1))
- 
+
 +    return -1
- 
+
 -def CPUThreadCount(enable=True):
 -    from .GlobalParameters import globalParameters
- 
+
 +def CPUThreadCount(enable=True):
      if not enable:
          return 1
@@ -121,7 +71,7 @@ index 1a2bf9e119..f46100c7b8 100644
 -        if cpuThreads == -1:
 -            return cpu_count
 +            cpuThreads = len(os.sched_getaffinity(0))
- 
+
 -        return min(cpu_count, cpuThreads)
 +    if os.name == "nt":
 +        # Windows supports at most 61 workers because the scheduler uses
@@ -129,13 +79,13 @@ index 1a2bf9e119..f46100c7b8 100644
 +        # is actually 64, but some handles are needed for accounting).
 +        cpuThreads = min(cpuThreads, 61)
 +    return max(1, cpuThreads)
- 
- 
+
+
  def pcallWithGlobalParamsMultiArg(f, args, newGlobalParameters):
 @@ -71,19 +86,22 @@ def pcallWithGlobalParamsSingleArg(f, arg, newGlobalParameters):
      return f(arg)
- 
- 
+
+
 -def apply_print_exception(item, *args):
 -    # print(item, args)
 +def OverwriteGlobalParameters(newGlobalParameters):
@@ -166,8 +116,8 @@ index 1a2bf9e119..f46100c7b8 100644
      finally:
 @@ -98,154 +116,121 @@ def OverwriteGlobalParameters(newGlobalParameters):
      GlobalParameters.globalParameters.update(newGlobalParameters)
- 
- 
+
+
 -def ProcessingPool(enable=True, maxTasksPerChild=None):
 -    import multiprocessing
 -    import multiprocessing.dummy
@@ -191,10 +141,10 @@ index 1a2bf9e119..f46100c7b8 100644
 +def progress_logger(iterable, total, message, min_log_interval=5.0):
 +    """
 +    Generator that wraps an iterable and logs progress with time-based throttling.
- 
+
 +    Only logs progress if at least min_log_interval seconds have passed since last log.
 +    Only prints completion message if task took >= min_log_interval seconds.
- 
+
 -def ParallelMap(function, objects, message="", enable=True, method=None, maxTasksPerChild=None):
 +    Yields (index, item) tuples.
      """
@@ -212,7 +162,7 @@ index 1a2bf9e119..f46100c7b8 100644
 +    start_time = time.time()
 +    last_log_time = start_time
 +    log_interval = 1 + (total // 100)
- 
+
 -    threadCount = CPUThreadCount(enable)
 -    pool = ProcessingPool(enable, maxTasksPerChild)
 -
@@ -251,12 +201,12 @@ index 1a2bf9e119..f46100c7b8 100644
 +                print(f"{message}\t{idx+1: 5d}/{total: 5d}")
 +                last_log_time = current_time
 +        yield idx, item
- 
+
 -    if message != "":
 -        message += ": "
 +    elapsed = time.time() - start_time
 +    final_idx = idx + 1 if 'idx' in locals() else 0
- 
+
 -    print("{0}Launching {1} threads{2}...".format(message, threadCount, countMessage))
 -    sys.stdout.flush()
 -    currentTime = time.time()
@@ -268,8 +218,8 @@ index 1a2bf9e119..f46100c7b8 100644
 -    return rv
 +    if elapsed >= min_log_interval or last_log_time > start_time:
 +        print(f"{message} done in {elapsed:.1f}s!\t{final_idx: 5d}/{total: 5d}")
- 
- 
+
+
 -def ParallelMapReturnAsGenerator(function, objects, message="", enable=True, multiArg=True):
 -    from .GlobalParameters import globalParameters
 +def imap_with_progress(pool, func, iterable, total, message, chunksize):
@@ -277,10 +227,10 @@ index 1a2bf9e119..f46100c7b8 100644
 +    for _, result in progress_logger(pool.imap(func, iterable, chunksize=chunksize), total, message):
 +        results.append(result)
 +    return results
- 
+
 -    threadCount = CPUThreadCount(enable)
 -    print("{0}Launching {1} threads...".format(message, threadCount))
- 
+
 -    if threadCount <= 1 and globalParameters["ShowProgressBar"]:
 -        # Provide a progress bar for single-threaded operation.
 -        callFunc = lambda args: function(*args) if multiArg else lambda args: function(args)
@@ -288,7 +238,7 @@ index 1a2bf9e119..f46100c7b8 100644
 +def _ParallelMap_generator(worker, objects, objLen, message, chunksize, threadCount, globalParameters, maxtasksperchild):
 +    # separate fn because yield makes the entire fn a generator even if unreachable
 +    ctx = multiprocessing.get_context('forkserver' if os.name != 'nt' else 'spawn')
- 
+
 -    with concurrent.futures.ProcessPoolExecutor(max_workers=threadCount) as executor:
 -        resultFutures = (executor.submit(function, *arg if multiArg else arg) for arg in objects)
 -        for result in concurrent.futures.as_completed(resultFutures):
@@ -297,8 +247,8 @@ index 1a2bf9e119..f46100c7b8 100644
 +                  initializer=OverwriteGlobalParameters, initargs=(globalParameters,)) as pool:
 +        for _, result in progress_logger(pool.imap_unordered(worker, objects, chunksize=chunksize), objLen, message):
 +            yield result
- 
- 
+
+
  def ParallelMap2(
 -    function, objects, message="", enable=True, multiArg=True, return_as="list", procs=None
 +    function: Callable,
@@ -333,7 +283,7 @@ index 1a2bf9e119..f46100c7b8 100644
      """
 -    Generally equivalent to list(map(function, objects)), possibly executing in parallel.
 +    from .GlobalParameters import globalParameters
- 
+
 -      message: A message describing the operation to be performed.
 -      enable: May be set to false to disable parallelism.
 -      multiArg: True if objects represent multiple arguments
@@ -342,23 +292,23 @@ index 1a2bf9e119..f46100c7b8 100644
 -    if return_as in ("generator", "generator_unordered") and not joblibParallelSupportsGenerator():
 -        return ParallelMapReturnAsGenerator(function, objects, message, enable, multiArg)
 +    threadCount = CPUThreadCount(enable)
- 
+
 -    from .GlobalParameters import globalParameters
 +    if not hasattr(objects, "__len__"):
 +        objects = list(objects)
- 
+
 -    threadCount = procs if procs else CPUThreadCount(enable)
 +    objLen = len(objects)
 +    if objLen == 0:
 +        return [] if return_as == "list" else iter([])
- 
+
 -    threadCount = CPUThreadCount(enable)
 +    f = (lambda x: function(*x)) if multiArg else function
 +    if objLen == 1:
 +        print(f"{message}: (1 task)")
 +        result = [f(x) for x in objects]
 +        return result if return_as == "list" else iter(result)
- 
+
 -    if threadCount <= 1 and globalParameters["ShowProgressBar"]:
 -        # Provide a progress bar for single-threaded operation.
 -        return [function(*args) if multiArg else function(args) for args in tqdm(objects, message)]
@@ -367,7 +317,7 @@ index 1a2bf9e119..f46100c7b8 100644
 +        if objLen
 +        else ""
 +    )
- 
+
 -    countMessage = ""
 -    try:
 -        countMessage = " for {} tasks".format(len(objects))
@@ -419,19 +369,19 @@ index ffceb636f5..127b3386a1 100644
 --- a/tensilelite/Tensile/CustomKernels.py
 +++ b/tensilelite/Tensile/CustomKernels.py
 @@ -24,7 +24,9 @@
- 
+
  from . import CUSTOM_KERNEL_PATH
  from Tensile.Common.ValidParameters import checkParametersAreValid, validParameters, newMIValidParameters
 +from Tensile.CustomYamlLoader import DEFAULT_YAML_LOADER
- 
+
 +from functools import lru_cache
  import yaml
- 
+
  import os
 @@ -58,10 +60,13 @@ def getCustomKernelConfigAndAssembly(name, directory=CUSTOM_KERNEL_PATH):
- 
+
      return (config, assembly)
- 
+
 +# getCustomKernelConfig will get called repeatedly on the same file
 +# 20x logic loading speedup for aquavanjaram_Cijk_Ailk_Bljk_F8NH_HHS_BH_Bias_HAS_SAB_SAV_freesize_custom_GSUs
 +@lru_cache
@@ -442,13 +392,34 @@ index ffceb636f5..127b3386a1 100644
 +        return yaml.load(rawConfig, Loader=DEFAULT_YAML_LOADER)["custom.config"]
      except yaml.scanner.ScannerError as e:
          raise RuntimeError("Failed to read configuration for custom kernel: {0}\nDetails:\n{1}".format(name, e))
- 
+
+diff --git a/tensilelite/Tensile/CustomYamlLoader.py b/tensilelite/Tensile/CustomYamlLoader.py
+index e03f456fbe..ed7510f2ce 100644
+--- a/tensilelite/Tensile/CustomYamlLoader.py
++++ b/tensilelite/Tensile/CustomYamlLoader.py
+@@ -1,6 +1,7 @@
+ # Copyright © Advanced Micro Devices, Inc., or its affiliates.
+ # SPDX-License-Identifier: MIT
+
++import sys
+ import yaml
+ from pathlib import Path
+
+@@ -70,7 +71,7 @@ def parse_scalar(loader: yaml.Loader):
+     elif is_float(value_lower):
+         return float(value_lower)
+
+-    return value
++    return sys.intern(value)
+
+ def load_yaml_stream(yaml_path: Path, loader_type: yaml.Loader):
+     with open(yaml_path, 'r') as f:
 diff --git a/tensilelite/Tensile/TensileCreateLibrary/Run.py b/tensilelite/Tensile/TensileCreateLibrary/Run.py
-index 835ed9c019..024c6c49c1 100644
+index 22d19851a3..348068b3bf 100644
 --- a/tensilelite/Tensile/TensileCreateLibrary/Run.py
 +++ b/tensilelite/Tensile/TensileCreateLibrary/Run.py
 @@ -26,8 +26,10 @@ import rocisa
- 
+
  import functools
  import glob
 +import gc
@@ -460,8 +431,8 @@ index 835ed9c019..024c6c49c1 100644
  from timeit import default_timer as timer
 @@ -78,6 +80,25 @@ from Tensile.Utilities.Decorators.Timing import timing
  from .ParseArguments import parseArguments
- 
- 
+
+
 +def getMemoryUsage():
 +    """Get peak and current memory usage in MB."""
 +    rusage = resource.getrusage(resource.RUSAGE_SELF)
@@ -484,11 +455,11 @@ index 835ed9c019..024c6c49c1 100644
  class KernelCodeGenResult(NamedTuple):
      err: int
      src: str
-@@ -115,6 +136,29 @@ def processKernelSource(kernelWriterAssembly, data, splitGSU, kernel) -> KernelC
+@@ -115,6 +136,29 @@ def processKernelSource(kernelWriterAssembly, data, outOptions, splitGSU, kernel
      )
- 
- 
-+def processAndAssembleKernelTCL(kernelWriterAssembly, rocisa_data, splitGSU, kernel, assemblyTmpPath, assembler):
+
+
++def processAndAssembleKernelTCL(kernelWriterAssembly, rocisa_data, outOptions, splitGSU, kernel, assemblyTmpPath, assembler):
 +    """
 +    Pipeline function for TCL mode that:
 +    1. Generates kernel source
@@ -496,7 +467,7 @@ index 835ed9c019..024c6c49c1 100644
 +    3. Assembles to .o file
 +    4. Deletes .s file
 +    """
-+    result = processKernelSource(kernelWriterAssembly, rocisa_data, splitGSU, kernel)
++    result = processKernelSource(kernelWriterAssembly, rocisa_data, outOptions, splitGSU, kernel)
 +    return writeAndAssembleKernel(result, assemblyTmpPath, assembler)
 +
 +
@@ -516,8 +487,8 @@ index 835ed9c019..024c6c49c1 100644
      removeKernelNames = []
 @@ -189,6 +233,24 @@ def writeAssembly(asmPath: Union[Path, str], result: KernelCodeGenResult):
      return path, isa, wfsize, minResult
- 
- 
+
+
 +def writeAndAssembleKernel(result: KernelCodeGenResult, asmPath: Union[Path, str], assembler):
 +    """Write assembly file and immediately assemble it to .o file"""
 +    if result.err:
@@ -539,13 +510,14 @@ index 835ed9c019..024c6c49c1 100644
  def writeHelpers(
      outputPath, kernelHelperObjs, KERNEL_HELPER_FILENAME_CPP, KERNEL_HELPER_FILENAME_H
  ):
-@@ -268,13 +330,14 @@ def writeSolutionsAndKernels(
+@@ -272,14 +334,15 @@ def writeSolutionsAndKernels(
      numAsmKernels = len(asmKernels)
      numKernels = len(asmKernels)
      assert numKernels == numAsmKernels, "Only assembly kernels are supported in TensileLite"
 -    asmIter = zip(
 -        itertools.repeat(kernelWriterAssembly),
 -        itertools.repeat(rocisa.rocIsa.getInstance().getData()),
+-        itertools.repeat(outOptions),
 -        itertools.repeat(splitGSU),
 -        asmKernels
 +
@@ -553,6 +525,7 @@ index 835ed9c019..024c6c49c1 100644
 +        processKernelSource,
 +        kernelWriterAssembly=kernelWriterAssembly,
 +        data=rocisa.rocIsa.getInstance().getData(),
++        outOptions=outOptions,
 +        splitGSU=splitGSU
      )
 -    asmResults = ParallelMap2(processKernelSource, asmIter, "Generating assembly kernels", return_as="list")
@@ -560,12 +533,12 @@ index 835ed9c019..024c6c49c1 100644
      removeInvalidSolutionsAndKernels(
          asmResults, asmKernels, solutions, errorTolerant, getVerbosity(), splitGSU
      )
-@@ -282,19 +345,21 @@ def writeSolutionsAndKernels(
+@@ -287,19 +350,21 @@ def writeSolutionsAndKernels(
          asmResults, asmKernels, solutions, splitGSU
      )
- 
+
 -    def assemble(ret):
--        p, isa, wavefrontsize, result = ret
+-        p, isa, wavefrontsize, _ = ret
 -        asmToolchain.assembler(isaToGfx(isa), wavefrontsize, str(p), str(p.with_suffix(".o")))
 -
 -    unaryWriteAssembly = functools.partial(writeAssembly, assemblyTmpPath)
@@ -586,33 +559,41 @@ index 835ed9c019..024c6c49c1 100644
      )
 +    del asmResults
 +    gc.collect()
- 
+
      writeHelpers(outputPath, kernelHelperObjs, KERNEL_HELPER_FILENAME_CPP, KERNEL_HELPER_FILENAME_H)
      srcKernelFile = Path(outputPath) / "Kernels.cpp"
-@@ -369,32 +434,31 @@ def writeSolutionsAndKernelsTCL(
- 
+@@ -376,40 +441,35 @@ def writeSolutionsAndKernelsTCL(
+
      uniqueAsmKernels = [k for k in asmKernels if not k.duplicate]
- 
--    def assemble(ret):
--        p, isa, wavefrontsize, result = ret
--        asmToolchain.assembler(isaToGfx(isa), wavefrontsize, str(p), str(p.with_suffix(".o")))
+
+-    def assemble(ret, removeTemporaries: bool):
+-        asmPath, isa, wavefrontsize, result = ret
+-        asmToolchain.assembler(isaToGfx(isa), wavefrontsize, str(asmPath), str(asmPath.with_suffix(".o")))
+-        if removeTemporaries:
+-            asmPath.unlink()
 -        return result
 -
+-    unaryAssemble = functools.partial(assemble, removeTemporaries=removeTemporaries)
+-
+     outOptions = rocisa.rocIsa.getInstance().getOutputOptions()
+     outOptions.outputNoComment = not disableAsmComments
+
 -    unaryProcessKernelSource = functools.partial(
 -        processKernelSource,
 +    processKernelFn = functools.partial(
 +        processAndAssembleKernelTCL,
          kernelWriterAssembly,
          rocisa.rocIsa.getInstance().getData(),
+         outOptions,
          splitGSU,
 +        assemblyTmpPath=assemblyTmpPath,
 +        assembler=asmToolchain.assembler
      )
- 
+
 -    unaryWriteAssembly = functools.partial(writeAssembly, assemblyTmpPath)
 -    compose = lambda *F: functools.reduce(lambda f, g: lambda x: f(g(x)), F)
 -    ret = ParallelMap2(
--        compose(assemble, unaryWriteAssembly, unaryProcessKernelSource),
+-        compose(unaryAssemble, unaryWriteAssembly, unaryProcessKernelSource),
 +    results = ParallelMap2(
 +        processKernelFn,
          uniqueAsmKernels,
@@ -635,10 +616,10 @@ index 835ed9c019..024c6c49c1 100644
      buildAssemblyCodeObjectFiles(
          asmToolchain.linker,
          asmToolchain.bundler,
-@@ -493,6 +557,15 @@ def generateKernelHelperObjects(solutions: List[Solution], cxxCompiler: str, isa
+@@ -508,6 +568,15 @@ def generateKernelHelperObjects(solutions: List[Solution], cxxCompiler: str, isa
      return sorted(khos, key=sortByEnum, reverse=True) # Ensure that we write Enum kernel helpers are first in list
- 
- 
+
+
 +def libraryIter(lib: MasterSolutionLibrary):
 +    if len(lib.solutions):
 +        for i, s in enumerate(lib.solutions.items()):
@@ -650,11 +631,11 @@ index 835ed9c019..024c6c49c1 100644
 +
  @timing
  def generateLogicDataAndSolutions(logicFiles, args, assembler: Assembler, isaInfoMap):
- 
-@@ -508,26 +581,23 @@ def generateLogicDataAndSolutions(logicFiles, args, assembler: Assembler, isaInf
+
+@@ -523,26 +592,23 @@ def generateLogicDataAndSolutions(logicFiles, args, assembler: Assembler, isaInf
      printSolutionRejectionReason = True
      printIndexAssignmentInfo = False
- 
+
 -    fIter = zip(
 -        logicFiles,
 -        itertools.repeat(assembler),
@@ -672,7 +653,7 @@ index 835ed9c019..024c6c49c1 100644
 +        isaInfoMap=isaInfoMap,
 +        lazyLibraryLoading=args["LazyLibraryLoading"]
      )
- 
+
 -    def libraryIter(lib: MasterSolutionLibrary):
 -        if len(lib.solutions):
 -            for i, s in enumerate(lib.solutions.items()):
@@ -691,31 +672,31 @@ index 835ed9c019..024c6c49c1 100644
 +        multiArg=False,
      ):
          _, architectureName, _, _, _, newLibrary = library
- 
-@@ -539,6 +609,9 @@ def generateLogicDataAndSolutions(logicFiles, args, assembler: Assembler, isaInf
+
+@@ -554,6 +620,9 @@ def generateLogicDataAndSolutions(logicFiles, args, assembler: Assembler, isaInf
          else:
              masterLibraries[architectureName] = newLibrary
              masterLibraries[architectureName].version = args["CodeObjectVersion"]
 +        del library, newLibrary
 +
 +    gc.collect()
- 
+
      # Sort masterLibraries to make global soln index values deterministic
      solnReIndex = 0
-@@ -734,6 +807,9 @@ def run():
+@@ -751,6 +820,9 @@ def run():
      )
      stop_wsk = timer()
      print(f"Time to generate kernels (s): {(stop_wsk-start_wsk):3.2f}")
 +    numKernelHelperObjs = len(kernelHelperObjs)
 +    del kernelWriterAssembly, kernelHelperObjs
 +    gc.collect()
- 
+
      archs = [ # is this really different than the other archs above?
          isaToGfx(arch)
-@@ -751,13 +827,10 @@ def run():
+@@ -768,13 +840,10 @@ def run():
              if kName not in solDict:
                  solDict["%s"%kName] = kernel
- 
+
 -    def writeMsl(name, lib):
 -        filename = os.path.join(newLibraryDir, name)
 -        lib.applyNaming(splitGSU)
@@ -725,13 +706,13 @@ index 835ed9c019..024c6c49c1 100644
      LibraryIO.write(filename, libraryMapping, "msgpack")
 +    del libraryMapping
 +    gc.collect()
- 
+
      start_msl = timer()
      for archName, newMasterLibrary in masterLibraries.items():
-@@ -774,12 +847,22 @@ def run():
+@@ -791,12 +860,22 @@ def run():
                      kName = getKeyNoInternalArgs(s.originalSolution, splitGSU)
                      s.sizeMapping.CUOccupancy = solDict["%s"%kName]["CUOccupancy"]
- 
+
 -            ParallelMap2(writeMsl,
 +            writeFn = functools.partial(
 +                writeMasterSolutionLibrary,
@@ -749,15 +730,15 @@ index 835ed9c019..024c6c49c1 100644
      print(f"Time to write master solution libraries (s): {(stop_msl-start_msl):3.2f}")
 +    del masterLibraries, solutions, kernels, solDict
 +    gc.collect()
- 
+
      if not arguments["KeepBuildTmp"]:
          buildTmp = Path(arguments["OutputPath"]).parent / "library" / "build_tmp"
-@@ -796,8 +879,11 @@ def run():
+@@ -813,8 +892,11 @@ def run():
      print("")
- 
+
      stop = timer()
 +    peak_memory_mb, current_memory_mb = getMemoryUsage()
- 
+
      print(f"Total time (s): {(stop-start):3.2f}")
      print(f"Total kernels processed: {numKernels}")
      print(f"Kernels processed per second: {(numKernels/(stop-start)):3.2f}")
@@ -772,7 +753,7 @@ index e33c617b6f..ba163e9918 100644
 @@ -303,8 +303,7 @@ def avoidRegressions(originalDir, incrementalDir, outputPath, forceMerge, noEff=
          logicsFiles[origFile] = origFile
          logicsFiles[incFile] = incFile
- 
+
 -    iters = zip(logicsFiles.keys())
 -    logicsList = ParallelMap2(loadData, iters, "Loading Logics...", return_as="list")
 +    logicsList = ParallelMap2(loadData, logicsFiles.keys(), "Loading Logics...", return_as="list", multiArg=False)
@@ -785,11 +766,11 @@ index 5ff265d0ed..c1803a6349 100644
 +++ b/tensilelite/Tensile/TensileUpdateLibrary.py
 @@ -26,7 +26,7 @@ from . import LibraryIO
  from .Tensile import addCommonArguments, argUpdatedGlobalParameters
- 
+
  from .Common import assignGlobalParameters, print1, restoreDefaultGlobalParameters, HR, \
 -                    globalParameters, architectureMap, ensurePath, ParallelMap, __version__
 +                    globalParameters, architectureMap, ensurePath, ParallelMap2, __version__
- 
+
  import argparse
  import copy
 @@ -149,7 +149,7 @@ def TensileUpdateLibrary(userArgs):
@@ -798,8 +779,8 @@ index 5ff265d0ed..c1803a6349 100644
      fIter = zip(logicFiles, itertools.repeat(args.logic_path), itertools.repeat(outputPath))
 -    libraries = ParallelMap(UpdateLogic, fIter, "Updating logic files", method=lambda x: x.starmap)
 +    libraries = ParallelMap2(UpdateLogic, fIter, "Updating logic files", multiArg=True, return_as="list")
- 
- 
+
+
  def main():
 diff --git a/tensilelite/Tensile/Toolchain/Assembly.py b/tensilelite/Tensile/Toolchain/Assembly.py
 index a8b91e8d62..265e1d532c 100644
@@ -808,16 +789,16 @@ index a8b91e8d62..265e1d532c 100644
 @@ -30,7 +30,7 @@ import subprocess
  from pathlib import Path
  from typing import List, Union, NamedTuple
- 
+
 -from Tensile.Common import print2
 +from Tensile.Common import print1, print2
  from Tensile.Common.Architectures import isaToGfx
  from ..SolutionStructs import Solution
- 
+
 @@ -92,8 +92,26 @@ def buildAssemblyCodeObjectFiles(
          if coName:
            coFileMap[asmDir / (coName + extCoRaw)].add(str(asmDir / (kernel["BaseName"] + extObj)))
- 
+
 +      # Build reference count map for .o files to handle shared object files
 +      # (.o files from kernels marked .duplicate in TensileCreateLibrary)
 +      objFileRefCount = collections.Counter()
diff --git a/pkgs/development/rocm-modules/hipblaslt/default.nix b/pkgs/development/rocm-modules/hipblaslt/default.nix
index e139079eb95e..5fb88a4c78cc 100644
--- a/pkgs/development/rocm-modules/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/hipblaslt/default.nix
@@ -70,14 +70,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblaslt${clr.gpuArchSuffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    rev = "a676499add42941ff6af1e8d3f0504416dac7429";
-    hash = "sha256-zIYdHFbHyP2V6dkx6Ueb6NBqWu8tJji2hSWF9zWEJa4=";
-    sparseCheckout = [ "projects/hipblaslt" ];
+    rev = "rocm-${finalAttrs.version}";
+    hash = "sha256-I2dGn4Ld5lZeML8GePcLPssplBZ+4weNR6uBEqFdZVg=";
+    sparseCheckout = [
+      "projects/hipblaslt"
+      "shared"
+    ];
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblaslt";
   env.CXX = compiler;
@@ -203,7 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Move binaries to appropriate outputs and delete leftover /bin
     + ''
       mkdir -p $benchmark/bin
-      mv $out/bin/hipblaslt-{api-overhead,sequence,bench*} $out/bin/*.yaml $out/bin/*.py $benchmark/bin
+      mv $out/bin/hipblaslt-{api-overhead,bench*} $out/bin/*.yaml $out/bin/*.py $benchmark/bin
       ${lib.optionalString buildTests ''
         mkdir -p $test/bin
         mv $out/bin/hipblas-test $test/bin
diff --git a/pkgs/development/rocm-modules/hipcub/default.nix b/pkgs/development/rocm-modules/hipcub/default.nix
index 3c2efe114059..75a9edb5934d 100644
--- a/pkgs/development/rocm-modules/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/hipcub/default.nix
@@ -17,7 +17,7 @@
 # CUB can also be used as a backend instead of rocPRIM.
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipcub";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipCUB";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-3/499pX7hFKJwbhSEH3/bMhNdyabK36jLv8s5TC2fuw=";
+    hash = "sha256-hIIpU1E/X6bPIhFfauNLPnFNBYSwtoxZV335Huw9fCA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/hipfft/default.nix b/pkgs/development/rocm-modules/hipfft/default.nix
index 669208f218f2..c0e9d4284dc7 100644
--- a/pkgs/development/rocm-modules/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/hipfft/default.nix
@@ -21,7 +21,7 @@
 # Can also use cuFFT
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfft";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipFFT";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-6FyI9s6H/lHFhm8aUqB9+vvJ0CRIVWCFLNoJprvsI6o=";
+    hash = "sha256-5zeL3o/Dfh0iyZOj5CHyfEQdFNehD2BLmllnZRdpsQI=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/rocm-modules/hipfort/default.nix b/pkgs/development/rocm-modules/hipfort/default.nix
index 401ecbee4953..7f9a0b2e3406 100644
--- a/pkgs/development/rocm-modules/hipfort/default.nix
+++ b/pkgs/development/rocm-modules/hipfort/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchFromGitHub,
   rocmUpdateScript,
   cmake,
@@ -11,24 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfort";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "hipfort";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-IVLhp8rYtKhkt8K8Mc0qyrp670oKoK0QeclnJjO36pY=";
+    hash = "sha256-XaB4jauCN41tgD1YHHA2td/yckwfMBemBe/iL0SCxQo=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "hipfort-fix-cmake-4.patch";
-      url = "https://github.com/ROCm/hipfort/commit/75552c7ec48e3bd6a914c57c9475ec573ccb37d9.patch";
-      hash = "sha256-S9r1V6cUo9QbKbu/NK4wIvXMV6BFv7+/n9mjCScVk40=";
-      includes = [ "bin/*" ];
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
diff --git a/pkgs/development/rocm-modules/hipify/default.nix b/pkgs/development/rocm-modules/hipify/default.nix
index ea0bd5ebf806..cce9bb153bd5 100644
--- a/pkgs/development/rocm-modules/hipify/default.nix
+++ b/pkgs/development/rocm-modules/hipify/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipify";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "HIPIFY";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-NbFFHAAvMGpvIryhEbktN5w03Cpay9lEqelqkUT9dpQ=";
+    hash = "sha256-LC0lnYetV7RPVw92zew6za6bDH4zmnERXUM4MVaRVtc=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/rocm-modules/hiprand/default.nix b/pkgs/development/rocm-modules/hiprand/default.nix
index 856d15ad1ca1..63f34e625e5a 100644
--- a/pkgs/development/rocm-modules/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/hiprand/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprand";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipRAND";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-yypKwJ5p2aSAqapEHre9eOjjaFAI8Q1dDYWhwfrrdhg=";
+    hash = "sha256-mhhwYswewcRYKGoVAB/ZTIY8ubFSlTDXKZFoJpoDf2o=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/hipsolver/default.nix b/pkgs/development/rocm-modules/hipsolver/default.nix
index b4cc56a6abec..a16a5676921b 100644
--- a/pkgs/development/rocm-modules/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/hipsolver/default.nix
@@ -21,7 +21,7 @@
 # Can also use cuSOLVER
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsolver";
-  version = "7.1.0";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipSOLVER";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-n0+Xy92mBhI2vjB7pFHGt2UgPIHo9rO2ZxGxkz30Otw=";
+    hash = "sha256-xrzRU3X0zlmK6t8Bz4p5ihnJnadrqiW1BW2HLRDpu1M=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/hipsparse/default.nix b/pkgs/development/rocm-modules/hipsparse/default.nix
index 136996934b78..df2edc82f203 100644
--- a/pkgs/development/rocm-modules/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/hipsparse/default.nix
@@ -19,7 +19,7 @@
 # This can also use cuSPARSE as a backend instead of rocSPARSE
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparse";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipSPARSE";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-zaMAsLfUYkMUiA2vnGiK0//+vZwugqt5T6xJU4FBrRo=";
+    hash = "sha256-DmanHHlDny/SweYrSes4xQeWoF6TV+AoThyDHQpz+hQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index d6a54f3b5387..aa08cba5a250 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   # LLVM version closest to ROCm fork to override
-  llvmPackages_20,
+  llvmPackages_22,
   overrideCC,
   lndir,
   rocm-device-libs,
@@ -22,23 +22,27 @@
   # leaving compressed line tables (-g1 -gz) unstripped
   # TODO: Should also apply to downstream packages which use rocmClangStdenv?
   profilableStdenv ? false,
+  # FIXME: proper two-stage bootstrap & PGO/BOLT/LTO
+  # LTO currently disabled due to llvm 22 vs 22.1 bitcode mismatch between
+  # llvmPackages_22 (22.1) and ROCm LLVM (22.0). Uses new bitcode attr
+  # 105 nocreateundeforpoison fails to link hipify.
   # Whether to use LTO when building the ROCm toolchain
   # Slows down this toolchain's build, for typical ROCm usecase
   # time saved building composable_kernel and other heavy packages
   # will outweight that. ~3-4% speedup multiplied by thousands
   # of corehours.
-  withLto ? true,
+  withLto ? false,
   # whether rocm stdenv uses libcxx (clang c++ stdlib) instead of gcc stdlibc++
   withLibcxx ? false,
 }:
 
 let
-  version = "7.1.1";
+  version = "7.2.0";
   # major version of this should be the clang version ROCm forked from
-  rocmLlvmVersion = "20.0.0-rocm";
+  rocmLlvmVersion = "22.0.0-rocm";
   # llvmPackages_base version should match rocmLlvmVersion
   # so libllvm's bitcode is compatible with the built toolchain
-  llvmPackages_base = llvmPackages_20;
+  llvmPackages_base = llvmPackages_22;
   llvmPackagesNoBintools = llvmPackages_base.override {
     bootBintools = null;
     bootBintoolsNoLibc = null;
@@ -115,7 +119,7 @@ let
     owner = "ROCm";
     repo = "llvm-project";
     rev = "rocm-${version}";
-    hash = "sha256-CfknIRVeR1bCKh1xzXKl3ehVp0kWT0uGrI9C1HTSKVo=";
+    hash = "sha256-I/Bxq1JjU9N4h3vXj/tbD3xPYY4+N7QzYA8UTIq1EL0=";
   };
   llvmMajorVersion = lib.versions.major rocmLlvmVersion;
   # An llvmPackages (pkgs/development/compilers/llvm/) built from ROCm LLVM's source tree
@@ -246,6 +250,9 @@ let
     (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")
     # required for threaded ThinLTO to work
     (lib.cmakeBool "LLVM_ENABLE_THREADS" true)
+    # third-party/benchmark is broken in rocm-7.2.0
+    # error: '__COUNTER__' is a C2y extension [-Werror,-Wc2y-extensions]
+    (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
     # LLVM tries to call git to embed VCS info if FORCE_VC_ aren't set
     (lib.cmakeFeature "LLVM_FORCE_VC_REVISION" "rocm-${version}")
     (lib.cmakeFeature "LLVM_FORCE_VC_REPOSITORY" "https://github.com/ROCm/llvm-project")
@@ -288,13 +295,6 @@ in
 overrideLlvmPackagesRocm (s: {
   libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {
     patches = old.patches ++ [
-      (fetchpatch {
-        # fix compile error in tools/gold/gold-plugin.cpp
-        name = "gold-plugin-fix.patch";
-        url = "https://github.com/llvm/llvm-project/commit/b0baa1d8bd68a2ce2f7c5f2b62333e410e9122a1.patch";
-        hash = "sha256-yly93PvGIXOnFeDGZ2W+W6SyhdWFM6iwA+qOeaptrh0=";
-        relative = "llvm";
-      })
       ./perf-increase-namestring-size.patch
       # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
       # it was reverted as it's a pessimization for non-GPU archs, but this compiler
@@ -355,7 +355,17 @@ overrideLlvmPackagesRocm (s: {
         passthru = old.passthru // {
           inherit gcc-prefix;
         };
-        patches = old.patches ++ [
+        patches = [
+          (fetchpatch {
+            # [clang][cmake] Add option to control scan-build-py installation (#172727)
+            name = "clang-scan-build-py-configurable.patch";
+            url = "https://github.com/llvm/llvm-project/commit/f5759eeb63a3a5ce7d555c13c3126cea84e0c7b1.patch";
+            relative = "clang";
+            hash = "sha256-73IDPGZWKX4vny3x5FJ3/NQw8XRad9UNwfYkvQdMB4s=";
+          })
+        ]
+        ++ old.patches
+        ++ [
           # Never add FHS include paths
           ./clang-bodge-ignore-systemwide-incls.diff
           # Prevents builds timing out if a single compiler invocation is very slow but
@@ -365,11 +375,23 @@ overrideLlvmPackagesRocm (s: {
           ./perf-shorten-gcclib-include-paths.patch
           (fetchpatch {
             # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
-            sha256 = "sha256-G/mzUdFfrJ2bLJgo4+mBcR6Ox7xGhWu5X+XxT4kH2c8=";
-            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
+            sha256 = "sha256-OsarDZXuJ5vAXTP4i0NBUeK/r6tQPumaqmMWkf29UtM=";
+            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch";
             relative = "clang";
           })
         ];
+        # ROCm 7.2 commits 4dda51261a6 "Replace hostexec with upstream rpc"
+        # and 2ca1509d6d2 "Put the RTL, Back!", added CGEmitEmissaryExec.cpp which
+        # includes ../../openmp/device/include/EmissaryIds.h, breaking
+        # standalone clang builds. The upstream PR llvm/llvm-project#175265
+        # ("[OpenMP] support for Emissary APIs") moves EmissaryIds.h into
+        # clang/lib/Headers/ so this should not be needed once that lands
+        # and ROCm rebases onto it.
+        postUnpack = ''
+          ${old.postUnpack or ""}
+          mkdir -p "''${sourceRoot}/openmp/device/include"
+          ln -s "${llvmSrc}/openmp/device/include/EmissaryIds.h" "''${sourceRoot}/openmp/device/include/"
+        '';
         hardeningDisable = [ "all" ];
         nativeBuildInputs = old.nativeBuildInputs ++ [
           removeReferencesTo
@@ -388,8 +410,7 @@ overrideLlvmPackagesRocm (s: {
         # https://github.com/llvm/llvm-project/blob/6976deebafa8e7de993ce159aa6b82c0e7089313/clang/cmake/caches/DistributionExample-stage2.cmake#L9-L11
         cmakeFlags =
           # TODO: Remove in followup, tblgen now works correctly but would rebuild
-          (builtins.filter tablegenUsage old.cmakeFlags)
-          ++ commonCmakeFlags;
+          (builtins.filter tablegenUsage old.cmakeFlags) ++ commonCmakeFlags;
         preFixup = ''
           ${toString old.preFixup or ""}
           moveToOutput "lib/lib*.a" "$dev"
@@ -444,14 +465,6 @@ overrideLlvmPackagesRocm (s: {
       isGNU = false;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
-    patches = old.patches ++ [
-      # fix build with glibc >= 2.42
-      (fetchpatch {
-        url = "https://github.com/llvm/llvm-project/commit/59978b21ad9c65276ee8e14f26759691b8a65763.patch";
-        hash = "sha256-ys5SMLfO3Ay9nCX9GV5yRCQ6pLsseFu/ZY6Xd6OL4p0=";
-        relative = "compiler-rt";
-      })
-    ];
     meta = old.meta // llvmMeta;
   });
   compiler-rt = s.final.compiler-rt-libc;
diff --git a/pkgs/development/rocm-modules/llvm/opt-offload-compress-on-by-default.patch b/pkgs/development/rocm-modules/llvm/opt-offload-compress-on-by-default.patch
index 5b43528c3271..d5cb1a363ea5 100644
--- a/pkgs/development/rocm-modules/llvm/opt-offload-compress-on-by-default.patch
+++ b/pkgs/development/rocm-modules/llvm/opt-offload-compress-on-by-default.patch
@@ -17,6 +17,6 @@ index 33f12fb2d075d..ba35f65210c7a 100644
    if (TCArgs.hasFlag(options::OPT_offload_compress,
 -                     options::OPT_no_offload_compress, false))
 +                     options::OPT_no_offload_compress, true))
-     CmdArgs.push_back("-compress");
+     CmdArgs.push_back("--compress");
    if (TCArgs.hasArg(options::OPT_v))
      CmdArgs.push_back("-verbose");
diff --git a/pkgs/development/rocm-modules/llvm/perf-shorten-gcclib-include-paths.patch b/pkgs/development/rocm-modules/llvm/perf-shorten-gcclib-include-paths.patch
index a973851725d8..b23a3886c3d0 100644
--- a/pkgs/development/rocm-modules/llvm/perf-shorten-gcclib-include-paths.patch
+++ b/pkgs/development/rocm-modules/llvm/perf-shorten-gcclib-include-paths.patch
@@ -1,4 +1,4 @@
-From ef6c5b353861be727c98f1319c81d0c6b609d644 Mon Sep 17 00:00:00 2001
+From 8c64deff2a82fcca5b521362193a1fd8b1a0dca7 Mon Sep 17 00:00:00 2001
 From: Luna Nova <git@lunnova.dev>
 Date: Tue, 17 Dec 2024 04:29:11 -0800
 Subject: [PATCH] HACK: Get canonical GCC include path so doesn't have
@@ -6,21 +6,20 @@ Subject: [PATCH] HACK: Get canonical GCC include path so doesn't have
 
 This allows more of the strings used in compilation to fit inside
 fixed size stack allocated buffers instead of spilling into the heap
-
 ---
- clang/lib/Driver/ToolChains/Gnu.cpp | 16 ++++++++++------
+ lib/Driver/ToolChains/Gnu.cpp | 16 ++++++++++------
  1 file changed, 10 insertions(+), 6 deletions(-)
 
-diff --git a/clang/lib/Driver/ToolChains/Gnu.cpp b/clang/lib/Driver/ToolChains/Gnu.cpp
-index af9fd46f0ce7b..a63a7a93f6a78 100644
+diff --git a/lib/Driver/ToolChains/Gnu.cpp b/lib/Driver/ToolChains/Gnu.cpp
+index 07df9864636..b1201b999f0 100644
 --- a/lib/Driver/ToolChains/Gnu.cpp
 +++ b/lib/Driver/ToolChains/Gnu.cpp
-@@ -3394,29 +3394,33 @@ bool Generic_GCC::addLibStdCXXIncludePaths(Twine IncludeDir, StringRef Triple,
-   if (!getVFS().exists(IncludeDir))
+@@ -3326,29 +3326,33 @@ static bool addLibStdCXXIncludePaths(llvm::vfs::FileSystem &vfs,
+   if (!vfs.exists(IncludeDir))
      return false;
  
 +  SmallString<260> CanonicalIncludeDir;
-+  if (getVFS().getRealPath(IncludeDir, CanonicalIncludeDir))
++  if (vfs.getRealPath(IncludeDir, CanonicalIncludeDir))
 +    return false;
 +
    // Debian native gcc uses g++-multiarch-incdir.diff which uses
@@ -34,24 +33,27 @@ index af9fd46f0ce7b..a63a7a93f6a78 100644
 -      (Include + "/" + Triple + Dir.substr(Include.size()) + IncludeSuffix)
 +      (Include + "/" + Triple + CanonicalIncludeDir.substr(Include.size()) + IncludeSuffix)
            .str();
-   if (DetectDebian && !getVFS().exists(Path))
+   if (DetectDebian && !vfs.exists(Path))
      return false;
  
    // GPLUSPLUS_INCLUDE_DIR
--  addSystemInclude(DriverArgs, CC1Args, IncludeDir);
-+  addSystemInclude(DriverArgs, CC1Args, CanonicalIncludeDir);
+-  ToolChain::addSystemInclude(DriverArgs, CC1Args, IncludeDir);
++  ToolChain::addSystemInclude(DriverArgs, CC1Args, CanonicalIncludeDir);
    // GPLUSPLUS_TOOL_INCLUDE_DIR. If Triple is not empty, add a target-dependent
    // include directory.
    if (DetectDebian)
-     addSystemInclude(DriverArgs, CC1Args, Path);
+     ToolChain::addSystemInclude(DriverArgs, CC1Args, Path);
    else if (!Triple.empty())
-     addSystemInclude(DriverArgs, CC1Args,
--                     IncludeDir + "/" + Triple + IncludeSuffix);
-+                     CanonicalIncludeDir + "/" + Triple + IncludeSuffix);
+     ToolChain::addSystemInclude(DriverArgs, CC1Args,
+-                                IncludeDir + "/" + Triple + IncludeSuffix);
++                                CanonicalIncludeDir + "/" + Triple + IncludeSuffix);
    // GPLUSPLUS_BACKWARD_INCLUDE_DIR
--  addSystemInclude(DriverArgs, CC1Args, IncludeDir + "/backward");
-+  if (getVFS().exists(CanonicalIncludeDir + "/backward"))
-+    addSystemInclude(DriverArgs, CC1Args, CanonicalIncludeDir + "/backward");
+-  ToolChain::addSystemInclude(DriverArgs, CC1Args, IncludeDir + "/backward");
++  if (vfs.exists(CanonicalIncludeDir + "/backward"))
++    ToolChain::addSystemInclude(DriverArgs, CC1Args, CanonicalIncludeDir + "/backward");
    return true;
  }
  
+-- 
+2.52.0
+
diff --git a/pkgs/development/rocm-modules/migraphx/default.nix b/pkgs/development/rocm-modules/migraphx/default.nix
index cfbf3c0afde2..0e6f84ca1487 100644
--- a/pkgs/development/rocm-modules/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/migraphx/default.nix
@@ -58,7 +58,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "migraphx";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "AMDMIGraphX";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-s6w4bF7koK4wnf6leVKBzwIB4X2ROHa3EgX6XuJIAew=";
+    hash = "sha256-FBAVsk4x3ATLDYtfzcPUPnUTwe36maIAY1/FwqG6jD0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/miopen/default.nix b/pkgs/development/rocm-modules/miopen/default.nix
index 77ac8cab1533..301b847cf3dd 100644
--- a/pkgs/development/rocm-modules/miopen/default.nix
+++ b/pkgs/development/rocm-modules/miopen/default.nix
@@ -4,7 +4,7 @@
   callPackage,
   fetchFromGitHub,
   fetchpatch,
-  rocmUpdateScript,
+  fetchurl,
   runCommand,
   pkg-config,
   cmake,
@@ -43,7 +43,7 @@
 let
   # FIXME: cmake files need patched to include this properly
   cFlags = "-Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
-  version = "7.1.1";
+  version = "7.2.0";
 
   # Targets outside this list will get
   # error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
@@ -65,42 +65,12 @@ let
     "gfx1201"
   ] gpuTargets;
 
-  kdbTargets = lib.intersectLists [
-    "gfx900"
-    "gfx906"
-    "gfx908"
-    "gfx90a"
-    "gfx942"
-    "gfx1030"
-  ] gpuTargets;
-
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "MIOpen";
     rev = "rocm-${version}";
-    hash = "sha256-g0AEpuUiwKCu/doiRh9mW34W04m4ynHoarSyl6tR/aE=";
-    fetchLFS = true;
+    hash = "sha256-OwBFzUruHHeJD7n3zLs/NsU5cNEjwkwFgim4m2/1hR0=";
     fetchSubmodules = true;
-    # WORKAROUND: .lfsconfig is incorrectly set to exclude everything upstream
-    leaveDotGit = true;
-    # FIXME: if someone can reduce the level of awful here that would be really nice
-    postFetch = ''
-      export HOME=$(mktemp -d)
-      cd $out
-      git remote add origin $url
-      git fetch origin +refs/tags/rocm-${version}:refs/tags/rocm-${version}
-      git clean -fdx
-      git switch -c rocm-${version} refs/tags/rocm-${version}
-      git config lfs.fetchexclude "none"
-      rm .lfsconfig
-      git lfs install
-      git lfs track "*.kdb.bz2"
-      git lfs fetch --include="src/kernels/**"
-      git lfs pull --include="src/kernels/**"
-      git lfs checkout
-
-      rm -rf .git
-    '';
   };
 
   latex = lib.optionalAttrs buildDocs (
@@ -120,19 +90,27 @@ let
     )
   );
 
-  kernelDatabases = lib.genAttrs kdbTargets (
-    target:
-    runCommand "miopen-${target}.kdb" { preferLocalBuild = true; } ''
-      ${lbzip2}/bin/lbzip2 -ckd ${src}/src/kernels/${target}.kdb.bz2 > $out
-    ''
-  );
+  # Kernel databases moved from Git LFS to DVC (anonymous s3 bucket s3://therock-dvc/rocm-libraries)
+  fetchKdb =
+    name:
+    { url, hash }:
+    runCommand "miopen-${name}.kdb" { preferLocalBuild = true; } ''
+      ${lbzip2}/bin/lbzip2 -ckd ${
+        fetchurl {
+          inherit url hash;
+          name = "${name}.kdb.bz2";
+        }
+      } > $out
+    '';
+
+  kdbs = lib.mapAttrs fetchKdb (import ./kdbs.nix);
 
   linkKDBsTo =
     targetPath:
     lib.concatStringsSep "" (
-      map (target: ''
-        ln -sf ${kernelDatabases.${target}} ${targetPath}/${target}.kdb
-      '') kdbTargets
+      lib.mapAttrsToList (name: kdb: ''
+        ln -sf ${kdb} ${targetPath}/${name}.kdb
+      '') kdbs
     );
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -153,14 +131,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ROCm/MIOpen/commit/3413d2daaeb44b7d6eadcc03033a5954a118491e.patch";
       hash = "sha256-ST4snUcTmmSI1Ogx815KEX9GdMnmubsavDzXCGJkiKs=";
     })
-    # FIXME: We need to rebase or drop this arch compat patch
-    # https://github.com/ROCm/MIOpen/issues/3540 suggests that
-    # arch compat patching doesn't work correctly for gfx1031
-    # (fetchpatch {
-    #   name = "Extend-MIOpen-ISA-compatibility.patch";
-    #   url = "https://github.com/GZGavinZhao/MIOpen/commit/416088b534618bd669a765afce59cfc7197064c1.patch";
-    #   hash = "sha256-OwONCA68y8s2GqtQj+OtotXwUXQ5jM8tpeM92iaD4MU=";
-    # })
+    (fetchpatch {
+      # [miopen] Extend HIP ISA compatibility
+      name = "Extend-MIOpen-ISA-compatibility.patch";
+      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/02f0fedffdc197f146dd45f41e10990a00cde3ee.patch";
+      hash = "sha256-My32iZw75rvB4fyvUJJ2kw2bU9/39awGteFGjzijixw=";
+      relative = "projects/miopen";
+    })
   ];
 
   outputs = [
@@ -308,11 +285,6 @@ stdenv.mkDerivation (finalAttrs: {
       inherit frugally-deep nlohmann_json;
     };
   };
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
 
   meta = {
     description = "Machine intelligence library for ROCm";
diff --git a/pkgs/development/rocm-modules/miopen/kdbs.nix b/pkgs/development/rocm-modules/miopen/kdbs.nix
new file mode 100644
index 000000000000..9f9c627633cc
--- /dev/null
+++ b/pkgs/development/rocm-modules/miopen/kdbs.nix
@@ -0,0 +1,26 @@
+{
+  gfx1030 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/22/c4bd38cc34d3906add061ee57b099b";
+    hash = "sha256-LESExp7sFl7osCM7HdVMpzOE0dU7953e2yzgeHSGgfI=";
+  };
+  gfx900 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/cf/9c12dafe25b15ea1e93088b7b061af";
+    hash = "sha256-lFFB5GQFTjUnx3JDx816yH+96OGRt9XvBzfLFFHtUrE=";
+  };
+  gfx906 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/04/b3be6a15c700ff382e0a5e136010e1";
+    hash = "sha256-cn1ODLcUQi+/QJUlWbELukMUj4+b1vjjRhhTseL9tdM=";
+  };
+  gfx908 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/35/b9082b72e661dc5e37f14de1d9d4ed";
+    hash = "sha256-pI30zpZL3OEP3aeLdVpM00nHeTyD5K+XDH47g0W2A+M=";
+  };
+  gfx90a = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/a1/1615323e06c5774fe19cf34c51baef";
+    hash = "sha256-TkzSgY3V/Xs5YXfr69TrL8JjqDr1MZMgeBeQ/e2kEjE=";
+  };
+  gfx942 = {
+    url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/6a/fe97d7bd441fe15280b28b6e3b1748";
+    hash = "sha256-fyhnR3+xPFkHLN36dI9UYIhqoVstt5RpareGn2S9lMM=";
+  };
+}
diff --git a/pkgs/development/rocm-modules/mivisionx/default.nix b/pkgs/development/rocm-modules/mivisionx/default.nix
index 7f3efb6a7824..183f8cdd457b 100644
--- a/pkgs/development/rocm-modules/mivisionx/default.nix
+++ b/pkgs/development/rocm-modules/mivisionx/default.nix
@@ -40,13 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
         "cpu"
     );
 
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "MIVisionX";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-aC6GUPK6ZSOAx+PHHB4gLPNAG5U/kapqX7YWilusDw8=";
+    hash = "sha256-rdYQt001kFi9FjVL5R8XVzT+Y+rZVeMsbjXCJEB887A=";
   };
 
   patches = [
diff --git a/pkgs/development/rocm-modules/rccl/default.nix b/pkgs/development/rocm-modules/rccl/default.nix
index b8fe44a4ee6e..f05efa2a139b 100644
--- a/pkgs/development/rocm-modules/rccl/default.nix
+++ b/pkgs/development/rocm-modules/rccl/default.nix
@@ -40,7 +40,7 @@ in
 # infiniband ib_peer_mem support isn't in the mainline kernel but is carried by some distros
 stdenv.mkDerivation (finalAttrs: {
   pname = "rccl${clr.gpuArchSuffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rccl";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-3u7D3Gre1n+4Lf+cK+RMfCUM9c46pXZjdhGOrwIKM0w=";
+    hash = "sha256-Kpobn0fR7/mXGVWYjNQ35sToRWLfOQTHRbjuSYj1of4=";
   };
 
   requiredSystemFeatures = [ "big-parallel" ]; # Very resource intensive LTO
diff --git a/pkgs/development/rocm-modules/rdc/default.nix b/pkgs/development/rocm-modules/rdc/default.nix
index aaa0104c94d3..86113a40e82d 100644
--- a/pkgs/development/rocm-modules/rdc/default.nix
+++ b/pkgs/development/rocm-modules/rdc/default.nix
@@ -49,7 +49,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdc";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rdc";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-oJS0fBeISpgjZkaMfFl/Yq7mPOsdaZDqiRjSPv7kT1Q=";
+    hash = "sha256-gF17mcbsqsL2K9pwTAVG9E6nVY4pi2lC88WyPa0xMes=";
   };
 
   patches = [
diff --git a/pkgs/development/rocm-modules/rocalution/default.nix b/pkgs/development/rocm-modules/rocalution/default.nix
index 08482070905f..f377b44bb81a 100644
--- a/pkgs/development/rocm-modules/rocalution/default.nix
+++ b/pkgs/development/rocm-modules/rocalution/default.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocalution";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocALUTION";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-UkXbcbhaTulCqW1FZHwTyUZLFSnj7WmLYqlPqu5m6YM=";
+    hash = "sha256-7ZlY0GVIsUJE8OOAkQwQ4pXNHKzgCQomQOET9+TKQN4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocblas/default.nix b/pkgs/development/rocm-modules/rocblas/default.nix
index 293cd0f966ee..d61f34b83e94 100644
--- a/pkgs/development/rocm-modules/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/rocblas/default.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocblas${clr.gpuArchSuffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocBLAS";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-obKypbYmnSeOtOr7g0pxOz02YfzZ0bGugTtznkeHz14=";
+    hash = "sha256-oY6yELFnpnDDksu63Go88TGLAgC64tUaPIbaRgD2qus=";
   };
 
   outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
@@ -137,9 +137,9 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (fetchpatch {
       name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
-      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/2850f22f80f90c9e498f520608a82989a4932ec3.patch";
-      hash = "sha256-SPsdEwGe+r8bQudkChRzBDAgu3tPQWFweZCgzh+4nOE=";
-      stripLen = 2;
+      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/49f21f3cfe7eb4b8ac724eef81fa2cae97a3c22e.patch";
+      hash = "sha256-vAVVpTwt49lGHu2YopR1X68v5LwFOjUYuSC4ucBpFGg=";
+      relative = "projects/rocblas";
     })
   ];
 
diff --git a/pkgs/development/rocm-modules/rocdbgapi/default.nix b/pkgs/development/rocm-modules/rocdbgapi/default.nix
index b856c57ebb71..a7d9e68dd8e6 100644
--- a/pkgs/development/rocm-modules/rocdbgapi/default.nix
+++ b/pkgs/development/rocm-modules/rocdbgapi/default.nix
@@ -47,7 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocdbgapi";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "ROCdbgapi";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-RwYZJPwGhNtSSvmSgy0AsNTc98cav0/u9jH5f93sB9M=";
+    hash = "sha256-KqvhwfIv8pbr8WbnfAKl71fg5yxbwYcpzZcGU9Htdkc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocfft/default.nix b/pkgs/development/rocm-modules/rocfft/default.nix
index 426faa1a9410..c33e74f0174b 100644
--- a/pkgs/development/rocm-modules/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/rocfft/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft${clr.gpuArchSuffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocFFT";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-1Ho3b5NmnzfLhDnvH6FECigs6OgpbJrxw4EnqKyaHA0=";
+    hash = "sha256-AFBV5tlhNYH9+d0KG7mCjSifKfRt+8c1ie5wASTiQXM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocgdb/default.nix b/pkgs/development/rocm-modules/rocgdb/default.nix
index debc2d12966f..ee2a1dc5a550 100644
--- a/pkgs/development/rocm-modules/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/rocgdb/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocgdb";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCgdb";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-LDVGO++voqwVMM6RcRtgbXTUvFLTyg/TFdSZanv5Xdc=";
+    hash = "sha256-oml/HLExnnjh7+axeWPZRWecpwK2BnzVOaGvXYhrxKs=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocm-cmake/default.nix b/pkgs/development/rocm-modules/rocm-cmake/default.nix
index 311a848863a0..e24d92c09d74 100644
--- a/pkgs/development/rocm-modules/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/rocm-cmake/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-cmake";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-cmake";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-im6UO0crO0Jc27zkTsdvJYPHit8IGlw/vDPGrmP1XqY=";
+    hash = "sha256-gY6jzIIN1pSXGbCMN6y35Q/VJgbIqWDRjD8aI/fc1L0=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/rocm-modules/rocm-comgr/default.nix b/pkgs/development/rocm-modules/rocm-comgr/default.nix
index ed824ad5a94d..76be666ae174 100644
--- a/pkgs/development/rocm-modules/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/rocm-comgr/default.nix
@@ -30,20 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # [Comgr] Extend ISA compatibility
     (fetchpatch {
-      sha256 = "sha256-dgow0kwSWM1TnkqWOZDRQrh5nuF8p5jbYyOLCpQsH4k=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/a439e4f37ce71de48d4a979594276e3be0e6278f.patch";
+      sha256 = "sha256-X2VPGigK582J+a/u2Kg74w25/+CTpVWU9D3Eqgnb2PU=";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
       relative = "amd/comgr";
     })
-    #[Comgr] Extend ISA compatibility for CCOB
+    # [Comgr] Extend ISA compatibility for CCOB
     (fetchpatch {
-      sha256 = "sha256-PCi0QHLiEQCTIYRtSSbhOjXANJ3zC3VLdMED1BEfQeg=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/fa80abb77d5ae6f8d89ab956e7ebda9c802a804f.patch";
+      sha256 = "sha256-/50I+PqxL3oaQMqg5vR7+ibUcXO1SvfXBdw/sybRt1o=";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch";
       relative = "amd/comgr";
     })
   ];
 
   postPatch = ''
-    substituteInPlace cmake/opencl_pch.cmake \
+    substituteInPlace cmake/opencl_header.cmake \
       --replace-fail "\''${CLANG_CMAKE_DIR}/../../../" "${llvm.clang-unwrapped.lib}"
   '';
 
diff --git a/pkgs/development/rocm-modules/rocm-core/default.nix b/pkgs/development/rocm-modules/rocm-core/default.nix
index 0902dc58ae60..153fb9593e40 100644
--- a/pkgs/development/rocm-modules/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/rocm-core/default.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-core";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-3WQPR7v7LRoo4ioCXzkUEqnJdXA3uxSgoZZQvEG5Gqg=";
+    hash = "sha256-AqD6MByFAtY6IzAFXdCrCANPXqROaGHybdKixv3NbXE=";
   };
 
   patches = [
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DROCM_VERSION=${finalAttrs.version}"
     "-DBUILD_ID=${finalAttrs.env.BUILD_ID}"
     "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_BINDIR=bin"
   ];
diff --git a/pkgs/development/rocm-modules/rocm-device-libs/default.nix b/pkgs/development/rocm-modules/rocm-device-libs/default.nix
index b66fe0bbe1f8..06a86f3a51d2 100644
--- a/pkgs/development/rocm-modules/rocm-device-libs/default.nix
+++ b/pkgs/development/rocm-modules/rocm-device-libs/default.nix
@@ -37,12 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./cmake.patch
-    (fetchpatch {
-      name = "cmake-4-compat-dont-set-cmp0053.patch";
-      url = "https://github.com/ROCm/llvm-project/commit/a18cc4c7cb51f94182b6018c7c73acde1b8ebddb.patch";
-      hash = "sha256-kp/Ld0IhjWgRbRR9R/CKdkI9ELvPkQSAMqPsAPFxzhM=";
-      relative = "amd/device-libs";
-    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocm-runtime/default.nix b/pkgs/development/rocm-modules/rocm-runtime/default.nix
index ed10cc0f993d..576125ea1163 100644
--- a/pkgs/development/rocm-modules/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/rocm-runtime/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-runtime";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCR-Runtime";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-gqe1trGc/Cu1XFA4aYjOzFurUgebLbdTHEJi4iw2+kk=";
+    hash = "sha256-6xELKQ/uqAoorsCR/H7d8iNK7LsVNsW2DRRZo5cU7UM=";
   };
 
   cmakeBuildType = "RelWithDebInfo";
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       # [PATCH] rocr: Extend HIP ISA compatibility check
       sha256 = "sha256-8r2Lb5lBfFaZC3knCxfXGcnkzNv6JxOKyJn2rD5gus4=";
-      url = "https://github.com/GZGavinZhao/rocm-systems/commit/c13cd118fcc8e0bc9ae8de62897542dca7352b71.patch";
+      url = "https://github.com/GZGavinZhao/rocm-systems/commit/dcef23cf896f4dcbc7ed81abeaa4ec2208dcdd8c.patch";
       relative = "projects/rocr-runtime";
     })
     (fetchpatch {
@@ -67,17 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ROCm/ROCR-Runtime/commit/41bfc66aef437a5b349f71105fa4b907cc7e17d5.patch";
       hash = "sha256-A7VhPR3eSsmjq2cTBSjBIz9i//WiNjoXm0EsRKtF+ns=";
     })
-    (fetchpatch {
-      # [PATCH] hsakmt: bump vgpr count for gfx1151 (#1807) (#1986)
-      # We apply only the change that adds a GFX_VERSION_GFX1151 define but
-      # *not* the default vgpr change which causes crashes on old kernels
-      # This was later partially reverted in # [PATCH] Revert "hsakmt: bump vgpr count for gfx1151 (#1807) (#1986)"
-      name = "rocr-runtime-gfx1151-vgpr.patch";
-      url = "https://github.com/ROCm/rocm-systems/commit/09ba45b3f43ec333a84a0ca178fcd1e3ea9400a9.patch";
-      relative = "projects/rocr-runtime";
-      includes = [ "libhsakmt/src/libhsakmt.h" ];
-      hash = "sha256-/V5i+sr88n7fK4yNjR/FpY0ZpiEG5xAD6Oq+9ZOikd4=";
-    })
     (fetchpatch {
       # [PATCH] hsakmt: Expose and use CWSR and Control stack sizes (#2200)
       # Fixes potential mismatches between stack sizes configured in amdgpu kernel module
diff --git a/pkgs/development/rocm-modules/rocm-smi/default.nix b/pkgs/development/rocm-modules/rocm-smi/default.nix
index 838d6c81977e..4f14eb134c04 100644
--- a/pkgs/development/rocm-modules/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/rocm-smi/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-smi";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm_smi_lib";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-/3to1+45n+D8snwrFVhApSMWp/rIXmTFK+BiA0mcKZo=";
+    hash = "sha256-IeOutA/Mpt/75VpdcfPnZrWvx6GG/JLaQNfBrNKb+Mw=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocminfo/default.nix b/pkgs/development/rocm-modules/rocminfo/default.nix
index 0e9b2301b4ab..7a83e147b890 100644
--- a/pkgs/development/rocm-modules/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/rocminfo/default.nix
@@ -12,14 +12,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "7.1.1";
+  version = "7.2.0";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocminfo";
     rev = "rocm-${finalAttrs.version}";
-    sha256 = "sha256-SuW34m2ep69+dj1rb0vqfQcK83FBtjlMLqSMCUZltU4=";
+    sha256 = "sha256-Md91iH2YWU7ziNE//xxKuk2RrXdujO9mY6SZY5R9TqA=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/rocm-modules/rocmlir/default.nix b/pkgs/development/rocm-modules/rocmlir/default.nix
index 47b5ae1ff3d2..ac6e997d5b9e 100644
--- a/pkgs/development/rocm-modules/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/rocmlir/default.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocmlir${suffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocMLIR";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-A9vUvsEZrZlNEW4cscF66L48rJQ1zJYmIzwXQ2QzJ3s=";
+    hash = "sha256-gg37odxZETpH7HqY+44KQta6f0vxfcxhzMAqxU6vicY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocprim/default.nix b/pkgs/development/rocm-modules/rocprim/default.nix
index 10df2cbb347f..c416214daa39 100644
--- a/pkgs/development/rocm-modules/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/rocprim/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprim";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocPRIM";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-/O6aEF23IaUSVzEDRqIlpYpxNCSTa/CwVDgXOhvTrQc=";
+    hash = "sha256-/6x4S8W4MbWY+M2b46Tmebj2echBIs31OnKq+50M21M=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
index 821a4d9de569..c586a894845a 100644
--- a/pkgs/development/rocm-modules/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-register";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocprofiler-register";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-XlBz5rDMvnPxyCiqpEpIUWzbHJ1BbMzeCJTrP5kKf+w=";
+    hash = "sha256-6jr6dfmCjeP5PCNfLDMmh8IO9Hxz6RvLlacNwIWQduQ=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/rocm-modules/rocprofiler/default.nix b/pkgs/development/rocm-modules/rocprofiler/default.nix
index 9fa4f70b1138..e9259c045b9b 100644
--- a/pkgs/development/rocm-modules/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler/default.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocprofiler";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-V+E+6D/mBW/NVdHSBVUVMG5Z/QOF73vfZ5rryW2VBtI=";
+    hash = "sha256-W32VAdtZdFmkHeUwyHIIHk8yRnABq6gUaHLZ9Bj8kYI=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/rocm-modules/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/rocr-debug-agent/default.nix
index f829f9e5a090..c2805349d87e 100644
--- a/pkgs/development/rocm-modules/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/rocr-debug-agent/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocr-debug-agent";
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocr_debug_agent";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-zW92HyK4nGcDaJxmBaHeURAivs6dU059WxaywL6dAk4=";
+    hash = "sha256-w2Zg4kpuKy68DkVGsBTUsjRZoV/Y/Z3Q8s0oSIR3Ask=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocrand/default.nix b/pkgs/development/rocm-modules/rocrand/default.nix
index b4ac228ef5f0..83b1a77600e0 100644
--- a/pkgs/development/rocm-modules/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/rocrand/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocrand${clr.gpuArchSuffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocRAND";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-QhHxpjr3SqeSSMS4QmnDq8zIxEeUtrgwb9JG84jfJgY=";
+    hash = "sha256-BX1A74ZBXE0fqYqA7WijezCezUOpEciUm6k2vhFQlA4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocsolver/default.nix b/pkgs/development/rocm-modules/rocsolver/default.nix
index bf19c63e8dfe..2e91b9b157e1 100644
--- a/pkgs/development/rocm-modules/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/rocsolver/default.nix
@@ -37,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsolver${clr.gpuArchSuffix}";
-  version = "7.1.0";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocSOLVER";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-U5RrV90UZiIUgLYleLJ6rFHWRFMQNyh3zezRusj7T0M=";
+    hash = "sha256-aCmNTF8P0Y7piPkRnu/+DWFhTd7X8mDcaQpotfw/4hM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/rocsparse/default.nix b/pkgs/development/rocm-modules/rocsparse/default.nix
index c6bfded26eb0..3eb12cc60ad7 100644
--- a/pkgs/development/rocm-modules/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/rocsparse/default.nix
@@ -7,6 +7,7 @@
   cmake,
   rocm-cmake,
   rocprim,
+  rocblas,
   clr,
   gfortran,
   gtest,
@@ -19,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsparse${clr.gpuArchSuffix}";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -35,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocSPARSE";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-ZNeFslIQZlFCNqWHmrpcxDuOvVu1cjiEd8b6ZNXcZzo=";
+    hash = "sha256-jmrX1a09DlQTkuXwkrInt9pKX5pk3oCO88S0pKXXhO0=";
   };
 
   nativeBuildInputs = [
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     rocprim
+    rocblas
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
     gtest
diff --git a/pkgs/development/rocm-modules/rocthrust/default.nix b/pkgs/development/rocm-modules/rocthrust/default.nix
index 74f7c0f24a6e..2887e5789a9b 100644
--- a/pkgs/development/rocm-modules/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/rocthrust/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocthrust";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocThrust";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-Gncy0wvN8M4JSmnjbxaED+M9rLo4A/7LCCq/6temiZU=";
+    hash = "sha256-BDxFeCR2FfZI+TGMi2jBDHORCoAnFwk8WGGKMckCkmU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/roctracer/default.nix b/pkgs/development/rocm-modules/roctracer/default.nix
index cfd1045e3ab8..c6326d3b7e63 100644
--- a/pkgs/development/rocm-modules/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/roctracer/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/rocwmma/default.nix b/pkgs/development/rocm-modules/rocwmma/default.nix
index 929df7d207d0..16637ef0c3b3 100644
--- a/pkgs/development/rocm-modules/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/rocwmma/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocwmma";
-  version = "7.1.1";
+  version = "7.2.0";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocWMMA";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-6hvdq3J8UhldcyNqXxi9UEF+P0RgG8o5YdIZLzvpgXw=";
+    hash = "sha256-O+P+pobPnlKnmJQylFp/qUQLE1kJKbxjMWyGS6lc3Mo=";
   };
 
   patches = lib.optionals (buildTests || buildBenchmarks) [
diff --git a/pkgs/development/rocm-modules/rpp/default.nix b/pkgs/development/rocm-modules/rpp/default.nix
index 7fd682a066d7..8a2f54277b38 100644
--- a/pkgs/development/rocm-modules/rpp/default.nix
+++ b/pkgs/development/rocm-modules/rpp/default.nix
@@ -29,13 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
         "cpu"
     );
 
-  version = "7.1.1";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rpp";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-ZlJRV57ybPsczvoWwd5vr2n7EKje0vj2GJYsvVY+qas=";
+    hash = "sha256-mET9nZReO3BrNZkcNeB7hOwIQaVZ8OD7lPD3b1Jot2k=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/tensile/default.nix b/pkgs/development/rocm-modules/tensile/default.nix
index 306174ddf1d4..954b0c51cbe8 100644
--- a/pkgs/development/rocm-modules/tensile/default.nix
+++ b/pkgs/development/rocm-modules/tensile/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "tensile";
-  version = "7.1.1";
+  version = "7.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "Tensile";
     rev = "rocm-${version}";
-    hash = "sha256-uYLlbtXrc8m8/RpMbP7WaS7VYGIUm2LHYzv00DZAzvE=";
+    hash = "sha256-pTuEeu+0E+RlpdeFho0mJmx/V/tou/ZRLYX9KoWEPpA=";
   };
 
   # TODO: It should be possible to run asm caps test ONCE for all supported arches
@@ -58,8 +58,9 @@ buildPythonPackage rec {
     ./tensile-create-library-dont-copy-twice.diff
     (fetchpatch {
       # [PATCH] Extend Tensile HIP ISA compatibility
-      sha256 = "sha256-d+fVf/vz+sxGqJ96vuxe0jRMgbC5K6j5FQ5SJ1e3Sl8=";
-      url = "https://github.com/GZGavinZhao/Tensile/commit/855cb15839849addb0816a6dde45772034a3e41f.patch";
+      sha256 = "sha256-ZHXNYSeLkhhNDaIfdqQm68Pxmh1shUL7mAVmh8/I6Xk=";
+      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/1f7135dfc0cdb175c8f0e5eb71b2d24699942873.patch";
+      relative = "shared/tensile";
     })
   ];
 
