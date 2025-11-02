From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.torch-audiomentations: cleanup, skip failing tests
Date: Sun, 02 Nov 2025 15:28:49 +0000
Message-ID: <457825.patch.ee449a8453b8@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/ee449a8453b82d0c480706744e0cd917f235e797
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/iver56/torch-audiomentations/issues/184
---
 .../torch-audiomentations/default.nix         | 39 +++++++++++++------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/torch-audiomentations/default.nix b/pkgs/development/python-modules/torch-audiomentations/default.nix
index cee42c5024a6..280b632821fc 100644
--- a/pkgs/development/python-modules/torch-audiomentations/default.nix
+++ b/pkgs/development/python-modules/torch-audiomentations/default.nix
@@ -2,15 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   julius,
   librosa,
-  pytest-cov-stub,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  torch-pitch-shift,
   torch,
+  torch-pitch-shift,
   torchaudio,
+
+  # tests
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -18,8 +23,6 @@ buildPythonPackage rec {
   version = "0.12.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "asteroid-team";
     repo = "torch-audiomentations";
@@ -35,8 +38,8 @@ buildPythonPackage rec {
     julius
     librosa
     torch
-    torchaudio
     torch-pitch-shift
+    torchaudio
   ];
 
   nativeCheckInputs = [
@@ -54,13 +57,25 @@ buildPythonPackage rec {
     "tests/test_background_noise.py"
   ];
 
-  disabledTests = [ "test_transform_is_differentiable" ];
+  disabledTests = [
+    # AttributeError: module 'torchaudio' has no attribute 'info'
+    # Removed in torchaudio v2.9.0
+    # See https://github.com/pytorch/audio/issues/3902 for context
+    # Reported to torch-audiomentations: https://github.com/iver56/torch-audiomentations/issues/184
+    "test_background_noise_no_guarantee_with_empty_tensor"
+    "test_colored_noise_guaranteed_with_batched_tensor"
+    "test_colored_noise_guaranteed_with_single_tensor"
+    "test_colored_noise_guaranteed_with_zero_length_samples"
+    "test_colored_noise_no_guarantee_with_single_tensor"
+    "test_same_min_max_f_decay"
+    "test_transform_is_differentiable"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Fast audio data augmentation in PyTorch";
     homepage = "https://github.com/asteroid-team/torch-audiomentations";
     changelog = "https://github.com/asteroid-team/torch-audiomentations/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthewcroughan ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
   };
 }
