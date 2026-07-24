From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] python3Packages.triton: separate generators from installed JIT tools
Date: Fri, 24 Jul 2026 02:02:55 +0000
Message-ID: <545092.patch.a05f36bb9a7a@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/a05f36bb9a7a9ec3af4973c036f9e238f4fe4038
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run generators on BUILD while retaining HOST LLVM libraries and installed JIT compilers. Pass CMake arguments through the native setup interface and retain explicit CUDA tool paths.

Assisted-by: Codex
---
 pkgs/by-name/tr/triton-llvm/package.nix       |   5 +-
 .../0004-nvidia-allow-static-ptxas-path.patch |  13 ---
 .../python-modules/triton/default.nix         | 106 +++++++++++-------
 .../triton/inject-nix-cmakeFlags.patch        |  16 ---
 .../triton/runtime-compiler-test.nix          |  30 +++++
 5 files changed, 101 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
 delete mode 100644 pkgs/development/python-modules/triton/inject-nix-cmakeFlags.patch
 create mode 100644 pkgs/development/python-modules/triton/runtime-compiler-test.nix

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 0a21d737a44a..652479018677 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -59,9 +59,10 @@ let
 
   # This LLVM version can't seem to find pygments/pyyaml,
   # but a later update will likely fix this (triton-2.1.0)
+  # Select the build interpreter before calling the unspliced environment constructor.
   python =
     if buildTests then
-      python3Packages.python.withPackages (
+      python3Packages.python.pythonOnBuildForHost.withPackages (
         p: with p; [
           psutil
           pygments
@@ -99,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1sWaezAmvrPbrYVh2CLgtPEjkDiZBQkNymp18Eosbd0=";
   };
 
-  patches = llvmPackages_23.llvm.initializationPatches;
+  patches = llvmPackages_23.llvm.initializationPatches ++ llvmPackages_23.llvm.exegesisProbePatches;
 
   patchFlags = [
     "-p1"
diff --git a/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch b/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
deleted file mode 100644
index 17f13dae2139..000000000000
--- a/pkgs/development/python-modules/triton/0004-nvidia-allow-static-ptxas-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/python/triton/knobs.py b/python/triton/knobs.py
-index 161f739bd..047b19d69 100644
---- a/python/triton/knobs.py
-+++ b/python/triton/knobs.py
-@@ -208,6 +208,8 @@ class env_nvidia_tool(env_base[str, NvidiaTool]):
-         else:
-             paths = [self.default_path]
- 
-+        import shlex
-+        paths.extend(shlex.split("@nixpkgsExtraBinaryPaths@"))
-         for path in paths:
-             if tool := NvidiaTool.from_path(path):
-                 return tool
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index e6491e36991f..9e9566c336ce 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
   stdenv,
+  pkgsHostHost,
   config,
   buildPythonPackage,
+  callPackage,
   fetchFromGitHub,
   pythonAtLeast,
 
@@ -44,9 +46,17 @@
 }:
 
 let
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  # The build compiler runs on BUILD; the installed JIT compiles and loads C
+  # extensions on HOST. Select that compiler's HOST/HOST role explicitly.
+  runtimeCC =
+    if lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform then
+      stdenv.cc
+    else
+      pkgsHostHost.targetPackages.stdenv.cc;
+  runtimeCCExe = lib.getExe' runtimeCC "${runtimeCC.targetPrefix}cc";
+  runtimeCXXExe = lib.getExe' runtimeCC "${runtimeCC.targetPrefix}c++";
 in
-buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
+buildPythonPackage (finalAttrs: {
   pname = "triton";
   version = "3.8.0";
   pyproject = true;
@@ -65,18 +75,15 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     })
     (replaceVars ./0002-nvidia-driver-short-circuit-before-ldconfig.patch {
       libcudaStubsDir =
-        if cudaSupport then "${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs" else null;
+        if cudaSupport then
+          "${lib.getOutput cudaPackages.cuda_cudart.outputStubs cudaPackages.cuda_cudart}/lib/stubs"
+        else
+          null;
     })
-
-    # Use our `cmakeFlags` instead and avoid downloading dependencies.
-    ./inject-nix-cmakeFlags.patch
   ]
   ++ lib.optionals cudaSupport [
     (replaceVars ./0003-nvidia-cudart-a-systempath.patch {
-      cudaToolkitIncludeDirs = "${lib.getInclude cudaPackages.cuda_cudart}/include";
-    })
-    (replaceVars ./0004-nvidia-allow-static-ptxas-path.patch {
-      nixpkgsExtraBinaryPaths = lib.escapeShellArgs [ (lib.getExe' cudaPackages.cuda_nvcc "ptxas") ];
+      cudaToolkitIncludeDirs = "${lib.getOutput cudaPackages.cuda_cudart.outputInclude cudaPackages.cuda_cudart}/include";
     })
   ];
 
@@ -116,7 +123,19 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
       substituteInPlace python/triton/runtime/build.py \
         --replace-fail \
           'cc = os.environ.get("CC")' \
-          'cc = os.environ.get("CC", "${lib.getExe' effectiveStdenv.cc "cc"}")'
+          'cc = os.environ.get("CC", "${runtimeCCExe}")' \
+        --replace-fail \
+          'cxx = os.environ.get("CXX")' \
+          'cxx = os.environ.get("CXX", "${runtimeCXXExe}")'
+    ''
+
+    # MLIRConfig selects its imported mlir-tblgen executable, which runs on HOST.
+    # Table generation runs on BUILD, while MLIR's libraries still target HOST.
+    + lib.optionalString (!(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'find_package(MLIR REQUIRED CONFIG PATHS ''${MLIR_DIR})' \
+          'find_package(MLIR REQUIRED CONFIG PATHS ''${MLIR_DIR})
+      set(MLIR_TABLEGEN_EXE "${lib.getExe' (llvm.__spliced.buildHost or llvm) "mlir-tblgen"}")'
     ''
 
     # triton will try dlopening libcublas.so at runtime
@@ -133,11 +152,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     cmake
     ninja
 
-    # Note for future:
-    # These *probably* should go in depsTargetTarget
-    # ...but we cannot test cross right now anyway
-    # because we only support cudaPackages on x86_64-linux atm
     lit
+    # Native tools, including mlir-tblgen, run during the build.
     llvm
 
     # Upstream's setup.py tries to write cache somewhere in ~/
@@ -152,6 +168,14 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     # https://cmake.org/cmake/help/latest/command/find_package.html
     # https://github.com/triton-lang/triton/blob/c3c476f357f1e9768ea4e45aa5c17528449ab9ef/third_party/amd/CMakeLists.txt#L6
     (lib.cmakeFeature "LLD_DIR" "${lib.getLib llvm}/lib/cmake/lld")
+  ]
+  ++ lib.optionals (!(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) [
+    (lib.cmakeFeature "LLVM_DIR" "${lib.getLib llvm}/lib/cmake/llvm")
+    (lib.cmakeFeature "MLIR_DIR" "${lib.getLib llvm}/lib/cmake/mlir")
+    (lib.cmakeFeature "Python3_INCLUDE_DIR" "${lib.getInclude python}/include/${python.libPrefix}")
+    # The NVIDIA backend compiles its GSan device runtime with the clang++ in
+    # LLVM_SYSPATH, which is HOST's LLVM here; that compiler runs on BUILD.
+    (lib.cmakeFeature "TRITON_GSAN_CLANGXX" (lib.getExe' (llvm.__spliced.buildHost or llvm) "clang++"))
   ];
 
   buildInputs = [
@@ -160,7 +184,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     ncurses
     pybind11
     zlib
-  ];
+  ]
+  ++ lib.optionals (!(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) [ llvm ];
 
   dependencies = [
     filelock
@@ -169,11 +194,17 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     setuptools
   ];
 
-  preConfigure =
-    # Ensure that the build process uses the requested number of cores
-    ''
-      export MAX_JOBS="$NIX_BUILD_CORES"
-    '';
+  preBuild = ''
+    export MAX_JOBS="$NIX_BUILD_CORES"
+    # setup.py configures CMake after preConfigure hooks have added their flags.
+    local tritonCmakeFlags=()
+    concatTo tritonCmakeFlags cmakeFlags cmakeFlagsArray
+    export TRITON_APPEND_CMAKE_ARGS="$(
+      ${python.pythonOnBuildForHost.interpreter} -c \
+        'import shlex, sys; print(shlex.join(sys.argv[1:]))' \
+        "''${tritonCmakeFlags[@]}"
+    )''${TRITON_APPEND_CMAKE_ARGS:+ $TRITON_APPEND_CMAKE_ARGS}"
+  '';
 
   # `examples/plugins` (an MLIR example dialect plugin and a unit-test helper lib) is built
   # unconditionally with the Python module and shipped into `triton/plugins/`.
@@ -181,6 +212,15 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   # fails the fixup phase.
   postInstall = ''
     rm -rf "$out/${python.sitePackages}/triton/plugins"
+  ''
+  + lib.optionalString cudaSupport ''
+    # Upstream resolves these tools relative to the installed NVIDIA backend.
+    local nvidiaBin="$out/${python.sitePackages}/triton/backends/nvidia/bin"
+    mkdir -p "$nvidiaBin"
+    ln -s ${lib.getExe' (lib.getOutput cudaPackages.cuda_nvcc.outputBin cudaPackages.cuda_nvcc) "ptxas"} "$nvidiaBin/ptxas"
+    ln -s ptxas "$nvidiaBin/ptxas-blackwell"
+    ln -s ${lib.getExe' (lib.getOutput cudaPackages.cuda_cuobjdump.outputBin cudaPackages.cuda_cuobjdump) "cuobjdump"} "$nvidiaBin/cuobjdump"
+    ln -s ${lib.getExe' (lib.getOutput cudaPackages.cuda_nvdisasm.outputBin cudaPackages.cuda_nvdisasm) "nvdisasm"} "$nvidiaBin/nvdisasm"
   '';
 
   env = {
@@ -193,14 +233,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
       # https://gist.github.com/SomeoneSerge/7d390b2b1313957c378e99ed57168219#file-gistfile0-txt-L1042
       "-Wno-stringop-overread"
     ];
-
-    # TODO: Unused because of how TRITON_OFFLINE_BUILD currently works (subject to change)
-    TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
-    TRITON_CUOBJDUMP_PATH = lib.getExe' cudaPackages.cuda_cuobjdump "cuobjdump";
-    TRITON_NVDISASM_PATH = lib.getExe' cudaPackages.cuda_nvdisasm "nvdisasm";
-    TRITON_CUDACRT_PATH = lib.getInclude cudaPackages.cuda_nvcc;
-    TRITON_CUDART_PATH = lib.getInclude cudaPackages.cuda_cudart;
-    TRITON_CUPTI_PATH = cudaPackages.cuda_cupti;
   };
 
   pythonRemoveDeps = [
@@ -228,7 +260,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
   passthru = {
     inherit cudaPackages;
-    gpuCheck = effectiveStdenv.mkDerivation {
+    gpuCheck = stdenv.mkDerivation {
       pname = "triton-pytest";
       inherit (triton) version src;
 
@@ -265,12 +297,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         # ...
         "test_print"
 
-        # This test ensures that the ptxas binary is available under .../site-packages/triton/backends/nvidia/bin/ptxas
-        # Usually, this is where the install script downloads and copies ptxas to.
-        # However, this is not the case here, as triton is built with TRITON_OFFLINE_BUILD=1
-        # and TRITON_PTXAS_PATH=<path_to_nix_store_ptxas>
-        "test_nvidia_tool"
-
         # Assertion `ctaLayout.getNumOutDims() == rank' failed in
         # TritonGPUAccelerateMatmul on Blackwell (compute capability 12.0).
         "test_batched_mxfp"
@@ -401,8 +427,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
             if __name__ == "__main__":
               if os.environ.get("HOME", None) == "/homeless-shelter":
                 os.environ["HOME"] = os.environ.get("TMPDIR", "/tmp")
-              if "CC" not in os.environ:
-                os.environ["CC"] = "${lib.getExe' effectiveStdenv.cc "cc"}"
               torch.manual_seed(0)
               size = 12345
               x = torch.rand(size, device='cuda')
@@ -412,6 +436,12 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
               assert output_torch.sub(output_triton).abs().max().item() < 1e-6
               print("Triton axpy: OK")
           '';
+    }
+    // lib.optionalAttrs (stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+      runtime-compilers = callPackage ./runtime-compiler-test.nix {
+        inherit python;
+        triton = finalAttrs.finalPackage;
+      };
     };
   };
 
diff --git a/pkgs/development/python-modules/triton/inject-nix-cmakeFlags.patch b/pkgs/development/python-modules/triton/inject-nix-cmakeFlags.patch
deleted file mode 100644
index 7d0757107b6d..000000000000
--- a/pkgs/development/python-modules/triton/inject-nix-cmakeFlags.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/setup.py b/setup.py
-index d8e0860291..bc09dada5a 100644
---- a/setup.py
-+++ b/setup.py
-@@ -476,6 +476,11 @@ class CMakeBuild(build_ext):
-             cmake_args.append("-DLLVM_EXTERNAL_LIT=" + lit_dir)
-         cmake_args.extend(thirdparty_cmake_args)
- 
-+        import json
-+
-+        nix_attrs_json = json.load(open(os.environ["NIX_ATTRS_JSON_FILE"]))
-+        cmake_args.extend(thirdparty_cmake_args + nix_attrs_json.get("cmakeFlags", []))
-+
-         # configuration
-         cfg = get_build_type()
-         build_args = ["--config", cfg]
diff --git a/pkgs/development/python-modules/triton/runtime-compiler-test.nix b/pkgs/development/python-modules/triton/runtime-compiler-test.nix
new file mode 100644
index 000000000000..40900acf5a1c
--- /dev/null
+++ b/pkgs/development/python-modules/triton/runtime-compiler-test.nix
@@ -0,0 +1,30 @@
+{
+  python,
+  runCommand,
+  triton,
+}:
+let
+  pythonEnv = python.withPackages (_: [ triton ]);
+in
+runCommand "${triton.name}-runtime-compilers" { } ''
+  mkdir -p "$out" "$TMPDIR/home" "$TMPDIR/bin"
+  env -i HOME="$TMPDIR/home" TMPDIR="$TMPDIR" PATH="$TMPDIR/bin" \
+    ${pythonEnv.interpreter} - "$out" <<'PYTHON'
+  import ctypes
+  from pathlib import Path
+  import shutil
+  import sys
+  from triton.runtime.build import compile_so_from_src
+
+  assert not any(shutil.which(tool) for tool in ("cc", "c++", "gcc", "g++", "clang", "clang++"))
+  for language in ("c", "c++"):
+      name = "answer_" + language.replace("+", "x")
+      source = (
+          '#include <sstream>\nextern "C" int answer() { std::ostringstream s; s << 42; return std::stoi(s.str()); }'
+          if language == "c++" else "int answer(void) { return 42; }"
+      )
+      library = compile_so_from_src(source, name, language=language)
+      assert ctypes.CDLL(library).answer() == 42
+      Path(sys.argv[1], name).touch()
+  PYTHON
+''
