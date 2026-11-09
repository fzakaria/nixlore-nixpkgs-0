From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] tblite: move to pkgs/by-name
Date: Mon, 09 Nov 2026 15:33:59 +0000
Message-ID: <585531.patch.9ef991d979f8@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/9ef991d979f88c10bd681701c7e869f8d7be4701
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tblite/cmake-paths.patch      |  46 ++++++
 .../fix-c-api-visibility-gfortran16.patch     |  55 +++++++
 pkgs/by-name/tb/tblite/package.nix            | 152 ++++++++++++++++++
 pkgs/by-name/tb/tblite/python.nix             |  74 +++++++++
 .../chemistry/tblite/cmake-paths.patch        |  46 ------
 .../science/chemistry/tblite/default.nix      | 152 ------------------
 .../fix-c-api-visibility-gfortran16.patch     |  55 -------
 .../science/chemistry/tblite/python.nix       |  74 ---------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-packages.nix            |   2 +-
 10 files changed, 328 insertions(+), 330 deletions(-)
 create mode 100644 pkgs/by-name/tb/tblite/cmake-paths.patch
 create mode 100644 pkgs/by-name/tb/tblite/fix-c-api-visibility-gfortran16.patch
 create mode 100644 pkgs/by-name/tb/tblite/package.nix
 create mode 100644 pkgs/by-name/tb/tblite/python.nix
 delete mode 100644 pkgs/development/libraries/science/chemistry/tblite/cmake-paths.patch
 delete mode 100644 pkgs/development/libraries/science/chemistry/tblite/default.nix
 delete mode 100644 pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch
 delete mode 100644 pkgs/development/libraries/science/chemistry/tblite/python.nix

diff --git a/pkgs/by-name/tb/tblite/cmake-paths.patch b/pkgs/by-name/tb/tblite/cmake-paths.patch
new file mode 100644
index 000000000000..de418064dbce
--- /dev/null
+++ b/pkgs/by-name/tb/tblite/cmake-paths.patch
@@ -0,0 +1,46 @@
+Fix double absolute paths in generated cmake target files.
+
+When CMAKE_INSTALL_INCLUDEDIR is an absolute path (as in nixpkgs multi-output
+builds), the template concatenates it with CMAKE_INSTALL_PREFIX, producing
+paths like /nix/store/...-out//nix/store/...-dev/include. Use the full
+path variables instead.
+
+--- a/config/template-targets.cmake
++++ b/config/template-targets.cmake
+@@ -3,11 +3,11 @@
+ set(
+   TBLITE_INCLUDEDIRS
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@/@module-dir@"
+ )
+ find_library(
+   TBLITE_LIBRARIES
+   "@PROJECT_NAME@"
+-  PATHS "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
++  PATHS "@CMAKE_INSTALL_FULL_LIBDIR@"
+   NO_DEFAULT_PATH
+ )
+
+--- a/config/template.pc
++++ b/config/template.pc
+@@ -1,5 +1,5 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ fmoddir=@pkgconfig_fmoddir@
+
+ Name: @PROJECT_NAME@
+
+--- a/meson.build
++++ b/meson.build
+@@ -106,4 +106,6 @@
+     'CMAKE_INSTALL_PREFIX': get_option('prefix'),
+     'CMAKE_INSTALL_INCLUDEDIR': get_option('includedir'),
+     'CMAKE_INSTALL_LIBDIR': get_option('libdir'),
++    'CMAKE_INSTALL_FULL_INCLUDEDIR': get_option('includedir').startswith('/') ? get_option('includedir') : get_option('prefix') / get_option('includedir'),
++    'CMAKE_INSTALL_FULL_LIBDIR': get_option('libdir').startswith('/') ? get_option('libdir') : get_option('prefix') / get_option('libdir'),
+     'TBLITE_WITH_API': get_option('api') ? 'ON' : 'OFF',
diff --git a/pkgs/by-name/tb/tblite/fix-c-api-visibility-gfortran16.patch b/pkgs/by-name/tb/tblite/fix-c-api-visibility-gfortran16.patch
new file mode 100644
index 000000000000..5b841370b233
--- /dev/null
+++ b/pkgs/by-name/tb/tblite/fix-c-api-visibility-gfortran16.patch
@@ -0,0 +1,55 @@
+Several C-API functions with bind(C) were not declared as public in their
+Fortran modules, leading to link errors with gfortran 16.
+
+--- a/src/tblite/api/calculator.f90
++++ b/src/tblite/api/calculator.f90
+@@ -52,5 +52,8 @@
+       & set_calculator_accuracy_api, set_calculator_temperature_api, &
+-      & set_calculator_save_integrals_api
++      & set_calculator_save_integrals_api, set_calculator_guess_api
+    public :: get_singlepoint_api
++   public :: get_calculator_shell_count, get_calculator_shell_map, &
++      & get_calculator_angular_momenta, get_calculator_orbital_count, &
++      & get_calculator_orbital_map
+    public :: push_back_post_processing_param_api, push_back_post_processing_str_api, &
+       & push_back_post_processing_localization_api
+--- a/src/tblite/api/container.f90
++++ b/src/tblite/api/container.f90
+@@ -36,6 +36,7 @@
+    private
+ 
+    public :: vp_container, delete_container_api
++   public :: push_back_api, new_spin_polarization_api, new_electric_field_api
+ 
+ 
+    !> Void pointer to a container instance
+--- a/src/tblite/api/double_dictionary.f90
++++ b/src/tblite/api/double_dictionary.f90
+@@ -32,6 +32,7 @@
+    public :: vp_double_dictionary
+    public :: get_array_entry_index_api, get_n_entries_dict_api, get_label_entry_index_api, &
+       & get_array_size_index_api, get_array_entry_label_api, get_array_size_label_api
++   public :: delete_post_processing_api
+ 
+    type :: vp_double_dictionary
+       type(double_dictionary_type) :: ptr
+--- a/src/tblite/api/error.f90
++++ b/src/tblite/api/error.f90
+@@ -28,6 +28,7 @@
+ 
+    public :: vp_error
+    public :: new_error_api, check_error_api, clear_error_api, get_error_api, delete_error_api
++   public :: set_error_api
+ 
+ 
+    !> Void pointer to error handle
+--- a/src/tblite/api/result.f90
++++ b/src/tblite/api/result.f90
+@@ -41,6 +41,7 @@
+       & get_result_density_matrix_api, get_result_overlap_matrix_api, &
+       & get_result_hamiltonian_matrix_api, get_result_bond_orders_api, &
+       & get_post_processing_dict_api
++   public :: save_result_wavefunction_api, load_result_wavefunction_api
+ 
+ 
+    !> Void pointer holding results of a calculation
diff --git a/pkgs/by-name/tb/tblite/package.nix b/pkgs/by-name/tb/tblite/package.nix
new file mode 100644
index 000000000000..d0df82ad0671
--- /dev/null
+++ b/pkgs/by-name/tb/tblite/package.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  buildType ? "meson",
+  meson,
+  ninja,
+  cmake,
+  pkg-config,
+  blas,
+  lapack,
+  mctc-lib,
+  mstore,
+  toml-f,
+  multicharge,
+  dftd4,
+  simple-dftd3,
+  ddx,
+  hdf5-fortran,
+  trexio,
+  python3,
+  mpi,
+  scalapack,
+  mpiCheckPhaseHook,
+  enableMpi ? false,
+}:
+
+assert !blas.isILP64 && !lapack.isILP64;
+assert (
+  builtins.elem buildType [
+    "meson"
+    "cmake"
+  ]
+);
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tblite";
+  version = "0.8.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tblite";
+    repo = "tblite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mB083d8mGdDznIh1kTfiJ+yEeRbYScV3UWuAOsSdygg=";
+  };
+
+  patches = [
+    # Several C-API functions with bind(C) were not declared as public in their
+    # Fortran modules, leading to link errors with gfortran 16.
+    ./fix-c-api-visibility-gfortran16.patch
+
+    # Fix double absolute paths in generated cmake target files
+    ./cmake-paths.patch
+  ];
+
+  postPatch =
+    # Python scripts in test subdirectories to run the tests
+    ''
+      patchShebangs ./
+    '';
+
+  nativeBuildInputs = [
+    gfortran
+    pkg-config
+  ]
+  ++ lib.optionals (buildType == "meson") [
+    meson
+    ninja
+  ]
+  ++ lib.optionals (buildType == "cmake") [
+    cmake
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+    mctc-lib
+    mstore
+    toml-f
+    multicharge
+    dftd4
+    simple-dftd3
+    ddx
+    hdf5-fortran
+    trexio
+  ]
+  ++ lib.optionals enableMpi [
+    mpi
+    scalapack
+  ];
+
+  propagatedBuildInputs = lib.optional enableMpi mpi;
+
+  propagatedUserEnvPkgs = lib.optional enableMpi mpi;
+
+  mesonFlags = [
+    (lib.mesonBool "ddx" true)
+    (lib.mesonEnable "hdf5" true)
+    (lib.mesonEnable "trexio" true)
+    (lib.mesonBool "mpi" enableMpi)
+    (lib.mesonBool "scalapack" enableMpi)
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "TBLITE_WITH_DDX" true)
+    (lib.cmakeBool "TBLITE_WITH_HDF5" true)
+    (lib.cmakeBool "TBLITE_WITH_TREXIO" true)
+    (lib.cmakeBool "TBLITE_WITH_MPI" enableMpi)
+    (lib.cmakeBool "TBLITE_WITH_SCALAPACK" enableMpi)
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeCheckInputs = [
+    # Runs python test drivers (test/*/tester.py) during checkPhase, so it must be available on the
+    # build host (strictDeps)
+    python3
+  ]
+  ++ lib.optional enableMpi mpiCheckPhaseHook;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # `meson test` has no per-test exclusion flag (only whole suites via
+    # --suite/--no-suite), and the flaky `xtbml*` tests are spread across the
+    # `unit` and `cli` suites. Build the test list dynamically and drop the
+    # `xtbml*` entries by name.
+    meson test --no-rebuild --print-errorlogs --max-lines=1000000 \
+      --timeout-multiplier=0 \
+      $(meson test --list | sed 's/^.* - //' | grep ':' | grep -v 'xtbml')
+
+    runHook postCheck
+  '';
+
+  doCheck = buildType == "meson";
+
+  meta = {
+    description = "Light-weight tight-binding framework";
+    mainProgram = "tblite";
+    license = lib.licenses.lgpl3Plus;
+    homepage = "https://github.com/tblite/tblite";
+    changelog = "https://github.com/tblite/tblite/releases/tag/${finalAttrs.src.tag}";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+})
diff --git a/pkgs/by-name/tb/tblite/python.nix b/pkgs/by-name/tb/tblite/python.nix
new file mode 100644
index 000000000000..abb179836d1f
--- /dev/null
+++ b/pkgs/by-name/tb/tblite/python.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  meson-python,
+  meson,
+  ninja,
+  pkg-config,
+  gfortran,
+  setuptools,
+  cffi,
+  numpy,
+  tblite,
+  blas,
+  lapack,
+  mctc-lib,
+  mstore,
+  toml-f,
+  multicharge,
+  dftd4,
+  ddx,
+  hdf5-fortran,
+  trexio,
+  simple-dftd3,
+}:
+
+buildPythonPackage {
+  inherit (tblite)
+    pname
+    version
+    src
+    postPatch
+    meta
+    ;
+
+  pyproject = true;
+
+  sourceRoot = "source/python";
+
+  dontUseMesonConfigure = true;
+
+  nativeBuildInputs = [
+    meson-python
+    meson
+    ninja
+    pkg-config
+    gfortran
+    setuptools
+  ];
+
+  dependencies = [
+    cffi
+    numpy
+  ];
+
+  buildInputs = [
+    tblite
+    simple-dftd3
+    blas
+    lapack
+    mctc-lib
+    mstore
+    toml-f
+    multicharge
+    dftd4
+    ddx
+    hdf5-fortran
+    trexio
+  ];
+
+  pythonImportsCheck = [
+    "tblite"
+    "tblite.interface"
+  ];
+}
diff --git a/pkgs/development/libraries/science/chemistry/tblite/cmake-paths.patch b/pkgs/development/libraries/science/chemistry/tblite/cmake-paths.patch
deleted file mode 100644
index de418064dbce..000000000000
--- a/pkgs/development/libraries/science/chemistry/tblite/cmake-paths.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-Fix double absolute paths in generated cmake target files.
-
-When CMAKE_INSTALL_INCLUDEDIR is an absolute path (as in nixpkgs multi-output
-builds), the template concatenates it with CMAKE_INSTALL_PREFIX, producing
-paths like /nix/store/...-out//nix/store/...-dev/include. Use the full
-path variables instead.
-
---- a/config/template-targets.cmake
-+++ b/config/template-targets.cmake
-@@ -3,11 +3,11 @@
- set(
-   TBLITE_INCLUDEDIRS
--  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
--  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
-+  "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
-+  "@CMAKE_INSTALL_FULL_INCLUDEDIR@/@module-dir@"
- )
- find_library(
-   TBLITE_LIBRARIES
-   "@PROJECT_NAME@"
--  PATHS "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
-+  PATHS "@CMAKE_INSTALL_FULL_LIBDIR@"
-   NO_DEFAULT_PATH
- )
-
---- a/config/template.pc
-+++ b/config/template.pc
-@@ -1,5 +1,5 @@
- prefix=@CMAKE_INSTALL_PREFIX@
--libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
- fmoddir=@pkgconfig_fmoddir@
-
- Name: @PROJECT_NAME@
-
---- a/meson.build
-+++ b/meson.build
-@@ -106,4 +106,6 @@
-     'CMAKE_INSTALL_PREFIX': get_option('prefix'),
-     'CMAKE_INSTALL_INCLUDEDIR': get_option('includedir'),
-     'CMAKE_INSTALL_LIBDIR': get_option('libdir'),
-+    'CMAKE_INSTALL_FULL_INCLUDEDIR': get_option('includedir').startswith('/') ? get_option('includedir') : get_option('prefix') / get_option('includedir'),
-+    'CMAKE_INSTALL_FULL_LIBDIR': get_option('libdir').startswith('/') ? get_option('libdir') : get_option('prefix') / get_option('libdir'),
-     'TBLITE_WITH_API': get_option('api') ? 'ON' : 'OFF',
diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
deleted file mode 100644
index d0df82ad0671..000000000000
--- a/pkgs/development/libraries/science/chemistry/tblite/default.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gfortran,
-  buildType ? "meson",
-  meson,
-  ninja,
-  cmake,
-  pkg-config,
-  blas,
-  lapack,
-  mctc-lib,
-  mstore,
-  toml-f,
-  multicharge,
-  dftd4,
-  simple-dftd3,
-  ddx,
-  hdf5-fortran,
-  trexio,
-  python3,
-  mpi,
-  scalapack,
-  mpiCheckPhaseHook,
-  enableMpi ? false,
-}:
-
-assert !blas.isILP64 && !lapack.isILP64;
-assert (
-  builtins.elem buildType [
-    "meson"
-    "cmake"
-  ]
-);
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tblite";
-  version = "0.8.0";
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "tblite";
-    repo = "tblite";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-mB083d8mGdDznIh1kTfiJ+yEeRbYScV3UWuAOsSdygg=";
-  };
-
-  patches = [
-    # Several C-API functions with bind(C) were not declared as public in their
-    # Fortran modules, leading to link errors with gfortran 16.
-    ./fix-c-api-visibility-gfortran16.patch
-
-    # Fix double absolute paths in generated cmake target files
-    ./cmake-paths.patch
-  ];
-
-  postPatch =
-    # Python scripts in test subdirectories to run the tests
-    ''
-      patchShebangs ./
-    '';
-
-  nativeBuildInputs = [
-    gfortran
-    pkg-config
-  ]
-  ++ lib.optionals (buildType == "meson") [
-    meson
-    ninja
-  ]
-  ++ lib.optionals (buildType == "cmake") [
-    cmake
-  ];
-
-  buildInputs = [
-    blas
-    lapack
-    mctc-lib
-    mstore
-    toml-f
-    multicharge
-    dftd4
-    simple-dftd3
-    ddx
-    hdf5-fortran
-    trexio
-  ]
-  ++ lib.optionals enableMpi [
-    mpi
-    scalapack
-  ];
-
-  propagatedBuildInputs = lib.optional enableMpi mpi;
-
-  propagatedUserEnvPkgs = lib.optional enableMpi mpi;
-
-  mesonFlags = [
-    (lib.mesonBool "ddx" true)
-    (lib.mesonEnable "hdf5" true)
-    (lib.mesonEnable "trexio" true)
-    (lib.mesonBool "mpi" enableMpi)
-    (lib.mesonBool "scalapack" enableMpi)
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "TBLITE_WITH_DDX" true)
-    (lib.cmakeBool "TBLITE_WITH_HDF5" true)
-    (lib.cmakeBool "TBLITE_WITH_TREXIO" true)
-    (lib.cmakeBool "TBLITE_WITH_MPI" enableMpi)
-    (lib.cmakeBool "TBLITE_WITH_SCALAPACK" enableMpi)
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeCheckInputs = [
-    # Runs python test drivers (test/*/tester.py) during checkPhase, so it must be available on the
-    # build host (strictDeps)
-    python3
-  ]
-  ++ lib.optional enableMpi mpiCheckPhaseHook;
-
-  checkPhase = ''
-    runHook preCheck
-
-    # `meson test` has no per-test exclusion flag (only whole suites via
-    # --suite/--no-suite), and the flaky `xtbml*` tests are spread across the
-    # `unit` and `cli` suites. Build the test list dynamically and drop the
-    # `xtbml*` entries by name.
-    meson test --no-rebuild --print-errorlogs --max-lines=1000000 \
-      --timeout-multiplier=0 \
-      $(meson test --list | sed 's/^.* - //' | grep ':' | grep -v 'xtbml')
-
-    runHook postCheck
-  '';
-
-  doCheck = buildType == "meson";
-
-  meta = {
-    description = "Light-weight tight-binding framework";
-    mainProgram = "tblite";
-    license = lib.licenses.lgpl3Plus;
-    homepage = "https://github.com/tblite/tblite";
-    changelog = "https://github.com/tblite/tblite/releases/tag/${finalAttrs.src.tag}";
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.sheepforce ];
-  };
-})
diff --git a/pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch b/pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch
deleted file mode 100644
index 5b841370b233..000000000000
--- a/pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-Several C-API functions with bind(C) were not declared as public in their
-Fortran modules, leading to link errors with gfortran 16.
-
---- a/src/tblite/api/calculator.f90
-+++ b/src/tblite/api/calculator.f90
-@@ -52,5 +52,8 @@
-       & set_calculator_accuracy_api, set_calculator_temperature_api, &
--      & set_calculator_save_integrals_api
-+      & set_calculator_save_integrals_api, set_calculator_guess_api
-    public :: get_singlepoint_api
-+   public :: get_calculator_shell_count, get_calculator_shell_map, &
-+      & get_calculator_angular_momenta, get_calculator_orbital_count, &
-+      & get_calculator_orbital_map
-    public :: push_back_post_processing_param_api, push_back_post_processing_str_api, &
-       & push_back_post_processing_localization_api
---- a/src/tblite/api/container.f90
-+++ b/src/tblite/api/container.f90
-@@ -36,6 +36,7 @@
-    private
- 
-    public :: vp_container, delete_container_api
-+   public :: push_back_api, new_spin_polarization_api, new_electric_field_api
- 
- 
-    !> Void pointer to a container instance
---- a/src/tblite/api/double_dictionary.f90
-+++ b/src/tblite/api/double_dictionary.f90
-@@ -32,6 +32,7 @@
-    public :: vp_double_dictionary
-    public :: get_array_entry_index_api, get_n_entries_dict_api, get_label_entry_index_api, &
-       & get_array_size_index_api, get_array_entry_label_api, get_array_size_label_api
-+   public :: delete_post_processing_api
- 
-    type :: vp_double_dictionary
-       type(double_dictionary_type) :: ptr
---- a/src/tblite/api/error.f90
-+++ b/src/tblite/api/error.f90
-@@ -28,6 +28,7 @@
- 
-    public :: vp_error
-    public :: new_error_api, check_error_api, clear_error_api, get_error_api, delete_error_api
-+   public :: set_error_api
- 
- 
-    !> Void pointer to error handle
---- a/src/tblite/api/result.f90
-+++ b/src/tblite/api/result.f90
-@@ -41,6 +41,7 @@
-       & get_result_density_matrix_api, get_result_overlap_matrix_api, &
-       & get_result_hamiltonian_matrix_api, get_result_bond_orders_api, &
-       & get_post_processing_dict_api
-+   public :: save_result_wavefunction_api, load_result_wavefunction_api
- 
- 
-    !> Void pointer holding results of a calculation
diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
deleted file mode 100644
index abb179836d1f..000000000000
--- a/pkgs/development/libraries/science/chemistry/tblite/python.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  meson-python,
-  meson,
-  ninja,
-  pkg-config,
-  gfortran,
-  setuptools,
-  cffi,
-  numpy,
-  tblite,
-  blas,
-  lapack,
-  mctc-lib,
-  mstore,
-  toml-f,
-  multicharge,
-  dftd4,
-  ddx,
-  hdf5-fortran,
-  trexio,
-  simple-dftd3,
-}:
-
-buildPythonPackage {
-  inherit (tblite)
-    pname
-    version
-    src
-    postPatch
-    meta
-    ;
-
-  pyproject = true;
-
-  sourceRoot = "source/python";
-
-  dontUseMesonConfigure = true;
-
-  nativeBuildInputs = [
-    meson-python
-    meson
-    ninja
-    pkg-config
-    gfortran
-    setuptools
-  ];
-
-  dependencies = [
-    cffi
-    numpy
-  ];
-
-  buildInputs = [
-    tblite
-    simple-dftd3
-    blas
-    lapack
-    mctc-lib
-    mstore
-    toml-f
-    multicharge
-    dftd4
-    ddx
-    hdf5-fortran
-    trexio
-  ];
-
-  pythonImportsCheck = [
-    "tblite"
-    "tblite.interface"
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e5e59483a6e..b27a6e045e62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5776,8 +5776,6 @@ with pkgs;
 
   simple-dftd3 = callPackage ../development/libraries/science/chemistry/simple-dftd3 { };
 
-  tblite = callPackage ../development/libraries/science/chemistry/tblite { };
-
   ## libGL/libGLU/Mesa stuff
 
   # Default libGL implementation.
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efba6508b677..0ae72237391d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20653,7 +20653,7 @@ self: super: with self; {
 
   tblib = callPackage ../development/python-modules/tblib { };
 
-  tblite = callPackage ../development/libraries/science/chemistry/tblite/python.nix {
+  tblite = callPackage ../by-name/tb/tblite/python.nix {
     inherit (pkgs)
       tblite
       meson
