From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: 0-unstable-2026-08-14 -> 0.1.3
Date: Sat, 12 Sep 2026 07:35:03 +0000
Message-ID: <562507.patch.bb6a3cde9be9@nixpkgs.nixlore.dev>
In-Reply-To: <562507@nixpkgs.nixlore.dev>
References: <562507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562507/commits/bb6a3cde9be9c6c5470092fc0b2c046940b6f822
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elder-plinius/OBLITERATUS/releases/tag/v0.1.3
---
 pkgs/by-name/ob/obliteratus/package.nix | 28 +++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
index 1f0e9e073108..c6cc92db8c71 100644
--- a/pkgs/by-name/ob/obliteratus/package.nix
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -1,24 +1,31 @@
 {
   lib,
   stdenv,
-  python3Packages,
   fetchFromGitHub,
   nix-update-script,
+  python3Packages,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "obliteratus";
-  version = "0-unstable-2026-08-14";
+  version = "0.1.3";
   pyproject = true;
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "elder-plinius";
     repo = "OBLITERATUS";
-    rev = "2295ef3571f64dec95e3fb3e42036b35d2efa43d";
-    hash = "sha256-LgtJQrIrOvWyxZ0vtPwQfzA4GRPJDjcO+gTwFAUKBgo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+HjRn5DvTrG1eBv3oDP8KTwFIbAqnXhBp6tzH4qyWng=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==80.9.0" "setuptools" \
+      --replace-fail "wheel==0.45.1" "wheel"
+  '';
+
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
@@ -45,6 +52,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "obliteratus" ];
 
   nativeCheckInputs = with python3Packages; [
+    gradio
+    hypothesis
     pytest-cov-stub
     pytestCheckHook
   ];
@@ -66,6 +75,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_linear_cone_fewer_directions"
     "test_methods_exist"
     "test_prompt_count_512"
+    # Calls CLI
+    "test_installed_package_cli_executes_offline_checkpoint_to_report_slice"
+    "test_installed_wheel_cli_loads_local_model_without_repository_imports"
+    # Tests require network access
+    "test_pinned_mistral4_config_resolves_composite_contract_without_remote_code"
+    "test_pinned_tiny_model_download_inference_and_offline_cache"
+    "test_pinned_tiny_model_evaluator_produces_finite_perplexity"
+    # Tests are hardware-dependent
+    "test_jetson_cuda_runtime_contract"
+    "test_jetson_cuda_offloaded_surgery_contract"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
@@ -80,6 +99,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Ablation Suite for HuggingFace transformers";
     homepage = "https://github.com/elder-plinius/OBLITERATUS";
+    changelog = "https://github.com/elder-plinius/OBLITERATUS/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "obliteratus";
