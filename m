From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycuda: add maintainers and clean up
Date: Tue, 25 Nov 2025 20:12:13 +0000
Message-ID: <465047.patch.0d67e240a02a@nixpkgs.nixlore.dev>
In-Reply-To: <465047@nixpkgs.nixlore.dev>
References: <465047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465047/commits/0d67e240a02aced0fea38e7b55e3ee7185bda0dc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fetch from GitHub with submodules to use the vendored compyte instead
  of packaging it separately, and drop compyte.nix.
- Build with pyproject, configureFlags, and the CUDA backendStdenv via
  buildPythonPackage.override; link against nixpkgs' boost.
- Replace the symlinkJoin CUDA root with explicit CUDA dependencies and
  patch pycuda.compiler to use absolute nvcc, include, and cudart paths;
  include cuda_crt headers when available (CUDA 13+).
- Add GPU tests in passthru.tests and a reusable pycuda-tester.
- Fix the calling convention in python-packages.nix.
- Add connorbaker as maintainer and the CUDA team.

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pycuda/compyte.nix         |  18 --
 .../python-modules/pycuda/default.nix         | 272 +++++++++++++-----
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 208 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pycuda/compyte.nix

diff --git a/pkgs/development/python-modules/pycuda/compyte.nix b/pkgs/development/python-modules/pycuda/compyte.nix
deleted file mode 100644
index 630c2faca6d3..000000000000
--- a/pkgs/development/python-modules/pycuda/compyte.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ mkDerivation, fetchFromGitHub }:
-
-mkDerivation {
-  pname = "compyte";
-  version = "git-20150817";
-
-  src = fetchFromGitHub {
-    owner = "inducer";
-    repo = "compyte";
-    rev = "ac1c71d46428c14aa1bd1c09d7da19cd0298d5cc";
-    hash = "sha256-9sXFCgIzCebmz8uN1t5VVugeEKnlVI7dWaJEfAKAAKU=";
-  };
-
-  installPhase = ''
-    mkdir -p $out
-    cp -r * $out
-  '';
-}
diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index d05b24b45ba7..a73f2f8d4487 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -1,94 +1,236 @@
 {
+  _cuda,
+  boost,
   buildPythonPackage,
-  addDriverRunpath,
-  fetchPypi,
+  cudaPackages,
   fetchFromGitHub,
+  lib,
   mako,
-  boost,
   numpy,
-  pytools,
-  pytest,
-  decorator,
-  appdirs,
-  six,
-  cudaPackages,
+  platformdirs,
   python,
-  mkDerivation,
-  lib,
-  symlinkJoin,
+  pytools,
+  setuptools,
+  writableTmpDirAsHomeHook,
+  writeShellApplication,
+  stdenvNoCC,
 }:
 let
-  compyte = import ./compyte.nix { inherit mkDerivation fetchFromGitHub; };
+  inherit (_cuda.lib) dropDots;
+  inherit (cudaPackages)
+    backendStdenv
+    cuda_cudart
+    cccl
+    cuda_crt
+    cuda_nvcc
+    cuda_profiler_api
+    libcurand
+    ;
+  inherit (lib)
+    getBin
+    getFirstOutput
+    getInclude
+    getLib
+    licenses
+    maintainers
+    optionals
+    teams
+    ;
 
-  cudaRoot = symlinkJoin {
-    name = "pycuda-cuda-root";
-    paths = with cudaPackages; [
-      cuda_cudart
+  # Headers made available to kernels compiled at runtime by pycuda.compiler.
+  runtimeIncludeDirs = map (pkg: "${getInclude pkg}/include") (
+    [
       cuda_nvcc
-      (lib.getInclude cuda_profiler_api)
-      (lib.getInclude libcurand)
-      (lib.getLib libcurand)
-    ];
-  };
+      cuda_cudart
+      cccl
+      cuda_profiler_api
+      libcurand
+    ]
+    # On CUDA 13 and later, crt/host_config.h (included by cuda_runtime.h) is shipped in cuda_crt.
+    ++ optionals cuda_crt.meta.available [ cuda_crt ]
+  );
 in
-buildPythonPackage rec {
+buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "pycuda";
   version = "2026.1";
-  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-dZUWFgYougbzLOflY+P1uSFGkdyVKKA+qZ6hBz9OFLo=";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inducer";
+    repo = "pycuda";
+    tag = "v${finalAttrs.version}";
+    # Use the vendored compyte source rather than tracking it as a separate dependency.
+    # As an added bonus, this should unbreak the update script added by buildPythonPackage.
+    fetchSubmodules = true;
+    hash = "sha256-0+T8cS3pUh2wtRpAd7osboEJvK+Nes9+Sok52BZTX68=";
   };
 
-  preConfigure = with lib.versions; ''
-    ${python.pythonOnBuildForHost.interpreter} configure.py --boost-inc-dir=${boost.dev}/include \
-                          --boost-lib-dir=${boost}/lib \
-                          --no-use-shipped-boost \
-                          --boost-python-libname=boost_python${major python.version}${minor python.version} \
-                          --cuda-root=${cudaRoot}
-  '';
+  build-system = [ setuptools ];
 
-  postInstall = ''
-    ln -s ${compyte} $out/${python.sitePackages}/pycuda/compyte
-  '';
+  nativeBuildInputs = [
+    cuda_nvcc
+  ];
 
-  postFixup = ''
-    find $out/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
-      echo "setting opengl runpath for $lib..."
-      addDriverRunpath "$lib"
-    done
-  '';
+  prePatch = ''
+    nixLog "removing vendored boost source"
+    rm -rf "$PWD/bpl-subset"
 
-  # Requires access to libcuda.so.1 which is provided by the driver
-  doCheck = false;
+    nixLog "patching $PWD/pycuda/compiler.py::compile to fix CUDA include paths"
+    substituteInPlace "$PWD/pycuda/compiler.py" \
+      --replace-fail \
+        'include_dirs = [*include_dirs, _find_pycuda_include_path()]' \
+        'include_dirs = [*include_dirs, *${builtins.toJSON runtimeIncludeDirs}, _find_pycuda_include_path()]'
 
-  checkPhase = ''
-    py.test
-  '';
+    nixLog "patching $PWD/pycuda/compiler.py::compile to fix NVCC path"
+    substituteInPlace "$PWD/pycuda/compiler.py" \
+      --replace-fail \
+        'nvcc="nvcc"' \
+        'nvcc="${getBin cuda_nvcc}/bin/nvcc"'
 
-  nativeBuildInputs = [ addDriverRunpath ];
+    nixLog "patching $PWD/pycuda/compiler.py::DynamicModule.__init__ to fix CUDA runtime library path"
+    substituteInPlace "$PWD/pycuda/compiler.py" \
+      --replace-fail \
+        'cuda_libdir=None,' \
+        'cuda_libdir="${getLib cuda_cudart}/lib",'
+  '';
 
-  propagatedBuildInputs = [
+  dependencies = [
+    mako
     numpy
+    platformdirs
     pytools
-    pytest
-    decorator
-    appdirs
-    six
-    cudaPackages.cuda_cudart
-    cudaPackages.cuda_nvcc
-    (lib.getInclude cudaPackages.cuda_profiler_api)
-    cudaPackages.libcurand
-    compyte
-    python
-    mako
   ];
 
+  buildInputs = [
+    boost
+    cccl
+    cuda_cudart
+    cuda_nvcc
+    cuda_profiler_api
+    libcurand
+  ];
+
+  configureScript = "./configure.py";
+
+  # configure.py doesn't support the installation directory arguments _multioutConfig sets.
+  # The other argument provided by configurePhase, like --prefix, --enable-shared, and --disable-static are ignored.
+  setOutputFlags = false;
+
+  configureFlags = [
+    # The expected boost python library name is something like boost_python-py313, but our library name doesn't have a
+    # hyphen. The pythonVersion is already a major-minor version, so we just need to remove the dot.
+    "--no-use-shipped-boost"
+    "--boost-python-libname=boost_python${dropDots python.pythonVersion}"
+    # Provide paths to our CUDA libraries.
+    "--cudadrv-lib-dir=${getFirstOutput [ "stubs" "lib" ] cuda_cudart}/lib/stubs"
+  ];
+
+  # Requires access to libcuda.so.1 which is provided by the driver
+  doCheck = false;
+
+  # From setup.py
+  pythonImportsCheck = [
+    "pycuda"
+    # "pycuda.gl" # Requires the CUDA driver
+    "pycuda.sparse"
+    "pycuda.compyte"
+  ];
+
+  # TODO: Split into testers and tests.
+  # NOTE: Tests take 23m to run on a 4090 and require 18GB of VRAM.
+  passthru = {
+    testers.tester = writeShellApplication {
+      derivationArgs = {
+        __structuredAttrs = true;
+        strictDeps = true;
+      };
+      name = "pycuda-tester";
+      runtimeInputs = [
+        (python.withPackages (ps: [
+          finalAttrs.finalPackage
+          ps.pytest
+        ]))
+      ];
+      text = ''
+        echo "Copying pycuda test sources to $PWD/pycuda_test_sources"
+        mkdir -p "$PWD/pycuda_test_sources"
+        cp -r "${finalAttrs.src}"/test "$PWD/pycuda_test_sources"
+        chmod -R u+w "$PWD/pycuda_test_sources"
+
+        pushd "$PWD/pycuda_test_sources"
+        pytest "$@"
+        popd
+      '';
+    };
+    tests =
+      let
+        makeTest =
+          name: testArgs:
+          stdenvNoCC.mkDerivation {
+            __structuredAttrs = true;
+            strictDeps = true;
+
+            inherit name testArgs;
+
+            dontUnpack = true;
+
+            nativeBuildInputs = [
+              finalAttrs.finalPackage.passthru.testers.tester
+              writableTmpDirAsHomeHook
+            ];
+
+            dontConfigure = true;
+
+            buildPhase = ''
+              nixLog "using testArgs: ''${testArgs[*]@Q}"
+              pycuda-tester "''${testArgs[@]}" || {
+                nixErrorLog "pycuda-tester finished with non-zero exit code: $?"
+                exit 1
+              }
+            '';
+
+            postInstall = ''
+              touch $out
+            '';
+
+            requiredSystemFeatures = [ "cuda" ];
+          };
+      in
+      {
+        # Fast: ~10s on a 4090
+        driver = makeTest "pycuda-driver-tests" [ "test/test_driver.py" ];
+        # Fast: ~16s on a 4090
+        cumath = makeTest "pycuda-cumath-tests" [ "test/test_cumath.py" ];
+        # Fast: ~3m on a 4090
+        gpuarray-fast = makeTest "pycuda-gpuarray-fast-tests" [
+          "test/test_gpuarray.py"
+          "-k"
+          "not test_curand_wrappers"
+        ];
+        # EXTREMELY SLOW: ~20m on a 4090
+        gpuarray-slow = makeTest "pycuda-gpuarray-slow-tests" [
+          "test/test_gpuarray.py"
+          "-k"
+          "test_curand_wrappers"
+        ];
+      };
+  };
+
   meta = {
-    homepage = "https://github.com/inducer/pycuda/";
     description = "CUDA integration for Python";
-    license = lib.licenses.mit;
-    maintainers = [ ];
+    homepage = "https://github.com/inducer/pycuda/";
+    license = licenses.mit;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with maintainers; [
+      GaetanLepage
+      connorbaker
+    ];
+    teams = [ teams.cuda ];
   };
-}
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c95685d0173..10dd43273c15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14795,7 +14795,7 @@ self: super: with self; {
 
   pyctr = callPackage ../development/python-modules/pyctr { };
 
-  pycuda = callPackage ../development/python-modules/pycuda { inherit (pkgs.stdenv) mkDerivation; };
+  pycuda = callPackage ../development/python-modules/pycuda { };
 
   pycups = callPackage ../development/python-modules/pycups { };
 
