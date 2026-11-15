From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantum-espresso: migrate to by-name
Date: Sun, 15 Nov 2026 16:22:49 +0000
Message-ID: <588653.patch.b23223b82497@nixpkgs.nixlore.dev>
In-Reply-To: <588653@nixpkgs.nixlore.dev>
References: <588653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588653/commits/b23223b82497ac845ee9fc97fe49c5303e46caa6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chemistry/quantum-espresso/default.nix    | 144 ------------------
 .../testCmakeLinkTarget.patch                 |  28 ----
 pkgs/by-name/qu/quantum-espresso/package.nix  | 144 ++++++++++++++++++
 .../testCmakeLinkTarget.patch                 |  28 ++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 172 insertions(+), 176 deletions(-)
 delete mode 100644 pkgs/applications/science/chemistry/quantum-espresso/default.nix
 delete mode 100644 pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch
 create mode 100644 pkgs/by-name/qu/quantum-espresso/package.nix
 create mode 100644 pkgs/by-name/qu/quantum-espresso/testCmakeLinkTarget.patch

diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
deleted file mode 100644
index 7253a8280691..000000000000
--- a/pkgs/applications/science/chemistry/quantum-espresso/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchFromGitHub,
-  git,
-  cmake,
-  gfortran,
-  pkg-config,
-  fftw,
-  blas,
-  lapack,
-  scalapack,
-  hdf5,
-  libmbd,
-  libxc,
-  enableMpi ? true,
-  mpi,
-}:
-
-assert !blas.isILP64;
-assert !lapack.isILP64;
-
-let
-  # "rev"s must exactly match the git submodule commits in the QE repo
-  gitSubmodules = {
-    devxlib = fetchFromGitLab {
-      group = "max-centre";
-      owner = "components";
-      repo = "devicexlib";
-      rev = "a6b89ef77b1ceda48e967921f1f5488d2df9226d";
-      hash = "sha256-p3fRplVG4YSN6ILNlOwf+aSEhpTJPXqiS1+wnzWVA2U=";
-    };
-
-    pw2qmcpack = fetchFromGitHub {
-      owner = "QMCPACK";
-      repo = "pw2qmcpack";
-      rev = "f72ab25fa4ea755c1b4b230ae8074b47d5509c70";
-      hash = "sha256-K1Z90xexsUvk4SdEb8FGryRal0GAFoLz3j1h/RT2nYw=";
-    };
-    # not from nixpkgs as QE links to version 3.1 of wannier90
-    wannier90 = fetchFromGitHub {
-      owner = "wannier-developers";
-      repo = "wannier90";
-      rev = "1d6b187374a2d50b509e5e79e2cab01a79ff7ce1";
-      hash = "sha256-+Mq7lM6WuwAnK/2FlDz9gNRIg2sRazQRezb3BfD0veY=";
-    };
-  };
-
-in
-stdenv.mkDerivation rec {
-  version = "7.6";
-  pname = "quantum-espresso";
-
-  src = fetchFromGitLab {
-    owner = "QEF";
-    repo = "q-e";
-    rev = "qe-${version}";
-    hash = "sha256-Qt2BG1R+5ZJ9Zciqi1mol1hIT7vGrA8+eKXC3XcmOF4=";
-  };
-
-  # add git submodules manually and fix pkg-config file
-  prePatch = ''
-    chmod -R +rwx external/
-
-    substituteInPlace external/devxlib.cmake \
-      --replace-fail "qe_git_submodule_update(external/devxlib)" ""
-    substituteInPlace external/wannier90.cmake \
-      --replace-fail "qe_git_submodule_update(external/wannier90)" ""
-    substituteInPlace external/CMakeLists.txt \
-      --replace-fail "qe_git_submodule_update(external/pw2qmcpack)" "" \
-      --replace-fail "qe_git_submodule_update(external/d3q)" "" \
-      --replace-fail "qe_git_submodule_update(external/qe-gipaw)" ""
-
-    ${toString (
-      builtins.attrValues (
-        builtins.mapAttrs (name: val: ''
-          cp -r ${val}/* external/${name}/.
-          chmod -R +rwx external/${name}
-        '') gitSubmodules
-      )
-    )}
-
-    substituteInPlace cmake/quantum_espresso.pc.in \
-      --replace-fail 'libdir="''${prefix}/@CMAKE_INSTALL_LIBDIR@"' 'libdir="@CMAKE_INSTALL_FULL_LIBDIR@"' \
-      --replace-fail 'includedir="''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/qe"' 'includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"' \
-      --replace-fail 'moduledir="''${prefix}/@QE_INSTALL_Fortran_MODULES@/qe"' 'moduledir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"'
-  '';
-
-  patches = [
-    # adds missing libraries during compilation of test executables
-    ./testCmakeLinkTarget.patch
-  ];
-
-  passthru = { inherit mpi; };
-
-  nativeBuildInputs = [
-    cmake
-    gfortran
-    git
-    pkg-config
-  ];
-
-  buildInputs = [
-    fftw
-    blas
-    lapack
-    libmbd
-    libxc
-    hdf5
-  ]
-  ++ lib.optional enableMpi scalapack;
-
-  propagatedBuildInputs = lib.optional enableMpi mpi;
-  propagatedUserEnvPkgs = lib.optional enableMpi mpi;
-
-  cmakeFlags = [
-    (lib.strings.cmakeBool "BUILD_SHARED_LIBS" true)
-    (lib.strings.cmakeFeature "MBD_ROOT" "${libmbd}")
-    (lib.strings.cmakeBool "QE_ENABLE_OPENMP" true)
-    (lib.strings.cmakeBool "QE_ENABLE_LIBXCP" true)
-    (lib.strings.cmakeBool "QE_ENABLE_HDF5" true)
-    (lib.strings.cmakeFeature "QE_ENABLE_PLUGINS" "pw2qmcpack")
-    (lib.strings.cmakeBool "QE_ENABLE_MPI" enableMpi)
-    (lib.strings.cmakeBool "QE_ENABLE_MPI_MODULE" enableMpi)
-    (lib.strings.cmakeBool "QE_ENABLE_SCALAPACK" enableMpi)
-  ];
-
-  meta = {
-    description = "Electronic-structure calculations and materials modeling at the nanoscale";
-    longDescription = ''
-      Quantum ESPRESSO is an integrated suite of Open-Source computer codes for
-      electronic-structure calculations and materials modeling at the
-      nanoscale. It is based on density-functional theory, plane waves, and
-      pseudopotentials.
-    '';
-    homepage = "https://www.quantum-espresso.org/";
-    license = lib.licenses.gpl2;
-    platforms = [
-      "x86_64-linux"
-    ];
-    maintainers = [ lib.maintainers.costrouc ];
-  };
-}
diff --git a/pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch b/pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch
deleted file mode 100644
index fee96ab568a1..000000000000
--- a/pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/LAXlib/CMakeLists.txt b/LAXlib/CMakeLists.txt
-index 0ee056aa7..965d7ca9f 100644
---- a/LAXlib/CMakeLists.txt
-+++ b/LAXlib/CMakeLists.txt
-@@ -96,7 +96,8 @@ if(QE_ENABLE_TEST)
-         PRIVATE
-             qe_mpi_fortran
-             qe_lax
--            qe_lapack)
-+            qe_lapack
-+            qe_scalapack)
-     add_unit_test(test_qe_lax-r1-t1 1 1 $<TARGET_FILE:qe_lax_test>)
-     add_unit_test(test_qe_lax-r1-t3 1 3 $<TARGET_FILE:qe_lax_test>)
-     add_unit_test(test_qe_lax-r4-t1 4 1 $<TARGET_FILE:qe_lax_test>)
-diff --git a/LAXlib/tests/CMakeLists.txt b/LAXlib/tests/CMakeLists.txt
-index 6e4653390..a11c9ce6e 100644
---- a/LAXlib/tests/CMakeLists.txt
-+++ b/LAXlib/tests/CMakeLists.txt
-@@ -67,7 +67,8 @@ target_link_libraries(test_qe_lax_diagh_4
-         qe_lax
-         qe_utilx
-         qe_mpi_fortran
--        qe_lapack)
-+        qe_lapack
-+        qe_scalapack)
- add_unit_test(test_qe_lax_diagh_4-r1-t1 1 1 $<TARGET_FILE:test_qe_lax_diagh_4>)
- # np=2 exercises the partial-ortho-pool path: GRID2D_DIMS('S', 2, ...) gives
- # a 1x1 pool, leaving rank 1 outside. This is the configuration that
diff --git a/pkgs/by-name/qu/quantum-espresso/package.nix b/pkgs/by-name/qu/quantum-espresso/package.nix
new file mode 100644
index 000000000000..29274771c505
--- /dev/null
+++ b/pkgs/by-name/qu/quantum-espresso/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchFromGitHub,
+  git,
+  cmake,
+  gfortran,
+  pkg-config,
+  fftw,
+  blas,
+  lapack,
+  scalapack,
+  hdf5-fortran,
+  libmbd,
+  libxc,
+  enableMpi ? true,
+  mpi,
+}:
+
+assert !blas.isILP64;
+assert !lapack.isILP64;
+
+let
+  # "rev"s must exactly match the git submodule commits in the QE repo
+  gitSubmodules = {
+    devxlib = fetchFromGitLab {
+      group = "max-centre";
+      owner = "components";
+      repo = "devicexlib";
+      rev = "a6b89ef77b1ceda48e967921f1f5488d2df9226d";
+      hash = "sha256-p3fRplVG4YSN6ILNlOwf+aSEhpTJPXqiS1+wnzWVA2U=";
+    };
+
+    pw2qmcpack = fetchFromGitHub {
+      owner = "QMCPACK";
+      repo = "pw2qmcpack";
+      rev = "f72ab25fa4ea755c1b4b230ae8074b47d5509c70";
+      hash = "sha256-K1Z90xexsUvk4SdEb8FGryRal0GAFoLz3j1h/RT2nYw=";
+    };
+    # not from nixpkgs as QE links to version 3.1 of wannier90
+    wannier90 = fetchFromGitHub {
+      owner = "wannier-developers";
+      repo = "wannier90";
+      rev = "1d6b187374a2d50b509e5e79e2cab01a79ff7ce1";
+      hash = "sha256-+Mq7lM6WuwAnK/2FlDz9gNRIg2sRazQRezb3BfD0veY=";
+    };
+  };
+
+in
+stdenv.mkDerivation rec {
+  version = "7.6";
+  pname = "quantum-espresso";
+
+  src = fetchFromGitLab {
+    owner = "QEF";
+    repo = "q-e";
+    rev = "qe-${version}";
+    hash = "sha256-Qt2BG1R+5ZJ9Zciqi1mol1hIT7vGrA8+eKXC3XcmOF4=";
+  };
+
+  # add git submodules manually and fix pkg-config file
+  prePatch = ''
+    chmod -R +rwx external/
+
+    substituteInPlace external/devxlib.cmake \
+      --replace-fail "qe_git_submodule_update(external/devxlib)" ""
+    substituteInPlace external/wannier90.cmake \
+      --replace-fail "qe_git_submodule_update(external/wannier90)" ""
+    substituteInPlace external/CMakeLists.txt \
+      --replace-fail "qe_git_submodule_update(external/pw2qmcpack)" "" \
+      --replace-fail "qe_git_submodule_update(external/d3q)" "" \
+      --replace-fail "qe_git_submodule_update(external/qe-gipaw)" ""
+
+    ${toString (
+      builtins.attrValues (
+        builtins.mapAttrs (name: val: ''
+          cp -r ${val}/* external/${name}/.
+          chmod -R +rwx external/${name}
+        '') gitSubmodules
+      )
+    )}
+
+    substituteInPlace cmake/quantum_espresso.pc.in \
+      --replace-fail 'libdir="''${prefix}/@CMAKE_INSTALL_LIBDIR@"' 'libdir="@CMAKE_INSTALL_FULL_LIBDIR@"' \
+      --replace-fail 'includedir="''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/qe"' 'includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"' \
+      --replace-fail 'moduledir="''${prefix}/@QE_INSTALL_Fortran_MODULES@/qe"' 'moduledir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"'
+  '';
+
+  patches = [
+    # adds missing libraries during compilation of test executables
+    ./testCmakeLinkTarget.patch
+  ];
+
+  passthru = { inherit mpi; };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    git
+    pkg-config
+  ];
+
+  buildInputs = [
+    fftw
+    blas
+    lapack
+    libmbd
+    libxc
+    hdf5-fortran
+  ]
+  ++ lib.optional enableMpi scalapack;
+
+  propagatedBuildInputs = lib.optional enableMpi mpi;
+  propagatedUserEnvPkgs = lib.optional enableMpi mpi;
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.strings.cmakeFeature "MBD_ROOT" "${libmbd}")
+    (lib.strings.cmakeBool "QE_ENABLE_OPENMP" true)
+    (lib.strings.cmakeBool "QE_ENABLE_LIBXCP" true)
+    (lib.strings.cmakeBool "QE_ENABLE_HDF5" true)
+    (lib.strings.cmakeFeature "QE_ENABLE_PLUGINS" "pw2qmcpack")
+    (lib.strings.cmakeBool "QE_ENABLE_MPI" enableMpi)
+    (lib.strings.cmakeBool "QE_ENABLE_MPI_MODULE" enableMpi)
+    (lib.strings.cmakeBool "QE_ENABLE_SCALAPACK" enableMpi)
+  ];
+
+  meta = {
+    description = "Electronic-structure calculations and materials modeling at the nanoscale";
+    longDescription = ''
+      Quantum ESPRESSO is an integrated suite of Open-Source computer codes for
+      electronic-structure calculations and materials modeling at the
+      nanoscale. It is based on density-functional theory, plane waves, and
+      pseudopotentials.
+    '';
+    homepage = "https://www.quantum-espresso.org/";
+    license = lib.licenses.gpl2;
+    platforms = [
+      "x86_64-linux"
+    ];
+    maintainers = [ lib.maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/by-name/qu/quantum-espresso/testCmakeLinkTarget.patch b/pkgs/by-name/qu/quantum-espresso/testCmakeLinkTarget.patch
new file mode 100644
index 000000000000..fee96ab568a1
--- /dev/null
+++ b/pkgs/by-name/qu/quantum-espresso/testCmakeLinkTarget.patch
@@ -0,0 +1,28 @@
+diff --git a/LAXlib/CMakeLists.txt b/LAXlib/CMakeLists.txt
+index 0ee056aa7..965d7ca9f 100644
+--- a/LAXlib/CMakeLists.txt
++++ b/LAXlib/CMakeLists.txt
+@@ -96,7 +96,8 @@ if(QE_ENABLE_TEST)
+         PRIVATE
+             qe_mpi_fortran
+             qe_lax
+-            qe_lapack)
++            qe_lapack
++            qe_scalapack)
+     add_unit_test(test_qe_lax-r1-t1 1 1 $<TARGET_FILE:qe_lax_test>)
+     add_unit_test(test_qe_lax-r1-t3 1 3 $<TARGET_FILE:qe_lax_test>)
+     add_unit_test(test_qe_lax-r4-t1 4 1 $<TARGET_FILE:qe_lax_test>)
+diff --git a/LAXlib/tests/CMakeLists.txt b/LAXlib/tests/CMakeLists.txt
+index 6e4653390..a11c9ce6e 100644
+--- a/LAXlib/tests/CMakeLists.txt
++++ b/LAXlib/tests/CMakeLists.txt
+@@ -67,7 +67,8 @@ target_link_libraries(test_qe_lax_diagh_4
+         qe_lax
+         qe_utilx
+         qe_mpi_fortran
+-        qe_lapack)
++        qe_lapack
++        qe_scalapack)
+ add_unit_test(test_qe_lax_diagh_4-r1-t1 1 1 $<TARGET_FILE:test_qe_lax_diagh_4>)
+ # np=2 exercises the partial-ortho-pool path: GRID2D_DIMS('S', 2, ...) gives
+ # a 1x1 pool, leaving rank 1 outside. This is the configuration that
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a47584d91010..cb203f2cb7b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9391,10 +9391,6 @@ with pkgs;
 
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
 
-  quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
-    hdf5 = hdf5-fortran;
-  };
-
   siesta-mpi = callPackage ../by-name/si/siesta/package.nix { useMpi = true; };
 
   ### SCIENCE/BIOLOGY
