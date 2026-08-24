From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trilinos_16: init at 16.1.0
Date: Mon, 24 Aug 2026 13:49:56 +0000
Message-ID: <556077.patch.5df67a70d51b@nixpkgs.nixlore.dev>
In-Reply-To: <556077@nixpkgs.nixlore.dev>
References: <556077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556077/commits/5df67a70d51ba03f146b69897bdec9fab380746f
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilinos_16/package.nix | 120 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   2 +
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/tr/trilinos_16/package.nix

diff --git a/pkgs/by-name/tr/trilinos_16/package.nix b/pkgs/by-name/tr/trilinos_16/package.nix
new file mode 100644
index 000000000000..6137c25405ea
--- /dev/null
+++ b/pkgs/by-name/tr/trilinos_16/package.nix
@@ -0,0 +1,120 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  blas,
+  boost,
+  cmake,
+  gfortran,
+  lapack,
+  mpi,
+  suitesparse,
+  swig,
+  withMPI ? false,
+}:
+
+# NOTE: Not all packages are enabled. We specifically enable the ones
+# required to build Xyce. If the need comes, we can enable more of them.
+
+let
+  flagsBase = ''
+    -G "Unix Makefiles"
+    -DBUILD_SHARED_LIBS=ON
+    -DCMAKE_CXX_FLAGS="-O3 -fPIC"
+    -DCMAKE_C_FLAGS="-O3 -fPIC"
+    -DCMAKE_Fortran_FLAGS="-O3 -fPIC"
+    -DTrilinos_ENABLE_NOX=ON
+    -DNOX_ENABLE_LOCA=ON
+    -DTrilinos_ENABLE_EpetraExt=ON
+    -DEpetraExt_BUILD_BTF=ON
+    -DEpetraExt_BUILD_EXPERIMENTAL=ON
+    -DEpetraExt_BUILD_GRAPH_REORDERINGS=ON
+    -DTrilinos_ENABLE_TrilinosCouplings=ON
+    -DTrilinos_ENABLE_Ifpack=ON
+    -DTrilinos_ENABLE_AztecOO=ON
+    -DTrilinos_ENABLE_Belos=ON
+    -DTrilinos_ENABLE_Teuchos=ON
+    -DTeuchos_ENABLE_COMPLEX=ON
+    -DTrilinos_ENABLE_Amesos=ON
+    -DAmesos_ENABLE_KLU=ON
+    -DTrilinos_ENABLE_Amesos2=ON
+    -DAmesos2_ENABLE_KLU2=ON
+    -DAmesos2_ENABLE_Basker=ON
+    -DTrilinos_ENABLE_Sacado=ON
+    -DTrilinos_ENABLE_Stokhos=ON
+    -DTrilinos_ENABLE_Kokkos=ON
+    -DTrilinos_ENABLE_ALL_OPTIONAL_PACKAGES=OFF
+    -DTrilinos_ENABLE_CXX11=ON
+    -DTPL_ENABLE_AMD=ON
+    -DTPL_ENABLE_BLAS=ON
+    -DTPL_ENABLE_LAPACK=ON
+  '';
+  flagsParallel = ''
+    -DCMAKE_C_COMPILER=mpicc
+    -DCMAKE_CXX_COMPILER=mpic++
+    -DCMAKE_Fortran_COMPILER=mpif77
+    -DTrilinos_ENABLE_Isorropia=ON
+    -DTrilinos_ENABLE_Zoltan=ON
+    -DTPL_ENABLE_MPI=ON
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "trilinos";
+  version = "16.1.0";
+
+  src = fetchFromGitHub {
+    owner = "trilinos";
+    repo = "Trilinos";
+    tag = "trilinos-release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash = "sha256-9Yn79kt7JHS30lc+qImSbLOU3Cdb87S3xmlm3v9G1uo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    swig
+  ];
+
+  buildInputs = [
+    blas
+    boost
+    lapack
+    suitesparse
+  ]
+  ++ lib.optionals withMPI [ mpi ];
+
+  preConfigure =
+    if withMPI then
+      ''
+        cmakeFlagsArray+=(${flagsBase} ${flagsParallel})
+      ''
+    else
+      ''
+        cmakeFlagsArray+=(${flagsBase})
+      '';
+
+  passthru = {
+    inherit withMPI;
+  };
+
+  meta = {
+    description = "Engineering and scientific problems algorithms";
+    mainProgram = "nvcc_wrapper";
+    longDescription = ''
+      The Trilinos Project is an effort to develop algorithms and enabling
+      technologies within an object-oriented software framework for the
+      solution of large-scale, complex multi-physics engineering and scientific
+      problems.
+    '';
+    homepage = "https://trilinos.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      fbeffa
+      evanwporter
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35b23ad6b69a..87a73231a0c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10156,6 +10156,8 @@ with pkgs;
 
   trilinos-mpi = trilinos.override { withMPI = true; };
 
+  trilinos_16-mpi = trilinos_16.override { withMPI = true; };
+
   wolfram-for-jupyter-kernel = callPackage ../applications/editors/jupyter-kernels/wolfram { };
 
   ### SCIENCE/MOLECULAR-DYNAMICS
