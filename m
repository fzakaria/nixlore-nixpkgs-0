From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tblite: fix gcc 16 compatibility
Date: Wed, 07 Oct 2026 11:46:50 +0000
Message-ID: <571284.patch.d8fccc86f9f9@nixpkgs.nixlore.dev>
In-Reply-To: <571284@nixpkgs.nixlore.dev>
References: <571284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571284/commits/d8fccc86f9f9afb631a779fa43a8c0145be90306
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/tblite/default.nix      |  4 ++
 .../fix-c-api-visibility-gfortran16.patch     | 58 +++++++++++++++++++
 .../science/chemistry/tblite/python.nix       |  6 +-
 3 files changed, 63 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch

diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
index a10cea0d64db..c4b9753c6a14 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/default.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/default.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fix wrong paths in pkg-config file
     ./pkgconfig.patch
+
+    # Several C-API functions with bind(C) were not declared as public in their
+    # Fortran modules, leading to link errors with gfortran 16.
+    ./fix-c-api-visibility-gfortran16.patch
   ];
 
   postPatch =
diff --git a/pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch b/pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch
new file mode 100644
index 000000000000..87b2476c1e7b
--- /dev/null
+++ b/pkgs/development/libraries/science/chemistry/tblite/fix-c-api-visibility-gfortran16.patch
@@ -0,0 +1,58 @@
+Several C-API functions with bind(C) were not declared as public in their
+Fortran modules, leading to link errors with gfortran 16.
+
+--- a/src/tblite/api/calculator.f90
++++ b/src/tblite/api/calculator.f90
+@@ -46,8 +46,11 @@
+       & new_xtb_calculator_api
+    public :: set_calculator_mixer_damping_api, set_calculator_max_iter_api, &
+       & set_calculator_accuracy_api, set_calculator_temperature_api, &
+-      & set_calculator_save_integrals_api
++      & set_calculator_save_integrals_api, set_calculator_guess_api
+    public :: get_singlepoint_api
++   public :: get_calculator_shell_count, get_calculator_shell_map, &
++      & get_calculator_angular_momenta, get_calculator_orbital_count, &
++      & get_calculator_orbital_map
+    public :: push_back_post_processing_param_api, push_back_post_processing_str_api
+ 
+ 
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
diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
index 0c481ee391bb..7a9bead40c95 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/python.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/python.nix
@@ -24,6 +24,7 @@ buildPythonPackage {
     version
     src
     postPatch
+    patches
     meta
     ;
 
@@ -56,11 +57,6 @@ buildPythonPackage {
     numpy
   ];
 
-  patches = [
-    # Add multicharge to the meson deps; otherwise we get missing mod_multicharge errors
-    ./0001-fix-multicharge-dep-needed-for-static-compilation.patch
-  ];
-
   pyproject = false;
   pythonImportsCheck = [
     "tblite"
