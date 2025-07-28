From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] cp2k: move from pkgs/by-name to pkgs/applications
Date: Mon, 28 Jul 2025 14:35:19 +0000
Message-ID: <429106.patch.dc215d0d4bf1@nixpkgs.nixlore.dev>
In-Reply-To: <429106@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106/commits/dc215d0d4bf16b3f5d73c93b5bd08b02433c85e4
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet CI check demands to move CP2K out of the pkgs/by-name tree
---
 .../science/chemistry/cp2k/default.nix        | 213 ++++++++++++++++++
 .../science/chemistry/cp2k/pkgconfig.patch    |  14 ++
 .../cp2k/remove-compiler-options.patch        |  37 +++
 pkgs/by-name/cp/cp2k/package.nix              | 213 ------------------
 pkgs/by-name/cp/cp2k/pkgconfig.patch          |  14 --
 .../cp/cp2k/remove-compiler-options.patch     |  37 ---
 pkgs/top-level/all-packages.nix               |   2 +-
 7 files changed, 265 insertions(+), 265 deletions(-)
 create mode 100644 pkgs/applications/science/chemistry/cp2k/default.nix
 create mode 100644 pkgs/applications/science/chemistry/cp2k/pkgconfig.patch
 create mode 100644 pkgs/applications/science/chemistry/cp2k/remove-compiler-options.patch
 delete mode 100644 pkgs/by-name/cp/cp2k/package.nix
 delete mode 100644 pkgs/by-name/cp/cp2k/pkgconfig.patch
 delete mode 100644 pkgs/by-name/cp/cp2k/remove-compiler-options.patch

diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
new file mode 100644
index 000000000000..9a4b913e29a5
--- /dev/null
+++ b/pkgs/applications/science/chemistry/cp2k/default.nix
@@ -0,0 +1,213 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mpiCheckPhaseHook,
+  cmake,
+  python3,
+  gfortran,
+  blas,
+  lapack,
+  dbcsr,
+  fftw,
+  libint,
+  libvori,
+  libxc,
+  dftd4,
+  simple-dftd3,
+  tblite,
+  mpi,
+  gsl,
+  scalapack,
+  makeWrapper,
+  libxsmm,
+  spglib,
+  which,
+  pkg-config,
+  plumed,
+  zlib,
+  hdf5-fortran,
+  sirius,
+  libvdwxc,
+  spla,
+  spfft,
+  trexio,
+  toml-f,
+  greenx,
+  gmp,
+  enableElpa ? false,
+  elpa,
+  cudaPackages,
+  rocmPackages,
+  config,
+  gpuBackend ? (
+    if config.cudaSupport then
+      "cuda"
+    else if config.rocmSupport then
+      "rocm"
+    else
+      "none"
+  ),
+  # Change to a value suitable for your target GPU.
+  # see https://github.com/cp2k/cp2k/blob/master/CMakeLists.txt#L433
+  hipTarget ? "gfx908",
+  cudaTarget ? "80",
+}:
+
+assert builtins.elem gpuBackend [
+  "none"
+  "cuda"
+  "rocm"
+];
+
+stdenv.mkDerivation rec {
+  pname = "cp2k";
+  version = "2025.2";
+
+  src = fetchFromGitHub {
+    owner = "cp2k";
+    repo = "cp2k";
+    rev = "v${version}";
+    hash = "sha256-vfl5rCoFeGtYuZ7LcsVsESjKxFbN5IYDvBSzOqsd64w=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Remove the build command line from the source.
+    # This avoids dependencies to .dev inputs
+    ./remove-compiler-options.patch
+
+    # Fix pkg-config path generation
+    ./pkgconfig.patch
+  ];
+
+  nativeBuildInputs = [
+    python3
+    cmake
+    which
+    makeWrapper
+    pkg-config
+  ]
+  ++ lib.optional (gpuBackend == "cuda") cudaPackages.cuda_nvcc;
+
+  buildInputs = [
+    gfortran
+    fftw
+    gsl
+    libint
+    libvori
+    libxc
+    dftd4
+    simple-dftd3
+    tblite
+    libxsmm
+    mpi
+    spglib
+    scalapack
+    blas
+    lapack
+    dbcsr
+    plumed
+    zlib
+    hdf5-fortran
+    sirius
+    spla
+    spfft
+    libvdwxc
+    trexio
+    toml-f
+    greenx
+    gmp
+  ]
+  ++ lib.optional enableElpa elpa
+  ++ lib.optionals (gpuBackend == "cuda") [
+    cudaPackages.cuda_cudart
+    cudaPackages.libcublas
+    cudaPackages.cuda_nvrtc
+  ]
+  ++ lib.optionals (gpuBackend == "rocm") [
+    rocmPackages.clr
+    rocmPackages.rocm-core
+    rocmPackages.hipblas
+    rocmPackages.hipfft
+    rocmPackages.rocblas
+  ];
+
+  propagatedBuildInputs = [ (lib.getBin mpi) ];
+  propagatedUserEnvPkgs = [ mpi ];
+
+  postPatch = ''
+    patchShebangs tools exts/dbcsr/tools/build_utils exts/dbcsr/.cp2k
+    substituteInPlace exts/build_dbcsr/Makefile \
+      --replace '/usr/bin/env python3' '${python3}/bin/python' \
+      --replace 'SHELL = /bin/sh' 'SHELL = bash'
+  '';
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "CP2K_USE_DFTD4" true)
+    (lib.strings.cmakeBool "CP2K_USE_TBLITE" true)
+    (lib.strings.cmakeBool "CP2K_USE_FFTW3" true)
+    (lib.strings.cmakeBool "CP2K_USE_HDF5" true)
+    (lib.strings.cmakeBool "CP2K_USE_LIBINT2" true)
+    (lib.strings.cmakeBool "CP2K_USE_LIBXC" true)
+    (lib.strings.cmakeBool "CP2K_USE_MPI" true)
+    (lib.strings.cmakeBool "CP2K_USE_VORI" true)
+    (lib.strings.cmakeBool "CP2K_USE_TREXIO" true)
+    (lib.strings.cmakeBool "CP2K_USE_SPGLIB" true)
+    (lib.strings.cmakeBool "CP2K_USE_SPLA" true)
+    (lib.strings.cmakeBool "CP2K_USE_LIBXSMM" true)
+    (lib.strings.cmakeBool "CP2K_USE_SIRIUS" true)
+    (lib.strings.cmakeBool "CP2K_USE_LIBVDWXC" true)
+    (lib.strings.cmakeBool "CP2K_USE_PLUMED" true)
+    (lib.strings.cmakeBool "CP2K_USE_GREENX" true)
+    (lib.strings.cmakeBool "CP2K_USE_ELPA" enableElpa)
+    (lib.strings.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ]
+  ++ lib.optionals (gpuBackend == "rocm") [
+    (lib.strings.cmakeFeature "CP2K_USE_ACCEL" "HIP")
+    (lib.strings.cmakeFeature "CMAKE_HIP_ARCHITECTURES" hipTarget)
+  ]
+  ++ lib.optionals (gpuBackend == "cuda") [
+    (lib.strings.cmakeFeature "CP2K_USE_ACCEL" "CUDA")
+    (lib.strings.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaTarget)
+  ];
+
+  nativeCheckInputs = [
+    mpiCheckPhaseHook
+  ];
+
+  passthru = {
+    inherit mpi;
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/cp2k
+    cp -r ../data/* $out/share/cp2k
+
+    for i in $out/bin/*; do
+      wrapProgram $i \
+        --set-default CP2K_DATA_DIR $out/share/cp2k \
+        --set-default OMP_NUM_THREADS 1
+    done
+  '';
+
+  doInstallCheck = gpuBackend == "none";
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    for TEST in $out/bin/{dbt_tas,dbt,libcp2k,parallel_rng_types,gx_ac}_unittest.psmp; do
+      mpirun -n 2 $TEST
+    done
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Quantum chemistry and solid state physics program";
+    homepage = "https://www.cp2k.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.sheepforce ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/science/chemistry/cp2k/pkgconfig.patch b/pkgs/applications/science/chemistry/cp2k/pkgconfig.patch
new file mode 100644
index 000000000000..2194d3a97d01
--- /dev/null
+++ b/pkgs/applications/science/chemistry/cp2k/pkgconfig.patch
@@ -0,0 +1,14 @@
+diff --git a/cmake/libcp2k.pc.in b/cmake/libcp2k.pc.in
+index 618af55e28..8d08a51a0c 100644
+--- a/cmake/libcp2k.pc.in
++++ b/cmake/libcp2k.pc.in
+@@ -1,7 +1,7 @@
+ prefix="@CMAKE_INSTALL_PREFIX@"
+ exec_prefix="${prefix}"
+-libdir="${prefix}/@CMAKE_INSTALL_LIBDIR@"
+-includedir="${prefix}/@CMAKE_INSTALL_INCLUDEDIR@"
++libdir=CMAKE_INSTALL_FULL_LIBDIR@"
++includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+ 
+ Name: @PROJECT_NAME@
+ Description: @CMAKE_PROJECT_DESCRIPTION@
diff --git a/pkgs/applications/science/chemistry/cp2k/remove-compiler-options.patch b/pkgs/applications/science/chemistry/cp2k/remove-compiler-options.patch
new file mode 100644
index 000000000000..e6cf81494aa3
--- /dev/null
+++ b/pkgs/applications/science/chemistry/cp2k/remove-compiler-options.patch
@@ -0,0 +1,37 @@
+diff --git a/src/start/cp2k.F b/src/start/cp2k.F
+index f69146ea3..a195f0620 100644
+--- a/src/start/cp2k.F
++++ b/src/start/cp2k.F
+@@ -58,8 +58,7 @@ PROGRAM cp2k
+    USE input_cp2k,                      ONLY: create_cp2k_root_section
+    USE input_section_types,             ONLY: section_release,&
+                                               section_type
+-   USE iso_fortran_env,                 ONLY: compiler_options,&
+-                                              compiler_version
++   USE iso_fortran_env,                 ONLY: compiler_version
+    USE kinds,                           ONLY: default_path_length
+    USE machine,                         ONLY: default_output_unit
+ #include "../base/base_uses.f90"
+@@ -70,7 +69,6 @@ PROGRAM cp2k
+                                            arg_att, command
+    CHARACTER(LEN=default_path_length), &
+       DIMENSION(:, :), ALLOCATABLE      :: initial_variables, initial_variables_tmp
+-   CHARACTER(LEN=:), ALLOCATABLE        :: compiler_options_string
+    INTEGER                              :: output_unit, l, i, var_set_sep, inp_var_idx
+    INTEGER                              :: ierr, i_arg
+    LOGICAL                              :: check, usage, echo_input, command_line_error
+@@ -328,14 +326,6 @@ PROGRAM cp2k
+                WRITE (output_unit, "(T2,A)") cp2k_version, &
+                   "Source code revision "//TRIM(compile_revision), &
+                   TRIM(cp2k_flags())
+-               compiler_options_string = compiler_options()
+-               WRITE (output_unit, "(T2,A,A)") "compiler: ", compiler_version()
+-               WRITE (output_unit, "(T2,A)") "compiler options:"
+-               DO i = 0, (LEN(compiler_options_string) - 1)/68
+-                  WRITE (output_unit, "(T4,A)") &
+-                     compiler_options_string(i*68 + 1:MIN(LEN(compiler_options_string), (i + 1)*68))
+-               END DO
+-               DEALLOCATE (compiler_options_string)
+             END IF
+          END IF
+ 
diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
deleted file mode 100644
index 9a4b913e29a5..000000000000
--- a/pkgs/by-name/cp/cp2k/package.nix
+++ /dev/null
@@ -1,213 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  mpiCheckPhaseHook,
-  cmake,
-  python3,
-  gfortran,
-  blas,
-  lapack,
-  dbcsr,
-  fftw,
-  libint,
-  libvori,
-  libxc,
-  dftd4,
-  simple-dftd3,
-  tblite,
-  mpi,
-  gsl,
-  scalapack,
-  makeWrapper,
-  libxsmm,
-  spglib,
-  which,
-  pkg-config,
-  plumed,
-  zlib,
-  hdf5-fortran,
-  sirius,
-  libvdwxc,
-  spla,
-  spfft,
-  trexio,
-  toml-f,
-  greenx,
-  gmp,
-  enableElpa ? false,
-  elpa,
-  cudaPackages,
-  rocmPackages,
-  config,
-  gpuBackend ? (
-    if config.cudaSupport then
-      "cuda"
-    else if config.rocmSupport then
-      "rocm"
-    else
-      "none"
-  ),
-  # Change to a value suitable for your target GPU.
-  # see https://github.com/cp2k/cp2k/blob/master/CMakeLists.txt#L433
-  hipTarget ? "gfx908",
-  cudaTarget ? "80",
-}:
-
-assert builtins.elem gpuBackend [
-  "none"
-  "cuda"
-  "rocm"
-];
-
-stdenv.mkDerivation rec {
-  pname = "cp2k";
-  version = "2025.2";
-
-  src = fetchFromGitHub {
-    owner = "cp2k";
-    repo = "cp2k";
-    rev = "v${version}";
-    hash = "sha256-vfl5rCoFeGtYuZ7LcsVsESjKxFbN5IYDvBSzOqsd64w=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Remove the build command line from the source.
-    # This avoids dependencies to .dev inputs
-    ./remove-compiler-options.patch
-
-    # Fix pkg-config path generation
-    ./pkgconfig.patch
-  ];
-
-  nativeBuildInputs = [
-    python3
-    cmake
-    which
-    makeWrapper
-    pkg-config
-  ]
-  ++ lib.optional (gpuBackend == "cuda") cudaPackages.cuda_nvcc;
-
-  buildInputs = [
-    gfortran
-    fftw
-    gsl
-    libint
-    libvori
-    libxc
-    dftd4
-    simple-dftd3
-    tblite
-    libxsmm
-    mpi
-    spglib
-    scalapack
-    blas
-    lapack
-    dbcsr
-    plumed
-    zlib
-    hdf5-fortran
-    sirius
-    spla
-    spfft
-    libvdwxc
-    trexio
-    toml-f
-    greenx
-    gmp
-  ]
-  ++ lib.optional enableElpa elpa
-  ++ lib.optionals (gpuBackend == "cuda") [
-    cudaPackages.cuda_cudart
-    cudaPackages.libcublas
-    cudaPackages.cuda_nvrtc
-  ]
-  ++ lib.optionals (gpuBackend == "rocm") [
-    rocmPackages.clr
-    rocmPackages.rocm-core
-    rocmPackages.hipblas
-    rocmPackages.hipfft
-    rocmPackages.rocblas
-  ];
-
-  propagatedBuildInputs = [ (lib.getBin mpi) ];
-  propagatedUserEnvPkgs = [ mpi ];
-
-  postPatch = ''
-    patchShebangs tools exts/dbcsr/tools/build_utils exts/dbcsr/.cp2k
-    substituteInPlace exts/build_dbcsr/Makefile \
-      --replace '/usr/bin/env python3' '${python3}/bin/python' \
-      --replace 'SHELL = /bin/sh' 'SHELL = bash'
-  '';
-
-  cmakeFlags = [
-    (lib.strings.cmakeBool "CP2K_USE_DFTD4" true)
-    (lib.strings.cmakeBool "CP2K_USE_TBLITE" true)
-    (lib.strings.cmakeBool "CP2K_USE_FFTW3" true)
-    (lib.strings.cmakeBool "CP2K_USE_HDF5" true)
-    (lib.strings.cmakeBool "CP2K_USE_LIBINT2" true)
-    (lib.strings.cmakeBool "CP2K_USE_LIBXC" true)
-    (lib.strings.cmakeBool "CP2K_USE_MPI" true)
-    (lib.strings.cmakeBool "CP2K_USE_VORI" true)
-    (lib.strings.cmakeBool "CP2K_USE_TREXIO" true)
-    (lib.strings.cmakeBool "CP2K_USE_SPGLIB" true)
-    (lib.strings.cmakeBool "CP2K_USE_SPLA" true)
-    (lib.strings.cmakeBool "CP2K_USE_LIBXSMM" true)
-    (lib.strings.cmakeBool "CP2K_USE_SIRIUS" true)
-    (lib.strings.cmakeBool "CP2K_USE_LIBVDWXC" true)
-    (lib.strings.cmakeBool "CP2K_USE_PLUMED" true)
-    (lib.strings.cmakeBool "CP2K_USE_GREENX" true)
-    (lib.strings.cmakeBool "CP2K_USE_ELPA" enableElpa)
-    (lib.strings.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-  ]
-  ++ lib.optionals (gpuBackend == "rocm") [
-    (lib.strings.cmakeFeature "CP2K_USE_ACCEL" "HIP")
-    (lib.strings.cmakeFeature "CMAKE_HIP_ARCHITECTURES" hipTarget)
-  ]
-  ++ lib.optionals (gpuBackend == "cuda") [
-    (lib.strings.cmakeFeature "CP2K_USE_ACCEL" "CUDA")
-    (lib.strings.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaTarget)
-  ];
-
-  nativeCheckInputs = [
-    mpiCheckPhaseHook
-  ];
-
-  passthru = {
-    inherit mpi;
-  };
-
-  postInstall = ''
-    mkdir -p $out/share/cp2k
-    cp -r ../data/* $out/share/cp2k
-
-    for i in $out/bin/*; do
-      wrapProgram $i \
-        --set-default CP2K_DATA_DIR $out/share/cp2k \
-        --set-default OMP_NUM_THREADS 1
-    done
-  '';
-
-  doInstallCheck = gpuBackend == "none";
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    for TEST in $out/bin/{dbt_tas,dbt,libcp2k,parallel_rng_types,gx_ac}_unittest.psmp; do
-      mpirun -n 2 $TEST
-    done
-
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    description = "Quantum chemistry and solid state physics program";
-    homepage = "https://www.cp2k.org";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.sheepforce ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/cp/cp2k/pkgconfig.patch b/pkgs/by-name/cp/cp2k/pkgconfig.patch
deleted file mode 100644
index 2194d3a97d01..000000000000
--- a/pkgs/by-name/cp/cp2k/pkgconfig.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/cmake/libcp2k.pc.in b/cmake/libcp2k.pc.in
-index 618af55e28..8d08a51a0c 100644
---- a/cmake/libcp2k.pc.in
-+++ b/cmake/libcp2k.pc.in
-@@ -1,7 +1,7 @@
- prefix="@CMAKE_INSTALL_PREFIX@"
- exec_prefix="${prefix}"
--libdir="${prefix}/@CMAKE_INSTALL_LIBDIR@"
--includedir="${prefix}/@CMAKE_INSTALL_INCLUDEDIR@"
-+libdir=CMAKE_INSTALL_FULL_LIBDIR@"
-+includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@"
- 
- Name: @PROJECT_NAME@
- Description: @CMAKE_PROJECT_DESCRIPTION@
diff --git a/pkgs/by-name/cp/cp2k/remove-compiler-options.patch b/pkgs/by-name/cp/cp2k/remove-compiler-options.patch
deleted file mode 100644
index e6cf81494aa3..000000000000
--- a/pkgs/by-name/cp/cp2k/remove-compiler-options.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/src/start/cp2k.F b/src/start/cp2k.F
-index f69146ea3..a195f0620 100644
---- a/src/start/cp2k.F
-+++ b/src/start/cp2k.F
-@@ -58,8 +58,7 @@ PROGRAM cp2k
-    USE input_cp2k,                      ONLY: create_cp2k_root_section
-    USE input_section_types,             ONLY: section_release,&
-                                               section_type
--   USE iso_fortran_env,                 ONLY: compiler_options,&
--                                              compiler_version
-+   USE iso_fortran_env,                 ONLY: compiler_version
-    USE kinds,                           ONLY: default_path_length
-    USE machine,                         ONLY: default_output_unit
- #include "../base/base_uses.f90"
-@@ -70,7 +69,6 @@ PROGRAM cp2k
-                                            arg_att, command
-    CHARACTER(LEN=default_path_length), &
-       DIMENSION(:, :), ALLOCATABLE      :: initial_variables, initial_variables_tmp
--   CHARACTER(LEN=:), ALLOCATABLE        :: compiler_options_string
-    INTEGER                              :: output_unit, l, i, var_set_sep, inp_var_idx
-    INTEGER                              :: ierr, i_arg
-    LOGICAL                              :: check, usage, echo_input, command_line_error
-@@ -328,14 +326,6 @@ PROGRAM cp2k
-                WRITE (output_unit, "(T2,A)") cp2k_version, &
-                   "Source code revision "//TRIM(compile_revision), &
-                   TRIM(cp2k_flags())
--               compiler_options_string = compiler_options()
--               WRITE (output_unit, "(T2,A,A)") "compiler: ", compiler_version()
--               WRITE (output_unit, "(T2,A)") "compiler options:"
--               DO i = 0, (LEN(compiler_options_string) - 1)/68
--                  WRITE (output_unit, "(T4,A)") &
--                     compiler_options_string(i*68 + 1:MIN(LEN(compiler_options_string), (i + 1)*68))
--               END DO
--               DEALLOCATE (compiler_options_string)
-             END IF
-          END IF
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdeed6c21a21..2af02c3c9f28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14610,7 +14610,7 @@ with pkgs;
         };
       });
     in
-    grimmeCmake.callPackage ../by-name/cp/cp2k/package.nix {
+    grimmeCmake.callPackage ../applications/science/chemistry/cp2k/default.nix {
       libxc = pkgs.libxc_7;
     };
 
