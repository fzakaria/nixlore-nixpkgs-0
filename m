From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyscf: cleanup, re-enable on aarch64-linux
Date: Fri, 04 Sep 2026 13:24:40 +0000
Message-ID: <559885.patch.e4c5854d56b8@nixpkgs.nixlore.dev>
In-Reply-To: <559885@nixpkgs.nixlore.dev>
References: <559885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559885/commits/e4c5854d56b8f06187a02269f0cc66c63c6de02d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscf/default.nix          | 105 +++++++++++-------
 1 file changed, 64 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index ddf32de381ed..9b519d73b13d 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -1,12 +1,12 @@
 {
-  buildPythonPackage,
   lib,
+  stdenv,
+  buildPythonPackage,
   fetchFromGitHub,
 
   # build-sysetm
   cmake,
   setuptools,
-  wheel,
 
   # build inputs
   blas,
@@ -23,6 +23,7 @@
   cppe,
 
   # tests
+  pytest-xdist,
   pytestCheckHook,
 }:
 
@@ -30,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   pname = "pyscf";
   version = "2.14.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pyscf";
@@ -38,18 +40,18 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-9FyiN5VrFpZ6Q4JFvNn1gVQJq4KQysiL5Sz5E+fSC5U=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "cmake<4.0" "cmake"
+  '';
+
   # setup.py calls Cmake and passes the arguments in CMAKE_CONFIGURE_ARGS to cmake.
   build-system = [
     setuptools
-    wheel
     cmake
   ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "cmake<4.0" "cmake"
-  '';
   dontUseCmakeConfigure = true;
+
   preConfigure = ''
     export CMAKE_CONFIGURE_ARGS="-DBUILD_LIBCINT=0 -DBUILD_LIBXC=0 -DBUILD_XCFUN=0"
     PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
@@ -73,67 +75,88 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.cppe;
   pythonImportsCheck = [ "pyscf" ];
-  preCheck = ''
+  preCheck =
     # Set config used by tests to ensure reproducibility
-    echo 'pbc_tools_pbc_fft_engine = "NUMPY"' > pyscf/pyscf_config.py
-    ulimit -s 20000
-    export PYSCF_CONFIG_FILE=$(pwd)/pyscf/pyscf_config.py
-  '';
+    ''
+      echo 'pbc_tools_pbc_fft_engine = "NUMPY"' > pyscf/pyscf_config.py
+      ulimit -s 20000
+      export PYSCF_CONFIG_FILE=$(pwd)/pyscf/pyscf_config.py
+    '';
 
-  # Numerically slightly off tests
   disabledTests = [
-    "test_rdm_trace"
-    "test_tdhf_singlet"
-    "test_ab_hf"
-    "test_ea"
-    "test_bz"
+    # Numerically slightly off tests
+    "call_in_background"
     "h2o_vdz"
-    "test_mc2step_4o4e"
-    "test_ks_noimport"
-    "test_jk_hermi0"
-    "test_j_kpts"
-    "test_k_kpts"
-    "test_lda"
     "high_cost"
-    "skip"
-    "call_in_background"
     "libxc_cam_beta_bug"
+    "skip"
+    "test_ab_hf"
+    "test_bz"
+    "test_collinear_kgks_gga"
+    "test_ea"
+    "test_ee_adc3"
+    "test_finite_diff_df_roks_grad"
     "test_finite_diff_rks_eph"
-    "test_finite_diff_uks_eph"
     "test_finite_diff_roks_grad"
-    "test_finite_diff_df_roks_grad"
+    "test_finite_diff_uks_eph"
     "test_frac_particles"
     "test_gwac_pade_frozen"
+    "test_j_kpts"
+    "test_jk_hermi0"
+    "test_k_kpts"
+    "test_ks_noimport"
+    "test_lda"
+    "test_libxc_gga_deriv4"
+    "test_mc2step_4o4e"
+    "test_n3_cis_ewald"
     "test_nosymm_sa4_newton"
     "test_pipek"
-    "test_n3_cis_ewald"
-    "test_veff"
-    "test_collinear_kgks_gga"
-    "test_libxc_gga_deriv4"
+    "test_rdm_trace"
     "test_sacasscf_grad"
-    "test_sparse_dot"
     "test_set_param_named"
+    "test_sparse_dot"
+    "test_tdhf_singlet"
+    "test_veff"
+
+    # Flaky when using pytest-xdist:
+    #   NotImplementedError: Guess type not implemented
+    "test_ee_adc2x_cis"
+    #   AttributeError: 'UADCIP' object has no attribute 'f_ov'
+    "test_ee_adc2x"
+    #   BlockingIOError: [Errno 11] Unable to synchronously open file
+    "test_khf_newton"
+    "test_get_rho"
+    "test_init_guess_from_chkfile"
+    "test_kghf"
+    #   TypeError: '>' not supported between instances of 'list' and 'int'
+    "test_to_khf_with_chkfile"
+
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Numerically slightly off tests
+    "test_ee_adc2x"
+    "test_vs_libxc_rks"
+    "test_vs_libxc_uks"
+    "test_xcfun_gga_deriv3"
   ];
 
   disabledTestPaths = [
-    "pyscf/pbc/tdscf"
-    "pyscf/pbc/gw"
-    "pyscf/nac/test/test_sacasscf.py"
     "pyscf/grad/test/test_casscf.py"
+    "pyscf/nac/test/test_sacasscf.py"
+    "pyscf/pbc/gw"
+    "pyscf/pbc/tdscf"
   ];
 
   meta = {
     description = "Python-based simulations of chemistry framework";
     homepage = "https://github.com/pyscf/pyscf";
+    changelog = "https://github.com/pyscf/pyscf/blob/${finalAttrs.src.rev}/CHANGELOG";
     license = lib.licenses.asl20;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-darwin"
-    ];
     maintainers = [ lib.maintainers.sheepforce ];
   };
 })
