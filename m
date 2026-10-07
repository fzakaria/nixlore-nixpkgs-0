From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elpa: fix build with GCC 16
Date: Wed, 07 Oct 2026 12:11:50 +0000
Message-ID: <571291.patch.9c10d75bb48a@nixpkgs.nixlore.dev>
In-Reply-To: <571291@nixpkgs.nixlore.dev>
References: <571291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571291/commits/9c10d75bb48ad52b940eeefb4159df09da7577d2
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GLM-5.2 in Kilo-Code 7.6.2/VSCodium 1.126.04524
---
 .../fix-c-api-visibility-gfortran16.patch     | 113 ++++++++++++++++++
 pkgs/by-name/el/elpa/package.nix              |   4 +
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/el/elpa/fix-c-api-visibility-gfortran16.patch

diff --git a/pkgs/by-name/el/elpa/fix-c-api-visibility-gfortran16.patch b/pkgs/by-name/el/elpa/fix-c-api-visibility-gfortran16.patch
new file mode 100644
index 000000000000..502c1540472d
--- /dev/null
+++ b/pkgs/by-name/el/elpa/fix-c-api-visibility-gfortran16.patch
@@ -0,0 +1,113 @@
+--- a/src/elpa_impl.F90
++++ b/src/elpa_impl.F90
+@@ -74,6 +74,110 @@
+ 
+   private
+   public :: elpa_impl_allocate
++  ! Make C-API functions with bind(C) public for gfortran 16 compatibility
++  public :: elpa_autotune_impl_deallocate
++  public :: elpa_autotune_load_state_c
++  public :: elpa_autotune_print_best_c
++  public :: elpa_autotune_print_state_c
++  public :: elpa_autotune_save_state_c
++  public :: elpa_autotune_set_api_version_c
++  public :: elpa_autotune_set_best_c
++  public :: elpa_autotune_setup_c
++  public :: elpa_autotune_step_c
++  public :: elpa_choleksy_a_h_a_d_c
++  public :: elpa_choleksy_a_h_a_dc_c
++  public :: elpa_choleksy_a_h_a_f_c
++  public :: elpa_choleksy_a_h_a_fc_c
++  public :: elpa_choleksy_d_ptr_d_c
++  public :: elpa_choleksy_d_ptr_dc_c
++  public :: elpa_choleksy_d_ptr_f_c
++  public :: elpa_choleksy_d_ptr_fc_c
++  public :: elpa_eigenvalues_a_h_a_d_c
++  public :: elpa_eigenvalues_a_h_a_dc_c
++  public :: elpa_eigenvalues_a_h_a_f_c
++  public :: elpa_eigenvalues_a_h_a_fc_c
++  public :: elpa_eigenvalues_d_ptr_d_c
++  public :: elpa_eigenvalues_d_ptr_dc_c
++  public :: elpa_eigenvalues_d_ptr_f_c
++  public :: elpa_eigenvalues_d_ptr_fc_c
++  public :: elpa_eigenvectors_a_h_a_d_c
++  public :: elpa_eigenvectors_a_h_a_dc_c
++  public :: elpa_eigenvectors_a_h_a_f_c
++  public :: elpa_eigenvectors_a_h_a_fc_c
++  public :: elpa_eigenvectors_d_ptr_d_c
++  public :: elpa_eigenvectors_d_ptr_dc_c
++  public :: elpa_eigenvectors_d_ptr_f_c
++  public :: elpa_eigenvectors_d_ptr_fc_c
++  public :: elpa_generalized_eigenvalues_a_h_a_d_c
++  public :: elpa_generalized_eigenvalues_a_h_a_dc_c
++  public :: elpa_generalized_eigenvalues_a_h_a_f_c
++  public :: elpa_generalized_eigenvalues_a_h_a_fc_c
++  public :: elpa_generalized_eigenvalues_d_ptr_d_c
++  public :: elpa_generalized_eigenvalues_d_ptr_dc_c
++  public :: elpa_generalized_eigenvalues_d_ptr_f_c
++  public :: elpa_generalized_eigenvalues_d_ptr_fc_c
++  public :: elpa_generalized_eigenvectors_a_h_a_d_c
++  public :: elpa_generalized_eigenvectors_a_h_a_dc_c
++  public :: elpa_generalized_eigenvectors_a_h_a_f_c
++  public :: elpa_generalized_eigenvectors_a_h_a_fc_c
++  public :: elpa_generalized_eigenvectors_d_ptr_d_c
++  public :: elpa_generalized_eigenvectors_d_ptr_dc_c
++  public :: elpa_generalized_eigenvectors_d_ptr_f_c
++  public :: elpa_generalized_eigenvectors_d_ptr_fc_c
++  public :: elpa_get_double_c
++  public :: elpa_get_float_c
++  public :: elpa_get_integer_c
++  public :: elpa_hermitian_multiply_a_h_a_d_c
++  public :: elpa_hermitian_multiply_a_h_a_dc_c
++  public :: elpa_hermitian_multiply_a_h_a_f_c
++  public :: elpa_hermitian_multiply_a_h_a_fc_c
++  public :: elpa_hermitian_multiply_d_ptr_d_c
++  public :: elpa_hermitian_multiply_d_ptr_dc_c
++  public :: elpa_hermitian_multiply_d_ptr_f_c
++  public :: elpa_hermitian_multiply_d_ptr_fc_c
++  public :: elpa_impl_allocate_c
++  public :: elpa_impl_deallocate_c
++  public :: elpa_invert_trm_a_h_a_d_c
++  public :: elpa_invert_trm_a_h_a_dc_c
++  public :: elpa_invert_trm_a_h_a_f_c
++  public :: elpa_invert_trm_a_h_a_fc_c
++  public :: elpa_invert_trm_d_ptr_d_c
++  public :: elpa_invert_trm_d_ptr_dc_c
++  public :: elpa_invert_trm_d_ptr_f_c
++  public :: elpa_invert_trm_d_ptr_fc_c
++  public :: elpa_load_settings_c
++  public :: elpa_print_settings_c
++  public :: elpa_print_times_c
++  public :: elpa_pxgemm_multiply_a_h_a_d_c
++  public :: elpa_pxgemm_multiply_a_h_a_dc_c
++  public :: elpa_pxgemm_multiply_a_h_a_f_c
++  public :: elpa_pxgemm_multiply_a_h_a_fc_c
++  public :: elpa_pxgemm_multiply_d_ptr_d_c
++  public :: elpa_pxgemm_multiply_d_ptr_dc_c
++  public :: elpa_pxgemm_multiply_d_ptr_f_c
++  public :: elpa_pxgemm_multiply_d_ptr_fc_c
++  public :: elpa_set_double_c
++  public :: elpa_set_float_c
++  public :: elpa_set_integer_c
++  public :: elpa_setup_c
++  public :: elpa_skew_eigenvalues_a_h_a_d_c
++  public :: elpa_skew_eigenvalues_a_h_a_f_c
++  public :: elpa_skew_eigenvalues_d_ptr_d_c
++  public :: elpa_skew_eigenvalues_d_ptr_f_c
++  public :: elpa_skew_eigenvectors_a_h_a_d_c
++  public :: elpa_skew_eigenvectors_a_h_a_f_c
++  public :: elpa_skew_eigenvectors_d_ptr_d_c
++  public :: elpa_skew_eigenvectors_d_ptr_f_c
++  public :: elpa_solve_tridiagonal_d_c
++  public :: elpa_solve_tridiagonal_dc_c
++  public :: elpa_solve_tridiagonal_f_c
++  public :: elpa_solve_tridiagonal_fc_c
++  public :: elpa_store_settings_c
++  public :: elpa_timer_start_c
++  public :: elpa_timer_stop_c
++#if defined(WITH_NVIDIA_GPU_VERSION) || defined(WITH_AMD_GPU_VERSION) || defined(WITH_OPENMP_OFFLOAD_GPU_VERSION) || defined(WITH_SYCL_GPU_VERSION)
++  public :: elpa_setup_gpu_c
++#endif
+ 
+   integer(kind=c_int), private :: autotune_level, autotune_domain
+   logical, private, save       :: autotune_substeps_done1stage(0:ELPA_NUMBER_OF_AUTOTUNE_LEVELS-1) = .false.
diff --git a/pkgs/by-name/el/elpa/package.nix b/pkgs/by-name/el/elpa/package.nix
index 442a21b28b19..aceccd38a52e 100644
--- a/pkgs/by-name/el/elpa/package.nix
+++ b/pkgs/by-name/el/elpa/package.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Use a plain name for the pkg-config file
     ./pkg-config.patch
+
+    # Several C-API functions with bind(C) were not declared as public in their
+    # Fortran module, leading to link errors with gfortran 16.
+    ./fix-c-api-visibility-gfortran16.patch
   ];
 
   postPatch = ''
