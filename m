From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] python3Packages.kernels: 0.16.1 -> 0.17.2
Date: Thu, 01 Oct 2026 08:54:45 +0000
Message-ID: <568954.patch.2086f0a0504c@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/2086f0a0504cd1a1606ddcf77b25953de7155c1f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/kernels/compare/v0.16.1...v0.17.2

Changelog: https://github.com/huggingface/kernels/releases/tag/v0.17.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/kernels/default.nix        | 123 ++++++++++++++++--
 1 file changed, 113 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index 2305e094719b..4c43deaf8157 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -2,46 +2,149 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  rustPlatform,
+
+  # dependencies
   huggingface-hub,
-  kernels-data,
-  setuptools,
+  packaging,
+  pyyaml,
   sigstore,
   tomlkit,
+
+  # tests
+  apache-tvm-ffi,
+  mktestdocs,
+  pytest-benchmark,
+  pytestCheckHook,
+  torch,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "kernels";
-  version = "0.16.1";
+  version = "0.17.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "kernels";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mrPGykU07PwelebEitr0HDZemZ8WzBhMflBBirQnzAQ=";
+    hash = "sha256-tFWUlPbk+UCJSX/FmIsqLdCP3q/WofItwPs0q7KdJbM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/kernels";
+  cargoRoot = "..";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      cargoRoot
+      ;
+    hash = "sha256-TqMyo4/QRioIDwfHhS+r5SnjIOV2rKu2yL7YDgK4BUY=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+  env = {
+    CARGO_TARGET_DIR = "./target";
+  };
 
-  build-system = [ setuptools ];
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
 
   dependencies = [
     huggingface-hub
-    kernels-data
+    packaging
+    pyyaml
     sigstore
     tomlkit
   ];
 
-  # Tests require pervasive internet access
-  doCheck = false;
-
   pythonImportsCheck = [ "kernels" ];
 
+  nativeCheckInputs = [
+    apache-tvm-ffi
+    mktestdocs
+    pytest-benchmark
+    pytestCheckHook
+    torch
+    writableTmpDirAsHomeHook
+  ];
+
+  # test_cli_cache calls the `kernels` executable
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  disabledTestPaths = [
+    # Require internet access
+    "tests/test_basic.py::test_version"
+    "tests/test_tvm_ffi.py"
+    "tests/test_verify.py"
+  ];
+
+  disabledTests = [
+    # AssertionError: Torch not compiled with CUDA enabled
+    "test_missing_kernel_build_falls_back"
+
+    # Require internet access
+    "test_a_downloaded_revision_resolves_offline"
+    "test_a_downloaded_version_resolves_offline"
+    "test_a_version_needs_no_ref_resolution"
+    "test_deprecated_func_repository"
+    "test_deprecated_local_kernel_func"
+    "test_deps_validated_before_download"
+    "test_download_all_hash_validation"
+    "test_func_locked"
+    "test_get_kernel_registers_loaded_kernel"
+    "test_get_loaded_kernels_returns_copy"
+    "test_get_local_kernel_registers_with_null_repo_info"
+    "test_get_variants"
+    "test_hub_cache_resolver_resolves_cached_kernel"
+    "test_hub_cache_resolver_revision_passthrough"
+    "test_hub_resolver_blocks_untrusted_org"
+    "test_hub_resolver_no_matching_variant"
+    "test_hub_resolver_resolves_remote_kernel"
+    "test_hub_resolver_resolves_revision_to_commit"
+    "test_hub_resolver_revision_passthrough"
+    "test_illegal_dep"
+    "test_info_hub"
+    "test_install_kernel_offline_avoids_network"
+    "test_install_kernel_offline_with_revision"
+    "test_install_kernel_offline_with_version"
+    "test_install_kernel_plus_import_does_not_set_repo_info"
+    "test_install_kernel_skips_validation_by_default"
+    "test_layer_locked"
+    "test_layer_repository_trust_remote_code_allowlist_blocks_unlisted"
+    "test_layer_versions"
+    "test_local_kernel_validates_deps"
+    "test_local_layer_repo"
+    "test_local_overrides"
+    "test_locked_hub_cache_resolver_requires_lock"
+    "test_locked_hub_cache_resolver_resolves_locked_kernel"
+    "test_locked_hub_resolver_requires_lock"
+    "test_locked_hub_resolver_resolves_locked_revision"
+    "test_repeated_get_kernel_is_cached"
+    "test_relu_metal"
+    "test_resolution_records_the_ref"
+    "test_trust_remote_code_allowlist_allows_untrusted"
+    "test_trust_remote_code_allowlist_blocks_unlisted"
+    "test_trust_remote_code_allows_trusted_org"
+    "test_trust_remote_code_blocks_untrusted_org"
+    "test_trust_remote_code_flag_allows_untrusted"
+    "test_version_outdated_warning"
+  ];
+
   meta = {
     description = "Load compute kernels from the Huggingface Hub";
     homepage = "https://github.com/huggingface/kernels";
     changelog = "https://github.com/huggingface/kernels/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
+    mainProgram = "kernels";
     maintainers = with lib.maintainers; [ osbm ];
   };
 })
