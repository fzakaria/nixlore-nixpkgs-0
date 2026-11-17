From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.emerge: 2.8.9 -> 3.0.8
Date: Tue, 17 Nov 2026 11:13:53 +0000
Message-ID: <589464.patch.522c682b2355@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/522c682b2355ccba0485413d3705ded3cdee552f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/emerge/default.nix         | 88 +++++++++----------
 .../python-modules/emerge/tests/default.nix   |  8 +-
 2 files changed, 43 insertions(+), 53 deletions(-)

diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
index 972d55bb3879..8227ce8334fa 100644
--- a/pkgs/development/python-modules/emerge/default.nix
+++ b/pkgs/development/python-modules/emerge/default.nix
@@ -4,16 +4,15 @@
   config,
   buildPythonPackage,
   fetchFromGitHub,
+  rustPlatform,
   writableTmpDirAsHomeHook,
   nix-update-script,
 
   cudaPackages,
 
-  # build-system
-  hatchling,
-
   # dependencies
   emsutil,
+  emerge-aasds,
   gmsh,
   joblib,
   loguru,
@@ -21,18 +20,20 @@
   mkl,
   msgpack,
   msgpack-numpy,
-  numba,
   numpy,
   psutil,
   pyvista,
   scipy,
+  sparta-solver,
 
   # optional-dependencies
+  corvid-solver,
   cupy,
-  nvmath-python,
+  emcad,
   ezdxf,
+  nvmath-python,
   pygerber,
-  #scikit-umfpack,
+  scikit-umfpack,
 
   # tests
   callPackage,
@@ -41,46 +42,33 @@
   withMkl ? stdenv.hostPlatform.isx86_64 && config.allowUnfree,
 }:
 
-let
-  # NOTE:
-  # `nvmath.bindings.cudss.AlgType` has been removed in newer versions of
-  # `nvmath-python`, but `emerge` still uses it. See:
-  #   - https://docs.nvidia.com/cuda/nvmath-python/latest/bindings/generated/nvmath.bindings.cudss.AlgType.html
-  #   - https://docs.nvidia.com/cuda/nvmath-python/1.0.0/release-notes.html
-  nvmath-python' = nvmath-python.overrideAttrs rec {
-    version = "0.9.0";
-    src = fetchFromGitHub {
-      owner = "NVIDIA";
-      repo = "nvmath-python";
-      tag = "v${version}";
-      hash = "sha256-sIVvehCmkPvpPbHxhUPbKZ1cHnHTSlrgBHKSsHbUJPg=";
-    };
-    pythonRelaxDeps = [
-      "cuda-core"
-    ];
-  };
-in
-
 buildPythonPackage (finalAttrs: {
   pname = "emerge";
-  version = "2.8.9";
+  version = "3.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FennisRobert";
     repo = "EMerge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2w6PZUT0gE50nZ9MfpFkGjx1UQJEqYso9Mm2rfJK08w=";
+    hash = "sha256-XdcXRJYPWLIdsUUqkbZuIlae8QsgNHYZx5tPng0L6Z4=";
   };
 
-  postPatch = ''
-    # TODO: get from pypi?
-    # https://pypi.org/project/mkl
-    sed -i '/mkl!=2024.0;/d' pyproject.toml
-  '';
+  cargoRoot = "emr";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-NL8P73B9rjZ4X3KvvRq+1evRIu56vRYuuGIBMa1WrPs=";
+  };
 
   build-system = [
-    hatchling
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
   ];
 
   dependencies = [
@@ -91,11 +79,14 @@ buildPythonPackage (finalAttrs: {
     matplotlib
     msgpack
     msgpack-numpy
-    numba
     numpy
     psutil
     pyvista
     scipy
+    sparta-solver
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    emerge-aasds
   ]
   ++ lib.optionals cudaSupport finalAttrs.passthru.optional-dependencies.cudss;
 
@@ -112,19 +103,23 @@ buildPythonPackage (finalAttrs: {
     ];
 
   optional-dependencies = {
+    cad = [
+      emcad
+      pygerber
+    ];
+    corvid = [
+      corvid-solver
+    ];
     cudss = [
       cupy
       cudaPackages.libcudss
-      nvmath-python'
+      nvmath-python
     ];
     dxf = [
       ezdxf
     ];
-    gerber = [
-      pygerber
-    ];
     umfpack = [
-      #scikit-umfpack # TODO: package
+      scikit-umfpack
     ];
   };
 
@@ -133,29 +128,30 @@ buildPythonPackage (finalAttrs: {
     "numpy"
   ];
 
+  pythonRemoveDeps = [
+    "mkl"
+  ];
+
   pythonImportsCheck = [
     "emerge"
   ];
 
-  # upstream has no tests
+  # upstream tests take ~4 minutes; enabled separately in passthru.tests.full
   doCheck = false;
 
   passthru = {
-    inherit
-      cudaSupport
-      ;
+    inherit cudaSupport;
 
     tests = callPackage ./tests { };
 
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex=^v(2\\.[0-9].*)$" ];
+      extraArgs = [ "--version-regex=^v([0-9]+(\\.[0-9]+)+)$" ];
     };
   };
 
   meta = {
     description = "Electromagnetic field computation program";
     homepage = "https://github.com/FennisRobert/EMerge";
-    mainProgram = "emerge";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ eljamm ];
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/development/python-modules/emerge/tests/default.nix b/pkgs/development/python-modules/emerge/tests/default.nix
index 7604fbd4037c..9dd926b51088 100644
--- a/pkgs/development/python-modules/emerge/tests/default.nix
+++ b/pkgs/development/python-modules/emerge/tests/default.nix
@@ -16,12 +16,7 @@ let
     (fs.toList)
   ];
 
-  brokenTests = [
-    # FIX:
-    # scipy.sparse.linalg._eigen.arpack.arpack.ArpackNoConvergence: ARPACK
-    # error -1: No convergence (20221 iterations, 1/3 eigenvectors converged)
-    ./resonant-cavity.py
-  ];
+  brokenTests = [ ];
 
   # /path/to/foo.py -> "foo"
   nameOf = file: lib.removeSuffix ".py" (lib.baseNameOf file);
@@ -49,7 +44,6 @@ let
           ];
 
         env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";
-        env.NUMBA_DISABLE_JIT = 1; # quite slow and won't be cached anyways
 
         meta.broken = lib.elem file brokenTests;
       }
