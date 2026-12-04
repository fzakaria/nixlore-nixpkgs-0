From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keras: 3.15.1 -> 3.16.0
Date: Fri, 04 Dec 2026 08:23:10 +0000
Message-ID: <597409.patch.4b90baa8bf17@nixpkgs.nixlore.dev>
In-Reply-To: <597409@nixpkgs.nixlore.dev>
References: <597409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597409/commits/4b90baa8bf1758640cc08889723cbb8ae7f08e77
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keras-team/keras/compare/v3.15.1...v3.16.0

Changelog: https://github.com/keras-team/keras/releases/tag/v3.16.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/keras/default.nix          | 49 +++----------------
 1 file changed, 6 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index b01f20d6f0eb..5e420fd7e7bd 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -26,10 +26,12 @@
 
   # tests
   dm-tree,
+  grain,
   jax,
   pandas,
   pydot,
   pytestCheckHook,
+  tensorboardx,
   tf-keras,
   torch,
   writableTmpDirAsHomeHook,
@@ -37,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "keras";
-  version = "3.15.1";
+  version = "3.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q4hs2pejoDambRp+HBqceO10XAqs+CTGO23QC1+kPBA=";
+    hash = "sha256-63coSP3vDiqqhKabsgpA1BkiyApVulqUuouRwkRj0ew=";
   };
 
   build-system = [
@@ -75,48 +77,18 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     dm-tree
+    grain
     jax
     pandas
     pydot
     pytestCheckHook
+    tensorboardx
     tf-keras
     torch
     writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
-    # Require unpackaged `grain`
-    "test_basics_grain"
-    "test_fit_with_data_adapter_grain_dataloader"
-    "test_fit_with_data_adapter_grain_dataset"
-    "test_fit_with_data_adapter_grain_dataset_with_len"
-    "test_image_dataset_from_directory_binary_grain"
-    "test_image_dataset_from_directory_color_modes_grain"
-    "test_image_dataset_from_directory_crop_to_aspect_ratio_grain"
-    "test_image_dataset_from_directory_follow_links_grain"
-    "test_image_dataset_from_directory_manual_labels_grain"
-    "test_image_dataset_from_directory_multiclass_grain"
-    "test_image_dataset_from_directory_no_labels_grain"
-    "test_image_dataset_from_directory_not_batched_grain"
-    "test_image_dataset_from_directory_pad_to_aspect_ratio_grain"
-    "test_image_dataset_from_directory_shuffle_grain"
-    "test_image_dataset_from_directory_validation_split_grain"
-    "test_no_targets_grain"
-    "test_not_batched_grain"
-    "test_sample_count_grain"
-    "test_sampling_rate_grain"
-    "test_sequence_stride_grain"
-    "test_shuffle_grain"
-    "test_start_and_end_index_grain"
-    "test_text_dataset_from_directory_binary_grain"
-    "test_text_dataset_from_directory_follow_links_grain"
-    "test_text_dataset_from_directory_manual_labels_grain"
-    "test_text_dataset_from_directory_multiclass_grain"
-    "test_text_dataset_from_directory_not_batched_grain"
-    "test_text_dataset_from_directory_standalone_grain"
-    "test_text_dataset_from_directory_validation_split_grain"
-    "test_timeseries_regression_grain"
-
     # Tries to install the package in the sandbox
     "test_keras_imports"
 
@@ -144,15 +116,6 @@ buildPythonPackage (finalAttrs: {
     # ValueError: Both input arrays must be (arrays of) 3-dimensional vectors, but they are 3 and 2 dimensional instead
     "keras/src/ops/numpy_test.py::NumpyTwoInputOpsCorrectnessTest::test_cross"
 
-    # Require unpackaged `grain`
-    "keras/src/layers/preprocessing/data_layer_test.py"
-    "keras/src/layers/preprocessing/discretization_test.py"
-    "keras/src/layers/preprocessing/image_preprocessing/resizing_test.py"
-    "keras/src/layers/preprocessing/rescaling_test.py"
-    "keras/src/layers/preprocessing/string_lookup_test.py"
-    "keras/src/layers/preprocessing/text_vectorization_test.py"
-    "keras/src/trainers/data_adapters/grain_dataset_adapter_test.py"
-
     # These tests succeed when run individually, but crash within the full test suite:
     # ImportError: /nix/store/4bw0x7j3wfbh6i8x3plmzknrdwdzwfla-abseil-cpp-20240722.1/lib/libabsl_cord_internal.so.2407.0.0:
     # undefined symbol: _ZN4absl12lts_2024072216strings_internal13StringifySink6AppendESt17basic_string_viewIcSt11char_traitsIcEE
