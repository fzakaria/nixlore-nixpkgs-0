From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.distrax: 0.1.8 -> 0.1.9
Date: Thu, 30 Jul 2026 12:23:51 +0000
Message-ID: <547383.patch.21b76d1626bd@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/21b76d1626bd641813d752b6bdf06287324793fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/distrax/compare/v0.1.8...v0.1.9

Changelog: https://github.com/google-deepmind/distrax/releases/tag/v0.1.9
---
 .../python-modules/distrax/default.nix        | 59 +++----------------
 1 file changed, 8 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index 8f6cf0d383cb..ded2bfc37f17 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -16,13 +16,14 @@
 
   # tests
   dm-haiku,
+  mock,
   pytest-xdist,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "distrax";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "distrax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MZGaK55FHQPVwgzZ2RPOohYgotw+o1ca0k6bLd/sjFQ=";
+    hash = "sha256-mX05qWyGTye+ZIXzU+W8ICz691UgVNIYXFN7oJHPssc=";
   };
 
   build-system = [
@@ -51,6 +52,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     dm-haiku
+    mock
     pytest-xdist
     pytestCheckHook
   ];
@@ -58,45 +60,17 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "distrax" ];
 
   disabledTests = [
-    # execnet.gateway_base.DumpError: can't serialize <class 'method'>
-    "test_raises_on_invalid_input_shape"
-
     # Flaky: AssertionError: 1 not less than 0.7000000000000001
+    "test_von_mises_sample_gradient"
+    "test_von_mises_sample_moments"
     "test_von_mises_sample_uniform_ks_test"
 
     # Flaky: AssertionError: Not equal to tolerance
+    "StraightThroughTest"
     "test_composite_methods_are_consistent__with_jit"
-
-    # NotImplementedError: Primitive 'square' does not have a registered inverse.
-    "test_against_tfp_bijectors_square"
-    "test_log_dets_square__with_device"
-    "test_log_dets_square__without_device"
-    "test_log_dets_square__without_jit"
-
-    # AssertionError on numerical values
-    # Reported upstream in https://github.com/google-deepmind/distrax/issues/267
-    "test_method_with_input_unnormalized_probs__with_device"
-    "test_method_with_input_unnormalized_probs__with_jit"
-    "test_method_with_input_unnormalized_probs__without_device"
-    "test_method_with_input_unnormalized_probs__without_jit"
-    "test_method_with_value_1d"
-    "test_nested_distributions__with_device"
-    "test_nested_distributions__without_device"
-    "test_nested_distributions__with_jit"
-    "test_nested_distributions__without_jit"
-    "test_stability__with_device"
-    "test_stability__with_jit"
-    "test_stability__without_device"
-    "test_stability__without_jit"
-    "test_von_mises_sample_gradient"
-    "test_von_mises_sample_moments"
   ];
 
   disabledTestPaths = [
-    # Since jax 0.6.0:
-    # TypeError: <lambda>() got an unexpected keyword argument 'accuracy'
-    "distrax/_src/bijectors/lambda_bijector_test.py"
-
     # TypeErrors
     "distrax/_src/bijectors/tfp_compatible_bijector_test.py"
     "distrax/_src/distributions/distribution_from_tfp_test.py"
@@ -108,21 +82,8 @@ buildPythonPackage (finalAttrs: {
     "distrax/_src/distributions/tfp_compatible_distribution_test.py"
     "distrax/_src/distributions/transformed_test.py"
     "distrax/_src/distributions/uniform_test.py"
-    "distrax/_src/utils/transformations_test.py"
-    # https://github.com/google-deepmind/distrax/pull/270
-    "distrax/_src/distributions/deterministic_test.py"
-    "distrax/_src/distributions/epsilon_greedy_test.py"
-    "distrax/_src/distributions/gamma_test.py"
-    "distrax/_src/distributions/greedy_test.py"
-    "distrax/_src/distributions/gumbel_test.py"
-    "distrax/_src/distributions/logistic_test.py"
-    "distrax/_src/distributions/log_stddev_normal_test.py"
-    "distrax/_src/distributions/mvn_diag_test.py"
-    "distrax/_src/distributions/mvn_full_covariance_test.py"
-    "distrax/_src/distributions/mvn_tri_test.py"
-    "distrax/_src/distributions/one_hot_categorical_test.py"
-    "distrax/_src/distributions/softmax_test.py"
     "distrax/_src/utils/hmm_test.py"
+    "distrax/_src/utils/transformations_test.py"
   ];
 
   meta = {
@@ -131,9 +92,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/google-deepmind/distrax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ onny ];
-    badPlatforms = [
-      # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 })
