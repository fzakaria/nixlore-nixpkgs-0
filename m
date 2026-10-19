From: "Martin Thuemmler" <martin.thuemmler@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quantum-espresso: 7.5 -> 7.6
Date: Mon, 19 Oct 2026 14:18:15 +0000
Message-ID: <576015.patch.ef60e831b356@nixpkgs.nixlore.dev>
In-Reply-To: <576015@nixpkgs.nixlore.dev>
References: <576015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576015/commits/ef60e831b35640a5c32c13cdb94f14d41d57dece
X-GitHub-Login: mathunje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chemistry/quantum-espresso/default.nix    | 54 +++++++-------
 .../quantum-espresso/findLibxc.patch          | 70 -------------------
 .../testCmakeLinkTarget.patch                 | 28 ++++++++
 3 files changed, 57 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/applications/science/chemistry/quantum-espresso/findLibxc.patch
 create mode 100644 pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch

diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
index 2e5bd1ebe4db..7253a8280691 100644
--- a/pkgs/applications/science/chemistry/quantum-espresso/default.nix
+++ b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
@@ -11,7 +11,6 @@
   blas,
   lapack,
   scalapack,
-  wannier90,
   hdf5,
   libmbd,
   libxc,
@@ -39,18 +38,25 @@ let
       rev = "f72ab25fa4ea755c1b4b230ae8074b47d5509c70";
       hash = "sha256-K1Z90xexsUvk4SdEb8FGryRal0GAFoLz3j1h/RT2nYw=";
     };
+    # not from nixpkgs as QE links to version 3.1 of wannier90
+    wannier90 = fetchFromGitHub {
+      owner = "wannier-developers";
+      repo = "wannier90";
+      rev = "1d6b187374a2d50b509e5e79e2cab01a79ff7ce1";
+      hash = "sha256-+Mq7lM6WuwAnK/2FlDz9gNRIg2sRazQRezb3BfD0veY=";
+    };
   };
 
 in
 stdenv.mkDerivation rec {
-  version = "7.5";
+  version = "7.6";
   pname = "quantum-espresso";
 
   src = fetchFromGitLab {
     owner = "QEF";
     repo = "q-e";
     rev = "qe-${version}";
-    hash = "sha256-8/7++v53VDfn2P/QcrFRjUSygik3gintVMQwLU4nE24=";
+    hash = "sha256-Qt2BG1R+5ZJ9Zciqi1mol1hIT7vGrA8+eKXC3XcmOF4=";
   };
 
   # add git submodules manually and fix pkg-config file
@@ -58,11 +64,13 @@ stdenv.mkDerivation rec {
     chmod -R +rwx external/
 
     substituteInPlace external/devxlib.cmake \
-      --replace "qe_git_submodule_update(external/devxlib)" ""
+      --replace-fail "qe_git_submodule_update(external/devxlib)" ""
+    substituteInPlace external/wannier90.cmake \
+      --replace-fail "qe_git_submodule_update(external/wannier90)" ""
     substituteInPlace external/CMakeLists.txt \
-      --replace "qe_git_submodule_update(external/pw2qmcpack)" "" \
-      --replace "qe_git_submodule_update(external/d3q)" "" \
-      --replace "qe_git_submodule_update(external/qe-gipaw)" ""
+      --replace-fail "qe_git_submodule_update(external/pw2qmcpack)" "" \
+      --replace-fail "qe_git_submodule_update(external/d3q)" "" \
+      --replace-fail "qe_git_submodule_update(external/qe-gipaw)" ""
 
     ${toString (
       builtins.attrValues (
@@ -74,14 +82,14 @@ stdenv.mkDerivation rec {
     )}
 
     substituteInPlace cmake/quantum_espresso.pc.in \
-      --replace 'libdir="''${prefix}/@CMAKE_INSTALL_LIBDIR@"' 'libdir="@CMAKE_INSTALL_FULL_LIBDIR@"' \
-      --replace 'includedir="''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/qe"' 'includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"' \
-      --replace 'moduledir="''${prefix}/@QE_INSTALL_Fortran_MODULES@/qe"' 'moduledir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"'
+      --replace-fail 'libdir="''${prefix}/@CMAKE_INSTALL_LIBDIR@"' 'libdir="@CMAKE_INSTALL_FULL_LIBDIR@"' \
+      --replace-fail 'includedir="''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/qe"' 'includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"' \
+      --replace-fail 'moduledir="''${prefix}/@QE_INSTALL_Fortran_MODULES@/qe"' 'moduledir="@CMAKE_INSTALL_FULL_INCLUDEDIR@/qe"'
   '';
 
   patches = [
-    # this patch reverts commit 5fb5a679, which enforced static library builds.
-    ./findLibxc.patch
+    # adds missing libraries during compilation of test executables
+    ./testCmakeLinkTarget.patch
   ];
 
   passthru = { inherit mpi; };
@@ -97,7 +105,6 @@ stdenv.mkDerivation rec {
     fftw
     blas
     lapack
-    wannier90
     libmbd
     libxc
     hdf5
@@ -108,18 +115,15 @@ stdenv.mkDerivation rec {
   propagatedUserEnvPkgs = lib.optional enableMpi mpi;
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DWANNIER90_ROOT=${wannier90}"
-    "-DMBD_ROOT=${libmbd}"
-    "-DQE_ENABLE_OPENMP=ON"
-    "-DQE_ENABLE_LIBXC=ON"
-    "-DQE_ENABLE_HDF5=ON"
-    "-DQE_ENABLE_PLUGINS=pw2qmcpack"
-  ]
-  ++ lib.optionals enableMpi [
-    "-DQE_ENABLE_MPI=ON"
-    "-DQE_ENABLE_MPI_MODULE=ON"
-    "-DQE_ENABLE_SCALAPACK=ON"
+    (lib.strings.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.strings.cmakeFeature "MBD_ROOT" "${libmbd}")
+    (lib.strings.cmakeBool "QE_ENABLE_OPENMP" true)
+    (lib.strings.cmakeBool "QE_ENABLE_LIBXCP" true)
+    (lib.strings.cmakeBool "QE_ENABLE_HDF5" true)
+    (lib.strings.cmakeFeature "QE_ENABLE_PLUGINS" "pw2qmcpack")
+    (lib.strings.cmakeBool "QE_ENABLE_MPI" enableMpi)
+    (lib.strings.cmakeBool "QE_ENABLE_MPI_MODULE" enableMpi)
+    (lib.strings.cmakeBool "QE_ENABLE_SCALAPACK" enableMpi)
   ];
 
   meta = {
diff --git a/pkgs/applications/science/chemistry/quantum-espresso/findLibxc.patch b/pkgs/applications/science/chemistry/quantum-espresso/findLibxc.patch
deleted file mode 100644
index 76c592360c97..000000000000
--- a/pkgs/applications/science/chemistry/quantum-espresso/findLibxc.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-diff --git a/cmake/FindLibxc.cmake b/cmake/FindLibxc.cmake
-index 011a36b77..226f38051 100644
---- a/cmake/FindLibxc.cmake
-+++ b/cmake/FindLibxc.cmake
-@@ -1,45 +1,50 @@
--include(FindPackageHandleStandardArgs)
--find_package(PkgConfig REQUIRED)
--
- pkg_search_module(_LIBXC libxc>=${Libxc_FIND_VERSION})
-
--find_library(LIBXC_LIBRARIES NAMES libxc.a
-+find_library(LIBXC_LIBRARIES NAMES xc
-   PATH_SUFFIXES lib
-   HINTS
--  ${LIBXC_ROOT}
-   ENV EBROOTLIBXC
-   ENV LIBXCROOT
-   ${_LIBXC_LIBRARY_DIRS}
-   DOC "libxc libraries list")
-
--find_library(LIBXC_LIBRARIES_F03 NAMES libxcf03.a
-+find_library(LIBXC_LIBRARIES_F90 NAMES xcf90
-   PATH_SUFFIXES lib
-   HINTS
--  ${LIBXC_ROOT}
-   ENV EBROOTLIBXC
-   ENV LIBXCROOT
-   ${_LIBXC_LIBRARY_DIRS}
-   DOC "libxc libraries list")
-
-+find_library(LIBXC_LIBRARIES_F03 NAMES xcf03
-+  PATH_SUFFIXES lib
-+  HINTS
-+  ENV EBROOTLIBXC
-+  ENV LIBXCROOT
-+  ${_LIBXC_LIBRARY_DIRS})
- find_path(LIBXC_INCLUDE_DIR NAMES xc.h
-   PATH_SUFFIXES inc include
-   HINTS
--  ${LIBXC_ROOT}
-   ${_LIBXC_INCLUDE_DIRS}
-   ENV EBROOTLIBXC
-   ENV LIBXCROOT)
-
-+find_path(LIBXC_INCLUDE_DIR_F90 NAMES xc_f90_lib_m.mod
-+  PATH_SUFFIXES inc include
-+  HINTS
-+  ${_LIBXC_INCLUDE_DIRS}
-+  ENV EBROOTLIBXC
-+  ENV LIBXCROOT)
- find_path(LIBXC_INCLUDE_DIR_F03 NAMES xc_f03_lib_m.mod
-   PATH_SUFFIXES inc include
-   HINTS
--  ${LIBXC_ROOT}
-   ${_LIBXC_INCLUDE_DIRS}
-   ENV EBROOTLIBXC
-   ENV LIBXCROOT)
-
- find_package_handle_standard_args(Libxc DEFAULT_MSG LIBXC_LIBRARIES LIBXC_INCLUDE_DIR)
-
--if (${Libxc_FOUND} AND LIBXC_LIBRARIES_F03 AND LIBXC_INCLUDE_DIR_F03)
-+if (${Libxc_FOUND} AND LIBXC_LIBRARIES_F90 AND LIBXC_LIBRARIES_F03 AND LIBXC_INCLUDE_DIR_F90 AND LIBXC_INCLUDE_DIR_F03)
-   if(_LIBXC_VERSION)
-     set(Libxc_VERSION ${_LIBXC_VERSION})
-   else()
-@@ -53,4 +58,3 @@ if (${Libxc_FOUND} AND LIBXC_LIBRARIES_F03 AND LIBXC_INCLUDE_DIR_F03)
- else()
-   unset(Libxc_FOUND)
- endif()
--
diff --git a/pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch b/pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch
new file mode 100644
index 000000000000..fee96ab568a1
--- /dev/null
+++ b/pkgs/applications/science/chemistry/quantum-espresso/testCmakeLinkTarget.patch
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
