From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/59] rocmPackages_10: copy Tensile and rocBLAS from rocmPackages
Date: Tue, 27 Oct 2026 04:26:35 +0000
Message-ID: <579523.patch.69b36ec747db@nixpkgs.nixlore.dev>
In-Reply-To: <579523@nixpkgs.nixlore.dev>
References: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523/commits/69b36ec747dbea6a51f469b854dac0411cfe04df
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verbatim copies of the rocmPackages (ROCm 7.2.4) expressions for
tensile, rocblas, not yet part of the rocmPackages_10 scope. The
following commits update each one to ROCm 10.1, so their diffs read
against 7.2.4.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/10/rocblas/default.nix       | 208 ++++++++++++++++++
 .../10/rocblas/hiplaslt-unstable-compat.patch |  99 +++++++++
 .../rocm-modules/10/tensile/default.nix       |  96 ++++++++
 ...ensile-create-library-dont-copy-twice.diff |  20 ++
 .../tensile-solutionstructs-perf-fix.diff     |  48 ++++
 5 files changed, 471 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/rocblas/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/rocblas/hiplaslt-unstable-compat.patch
 create mode 100644 pkgs/development/rocm-modules/10/tensile/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/tensile/tensile-create-library-dont-copy-twice.diff
 create mode 100644 pkgs/development/rocm-modules/10/tensile/tensile-solutionstructs-perf-fix.diff

diff --git a/pkgs/development/rocm-modules/10/rocblas/default.nix b/pkgs/development/rocm-modules/10/rocblas/default.nix
new file mode 100644
index 000000000000..0e9d0485a2c6
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocblas/default.nix
@@ -0,0 +1,208 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+  clr,
+  diffutils,
+  python3,
+  tensile,
+  boost,
+  msgpack-cxx,
+  libxml2,
+  gtest,
+  gfortran,
+  openmp,
+  gitMinimal,
+  amd-blis,
+  zstd,
+  roctracer,
+  hipblas-common,
+  hipblaslt,
+  python3Packages,
+  rocm-smi,
+  pkg-config,
+  removeReferencesTo,
+  buildTensile ? true,
+  buildTests ? true,
+  buildBenchmarks ? true,
+  tensileSepArch ? true,
+  tensileLazyLib ? true,
+  withHipBlasLt ? true,
+  gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
+}:
+
+let
+  gpuTargets' = lib.concatStringsSep ";" gpuTargets;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocblas${clr.gpuArchSuffix}";
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-libraries";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocblas"
+      "shared"
+    ];
+    hash = "sha256-wrjcr2ASSF+bk5atjvKfIYSbg+vevo/a2W2ca9Nft/4=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocblas";
+
+  outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
+
+  nativeBuildInputs = [
+    cmake
+    # no ninja, it buffers console output and nix times out long periods of no output
+    rocm-cmake
+    clr
+    gitMinimal
+    pkg-config
+    removeReferencesTo
+  ]
+  ++ lib.optionals buildTensile [
+    tensile
+  ];
+
+  buildInputs = [
+    python3
+    hipblas-common
+    roctracer
+    openmp
+    amd-blis
+  ]
+  ++ lib.optionals withHipBlasLt [
+    hipblaslt
+  ]
+  ++ lib.optionals buildTensile [
+    zstd
+    msgpack-cxx
+    libxml2
+    python3Packages.msgpack
+    python3Packages.zstandard
+  ]
+  ++ lib.optionals (buildTests || buildBenchmarks) [
+    gtest
+    gfortran
+    rocm-smi
+  ]
+  ++ lib.optionals (buildTensile || buildTests || buildBenchmarks) [
+    python3Packages.pyyaml
+  ];
+
+  env.CXXFLAGS = "-fopenmp -I${lib.getDev boost}/include -I${hipblas-common}/include -I${roctracer}/include";
+  # Fails to link tests with undefined symbol: cblas_*
+  env.LDFLAGS =
+    "-Wl,--as-needed -lzstd" + lib.optionalString (buildTests || buildBenchmarks) " -lcblas";
+  env.TENSILE_ROCM_ASSEMBLER_PATH = "${stdenv.cc}/bin/clang++";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "Boost_INCLUDE_DIR" "${lib.getDev boost}/include") # msgpack FindBoost fails to find boost
+    (lib.cmakeFeature "CMAKE_EXECUTE_PROCESS_COMMAND_ECHO" "STDERR")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getBin gfortran}/bin/gfortran")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER_AR" "${lib.getBin gfortran}/bin/ar")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER_RANLIB" "${lib.getBin gfortran}/bin/ranlib")
+    (lib.cmakeFeature "python" "python3")
+    (lib.cmakeFeature "SUPPORTED_TARGETS" gpuTargets')
+    (lib.cmakeFeature "AMDGPU_TARGETS" gpuTargets')
+    (lib.cmakeFeature "GPU_TARGETS" gpuTargets')
+    (lib.cmakeBool "BUILD_WITH_TENSILE" buildTensile)
+    (lib.cmakeBool "ROCM_SYMLINK_LIBS" false)
+    (lib.cmakeFeature "ROCBLAS_TENSILE_LIBRARY_DIR" "lib/rocblas")
+    (lib.cmakeBool "BUILD_WITH_HIPBLASLT" withHipBlasLt)
+    (lib.cmakeBool "BUILD_CLIENTS_TESTS" buildTests)
+    (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" buildBenchmarks)
+    (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" buildBenchmarks)
+    (lib.cmakeBool "BUILD_OFFLOAD_COMPRESS" true)
+    # # Temporarily set variables to work around upstream CMakeLists issue
+    # # Can be removed once https://github.com/ROCm/rocm-cmake/issues/121 is fixed
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ]
+  ++ lib.optionals buildTensile [
+    "-DCPACK_SET_DESTDIR=OFF"
+    "-DLINK_BLIS=ON"
+    "-DBLAS_LIBRARY=${amd-blis}/lib/libblis-mt.so"
+    "-DBLIS_INCLUDE_DIR=${amd-blis}/include/blis/"
+    "-DBLA_PREFER_PKGCONFIG=ON"
+    "-DTensile_CODE_OBJECT_VERSION=default"
+    "-DTensile_LOGIC=asm_full"
+    "-DTensile_LIBRARY_FORMAT=msgpack"
+    (lib.cmakeBool "BUILD_WITH_PIP" false)
+    (lib.cmakeBool "Tensile_SEPARATE_ARCHITECTURES" tensileSepArch)
+    (lib.cmakeBool "Tensile_LAZY_LIBRARY_LOADING" tensileLazyLib)
+  ];
+
+  patches = [
+    (fetchpatch {
+      name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
+      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/49f21f3cfe7eb4b8ac724eef81fa2cae97a3c22e.patch";
+      hash = "sha256-vAVVpTwt49lGHu2YopR1X68v5LwFOjUYuSC4ucBpFGg=";
+      relative = "projects/rocblas";
+    })
+  ];
+
+  # Pass $NIX_BUILD_CORES to Tensile
+  postPatch = ''
+    substituteInPlace cmake/build-options.cmake \
+      --replace-fail 'Tensile_CPU_THREADS ""' 'Tensile_CPU_THREADS "$ENV{NIX_BUILD_CORES}"'
+  ''
+  # Workaround: libblis detection uses broken absolute paths
+  # TODO: upstream a proper fix
+  + ''
+    substituteInPlace clients/CMakeLists.txt \
+      --replace-fail "if ( NOT WIN32 )" "if(OFF)" \
+      --replace-fail "else() # WIN32" "elseif(OFF)"
+  ''
+  # Fixes sh: line 1: /usr/bin/diff: No such file or directory
+  # /build/source/clients/gtest/../include/testing_logging.hpp:1117: Failure
+  + lib.optionalString buildTests ''
+    substituteInPlace clients/include/testing_logging.hpp \
+      --replace-fail "/usr/bin/diff" "${lib.getExe' diffutils "diff"}"
+  '';
+
+  postInstall =
+    # tensile isn't needed at runtime and pulls in ~400MB of python deps
+    ''
+      remove-references-to -t ${tensile} \
+        "$out/lib/librocblas.so."*
+    ''
+    + lib.optionalString buildBenchmarks ''
+      moveToOutput "bin/*-tune" "$benchmark"
+      moveToOutput "bin/*-bench" "$benchmark"
+      moveToOutput "bin/*example*" "$benchmark"
+      cp "$out/bin/"*.{yaml,txt} "$benchmark/bin"
+    ''
+    + lib.optionalString buildTests ''
+      moveToOutput "bin/*test*" "$test"
+      cp "$out/bin/"*.{yaml,txt} "$test/bin"
+    ''
+    + ''
+      if [ -d $out/bin ]; then
+        rm $out/bin/*.{yaml,txt} || true
+        rmdir $out/bin
+      fi
+    '';
+
+  passthru = {
+    amdgpu_targets = gpuTargets';
+    updateScript = rocmUpdateScript { inherit finalAttrs; };
+  };
+
+  enableParallelBuilding = true;
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = {
+    description = "BLAS implementation for ROCm platform";
+    homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/projects/rocblas";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocblas/hiplaslt-unstable-compat.patch b/pkgs/development/rocm-modules/10/rocblas/hiplaslt-unstable-compat.patch
new file mode 100644
index 000000000000..4d8c885c8d39
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocblas/hiplaslt-unstable-compat.patch
@@ -0,0 +1,99 @@
+diff --git a/library/src/hipblaslt_host.cpp b/library/src/hipblaslt_host.cpp
+index 8080070c..97d5216e 100644
+--- a/library/src/hipblaslt_host.cpp
++++ b/library/src/hipblaslt_host.cpp
+@@ -155,22 +155,22 @@ namespace
+                                  hipblaslt_compute_type<Tc>);
+ 
+         hipblaslt_ext::GemmProblemType problemType;
+-        problemType.op_a         = (hipblasOperation_t)prob.trans_a;
+-        problemType.op_b         = (hipblasOperation_t)prob.trans_b;
+-        problemType.type_a       = hipblaslt_datatype<TiA>;
+-        problemType.type_b       = hipblaslt_datatype<TiB>;
+-        problemType.type_c       = hipblaslt_datatype<To>;
+-        problemType.type_d       = hipblaslt_datatype<To>;
+-        problemType.type_compute = hipblaslt_compute_type<Tc>;
++        problemType.setOpA((hipblasOperation_t)prob.trans_a);
++        problemType.setOpB((hipblasOperation_t)prob.trans_b);
++        problemType.setTypeA(hipblaslt_datatype<TiA>);
++        problemType.setTypeB(hipblaslt_datatype<TiB>);
++        problemType.setTypeC(hipblaslt_datatype<To>);
++        problemType.setTypeD(hipblaslt_datatype<To>);
++        problemType.setTypeCompute(hipblaslt_compute_type<Tc>);
+ 
+         hipblaslt_ext::GemmEpilogue epilogue;
+         hipblaslt_ext::GemmInputs   inputs;
+-        inputs.a     = (void*)(prob.A + prob.buffer_offset_a);
+-        inputs.b     = (void*)(prob.B + prob.buffer_offset_b);
+-        inputs.c     = (void*)(prob.C + prob.buffer_offset_c);
+-        inputs.d     = (void*)(prob.D + prob.buffer_offset_d);
+-        inputs.alpha = (void*)prob.alpha;
+-        inputs.beta  = (void*)prob.beta;
++        inputs.setA((void*)(prob.A + prob.buffer_offset_a));
++        inputs.setB((void*)(prob.B + prob.buffer_offset_b));
++        inputs.setC((void*)(prob.C + prob.buffer_offset_c));
++        inputs.setD((void*)(prob.D + prob.buffer_offset_d));
++        inputs.setAlpha((void*)prob.alpha);
++        inputs.setBeta((void*)prob.beta);
+ 
+         gemm.setProblem(prob.m,
+                         prob.n,
+@@ -214,13 +214,13 @@ namespace
+                                         hipblaslt_compute_type<Tc>);
+ 
+         hipblaslt_ext::GemmProblemType problemType;
+-        problemType.op_a         = (hipblasOperation_t)prob.trans_a;
+-        problemType.op_b         = (hipblasOperation_t)prob.trans_b;
+-        problemType.type_a       = hipblaslt_datatype<TiA>;
+-        problemType.type_b       = hipblaslt_datatype<TiB>;
+-        problemType.type_c       = hipblaslt_datatype<To>;
+-        problemType.type_d       = hipblaslt_datatype<To>;
+-        problemType.type_compute = hipblaslt_compute_type<Tc>;
++        problemType.setOpA((hipblasOperation_t)prob.trans_a);
++        problemType.setOpB((hipblasOperation_t)prob.trans_b);
++        problemType.setTypeA(hipblaslt_datatype<TiA>);
++        problemType.setTypeB(hipblaslt_datatype<TiB>);
++        problemType.setTypeC(hipblaslt_datatype<To>);
++        problemType.setTypeD(hipblaslt_datatype<To>);
++        problemType.setTypeCompute(hipblaslt_compute_type<Tc>);
+ 
+         std::vector<int64_t>                     Ms(prob.batch_count);
+         std::vector<int64_t>                     Ns(prob.batch_count);
+@@ -251,12 +251,12 @@ namespace
+             stridecs[batch]     = prob.batch_stride_c;
+             strideds[batch]     = prob.batch_stride_d;
+             batch_counts[batch] = 1;
+-            inputs[batch].a     = (void*)(prob.batch_A[batch] + prob.buffer_offset_a);
+-            inputs[batch].b     = (void*)(prob.batch_B[batch] + prob.buffer_offset_b);
+-            inputs[batch].c     = (void*)(prob.batch_C[batch] + prob.buffer_offset_c);
+-            inputs[batch].d     = (void*)(prob.batch_D[batch] + prob.buffer_offset_d);
+-            inputs[batch].alpha = (void*)prob.alpha;
+-            inputs[batch].beta  = (void*)prob.beta;
++            inputs[batch].setA((void*)(prob.batch_A[batch] + prob.buffer_offset_a));
++            inputs[batch].setB((void*)(prob.batch_B[batch] + prob.buffer_offset_b));
++            inputs[batch].setC((void*)(prob.batch_C[batch] + prob.buffer_offset_c));
++            inputs[batch].setD((void*)(prob.batch_D[batch] + prob.buffer_offset_d));
++            inputs[batch].setAlpha((void*)prob.alpha);
++            inputs[batch].setBeta((void*)prob.beta);
+         }
+ 
+         gemm.setProblem(Ms,
+diff --git a/library/src/tensile_host.cpp b/library/src/tensile_host.cpp
+index 1b1289f3..ed463725 100644
+--- a/library/src/tensile_host.cpp
++++ b/library/src/tensile_host.cpp
+@@ -271,14 +271,6 @@ namespace
+         {
+             return Tensile::LazyLoadingInit::gfx90a;
+         }
+-        else if(deviceString.find("gfx940") != std::string::npos)
+-        {
+-            return Tensile::LazyLoadingInit::gfx940;
+-        }
+-        else if(deviceString.find("gfx941") != std::string::npos)
+-        {
+-            return Tensile::LazyLoadingInit::gfx941;
+-        }
+         else if(deviceString.find("gfx942") != std::string::npos)
+         {
+             return Tensile::LazyLoadingInit::gfx942;
diff --git a/pkgs/development/rocm-modules/10/tensile/default.nix b/pkgs/development/rocm-modules/10/tensile/default.nix
new file mode 100644
index 000000000000..ee84ccc4eabe
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/tensile/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  rocmUpdateScript,
+  buildPythonPackage,
+  pytestCheckHook,
+  setuptools,
+  distro,
+  pyyaml,
+  msgpack,
+  pandas,
+  joblib,
+  filelock,
+  clr,
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tensile";
+  version = "7.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-libraries";
+    tag = "rocm-${finalAttrs.version}";
+    sparseCheckout = [
+      "shared/tensile"
+      "shared"
+    ];
+    hash = "sha256-sYudPiEPGeZLmf6+3XfQDZqRXiKgRsGPucApzYwlGV8=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/shared/tensile";
+
+  # TODO: It should be possible to run asm caps test ONCE for all supported arches
+  # We currently disable the test because it's slow and runs each time tensile launches
+  postPatch = ''
+    substituteInPlace Tensile/Common.py \
+      --replace-fail 'if globalParameters["AssemblerPath"] is not None:' "if False:"
+    # Add an assert that the fallback 9,0,0 is supported before setting the kernel to it
+    # If it's not detected as supported we have an issue with compiler paths or the compiler is broken
+    # and it's better to stop immediately
+    substituteInPlace Tensile/KernelWriter.py \
+      --replace-fail '= (9,0,0)' '= (9,0,0);assert(globalParameters["AsmCaps"][(9,0,0)]["SupportedISA"])'
+    find . -type f -iname "*.sh" -exec chmod +x {} \;
+    patchShebangs Tensile
+  '';
+
+  buildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    pyyaml
+    msgpack
+    pandas
+    joblib
+    distro
+    rich
+  ];
+
+  patches = [
+    ./tensile-solutionstructs-perf-fix.diff
+    ./tensile-create-library-dont-copy-twice.diff
+    (fetchpatch {
+      # [PATCH] Extend Tensile HIP ISA compatibility
+      hash = "sha256-ZHXNYSeLkhhNDaIfdqQm68Pxmh1shUL7mAVmh8/I6Xk=";
+      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/1f7135dfc0cdb175c8f0e5eb71b2d24699942873.patch";
+      relative = "shared/tensile";
+    })
+  ];
+
+  doCheck = false; # Too many errors, not sure how to set this up properly
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    filelock
+    clr
+  ];
+
+  env = {
+    dontCheckPythonMetadata = true;
+    ROCM_PATH = "${clr}";
+  };
+
+  pythonImportsCheck = [ "Tensile" ];
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "GEMMs and tensor contractions";
+    homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/shared/tensile";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/tensile/tensile-create-library-dont-copy-twice.diff b/pkgs/development/rocm-modules/10/tensile/tensile-create-library-dont-copy-twice.diff
new file mode 100644
index 000000000000..2b680241d9e4
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/tensile/tensile-create-library-dont-copy-twice.diff
@@ -0,0 +1,20 @@
+diff --git a/Tensile/TensileCreateLibrary.py b/Tensile/TensileCreateLibrary.py
+index a1644606..c6ca2882 100644
+--- a/Tensile/TensileCreateLibrary.py
++++ b/Tensile/TensileCreateLibrary.py
+@@ -852,9 +852,14 @@ def copyStaticFiles(outputPath=None):
+         "KernelHeader.h",
+     ]
+ 
++    import filecmp
+     for fileName in libraryStaticFiles:
+         # copy file
+-        shutil.copy(os.path.join(globalParameters["SourcePath"], fileName), outputPath)
++        # no need to copy twice if it has already been copied
++        src = os.path.join(globalParameters["SourcePath"], fileName)
++        dst = os.path.join(outputPath, os.path.basename(src))
++        if not os.path.isfile(dst) or not filecmp.cmp(src, dst):
++            shutil.copyfile(src, dst)
+ 
+     return libraryStaticFiles
+ 
diff --git a/pkgs/development/rocm-modules/10/tensile/tensile-solutionstructs-perf-fix.diff b/pkgs/development/rocm-modules/10/tensile/tensile-solutionstructs-perf-fix.diff
new file mode 100644
index 000000000000..7157238042ec
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/tensile/tensile-solutionstructs-perf-fix.diff
@@ -0,0 +1,48 @@
+diff --git a/Tensile/SolutionStructs.py b/Tensile/SolutionStructs.py
+index f663c6f1..17bcf897 100644
+--- a/Tensile/SolutionStructs.py
++++ b/Tensile/SolutionStructs.py
+@@ -4828,24 +4828,26 @@ class Solution(collections.abc.Mapping):
+   # create a dictionary of lists of parameter values
+   @staticmethod
+   def getSerialNaming(objs):
++    valid_params = sorted(validParameters.keys())
+     data = {}
+-    for objIdx in range(0, len(objs)):
+-      obj = objs[objIdx]
+-      for paramName in sorted(obj.keys()):
+-        if paramName in list(validParameters.keys()):
+-          paramValue = obj[paramName]
+-          if paramName in data:
+-            if paramValue not in data[paramName]:
+-              data[paramName].append(paramValue)
+-          else:
+-            data[paramName] = [ paramValue ]
+-    maxObjs = 1
+-    for paramName in data:
+-      if not isinstance(data[paramName][0],dict):
+-        data[paramName] = sorted(data[paramName])
+-      maxObjs *= len(data[paramName])
+-    numDigits = len(str(maxObjs))
+-    return [ data, numDigits ]
++
++    objs = [getattr(obj, "_state", obj) for obj in objs]
++
++    for param in valid_params:
++      d = []
++      for obj in objs:
++        if param in obj:
++          v = obj[param]
++          if v not in d:
++            d.append(v)
++      if len(d):
++        if not isinstance(d[0], dict): d.sort()
++        data[param] = d
++
++    # Calculate max objects using prod() from math module
++    max_objs = math.prod(len(values) for values in data.values())
++    num_digits = len(str(max_objs))
++    return data, num_digits
+ 
+   ########################################
+   # Get Name Serial
\ No newline at end of file
