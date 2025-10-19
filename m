From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypre: 2.33.0 -> 3.0.0
Date: Sun, 19 Oct 2025 01:20:08 +0000
Message-ID: <453393.patch.63e5b8c129bb@nixpkgs.nixlore.dev>
In-Reply-To: <453393@nixpkgs.nixlore.dev>
References: <453393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453393/commits/63e5b8c129bba9a881f1e3fc7e7d1fe24f7247cb
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypre/package.nix | 113 ++++++++++++++++++++++++------
 1 file changed, 93 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 403c23eda7bd..34cc564db103 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -2,46 +2,119 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  pkg-config,
+  gfortran,
+  blas,
+  lapack,
   mpi,
+  llvmPackages,
+  mpiCheckPhaseHook,
+  isILP64 ? false,
+  mpiSupport ? true,
+  precision ? "double",
+  testers,
+  hypre,
 }:
 
+assert lib.elem precision [
+  "single"
+  "double"
+  "long-double"
+];
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypre";
-  version = "2.33.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "hypre-space";
     repo = "hypre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OrpClN9xd+8DdELVnI4xBg3Ih/BaoBiO0w/QrFjUclw=";
+    hash = "sha256-zu9YWfBT2WJxPg6JHrXjZWRM9Ai1p28EpvAx6xfdPsY=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  buildInputs = [ mpi ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-  configureFlags = [
-    "--enable-mpi"
-    "--enable-shared"
+  patches = [
+    (fetchpatch2 {
+      url = "https://raw.githubusercontent.com/spack/spack-packages/eb4b23847f0079d0c9c8de99aaa32557ad4c9194/repos/builtin/packages/hypre/hypre-precision-fix.patch?full_index=1";
+      hash = "sha256-Ni5xlfFmok884x5Hctf9VOsAgZp8ICG7QNVGTdVKPzE=";
+    })
   ];
 
-  preBuild = ''
-    makeFlagsArray+=(AR="ar -rcu")
+  # fix sequence check
+  postPatch = lib.optionalString (!mpiSupport) ''
+    substituteInPlace src/test/CMakeLists.txt \
+      --replace-fail ''\'''${MPIEXEC_EXECUTABLE} ''${MPIEXEC_NUMPROC_FLAG} 1' ""
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/{include,lib}
-    cp -r hypre/include/* $out/include
-    cp -r hypre/lib/* $out/lib
-    runHook postInstall
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gfortran
+  ];
+
+  propagatedBuildInputs = [
+    (blas.override { inherit isILP64; })
+    (lapack.override { inherit isILP64; })
+  ]
+  ++ lib.optional mpiSupport mpi
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
+  cmakeDir = "../src";
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
+    (lib.cmakeBool "HYPRE_ENABLE_HYPRE_BLAS" false)
+    (lib.cmakeBool "HYPRE_ENABLE_HYPRE_LAPACK" false)
+    (lib.cmakeBool "HYPRE_ENABLE_FORTRAN" true)
+    (lib.cmakeBool "HYPRE_ENABLE_BIGINT" isILP64)
+    (lib.cmakeBool "HYPRE_ENABLE_SINGLE" (precision == "single"))
+    (lib.cmakeBool "HYPRE_ENABLE_LONG_DOUBLE" (precision == "long-double"))
+    (lib.cmakeBool "HYPRE_ENABLE_OPENMP" true)
+    (lib.cmakeBool "HYPRE_ENABLE_MPI" mpiSupport)
+    (lib.cmakeBool "HYPRE_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  __darwinAllowLocalNetworking = mpiSupport;
+
+  nativeCheckInputs = lib.optional mpiSupport mpiCheckPhaseHook;
+
+  doCheck = true;
+
+  postInstall = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    rm -rf $out/bin
   '';
 
-  meta = with lib; {
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "HYPRE" ];
+        package = finalAttrs.finalPackage;
+      };
+      ilp64 = hypre.override { isILP64 = true; };
+      single = hypre.override { precision = "single"; };
+      serial = hypre.override { mpiSupport = false; };
+    };
+  };
+
+  meta = {
     description = "Parallel solvers for sparse linear systems featuring multigrid methods";
     homepage = "https://computing.llnl.gov/projects/hypre-scalable-linear-solvers-multigrid-methods";
-    platforms = platforms.unix;
-    license = licenses.mit;
-    maintainers = with maintainers; [ mkez ];
+    platforms = lib.platforms.unix;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      mkez
+      qbisi
+    ];
   };
 })
