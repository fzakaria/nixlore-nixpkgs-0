From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.spmd-types: init at 0.2.5
Date: Fri, 04 Sep 2026 06:19:17 +0000
Message-ID: <559753.patch.98b14fda0931@nixpkgs.nixlore.dev>
In-Reply-To: <559753@nixpkgs.nixlore.dev>
References: <559753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559753/commits/98b14fda09314c96d3092d68c07d4ca319231db4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spmd-types/default.nix     | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/spmd-types/default.nix

diff --git a/pkgs/development/python-modules/spmd-types/default.nix b/pkgs/development/python-modules/spmd-types/default.nix
new file mode 100644
index 000000000000..03a99d494e15
--- /dev/null
+++ b/pkgs/development/python-modules/spmd-types/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  torch,
+
+  # tests
+  expecttest,
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "spmd-types";
+  version = "0.2.5";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "spmd_types";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5N3EcZu9MsQM9Gzow+zt9GY89zd10Y8mpAgS/agGdpM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "0.2.0"' \
+        'version = "${finalAttrs.version}"'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    # Not listed in dependencies, but required for `spmd_types` at import time
+    # https://github.com/meta-pytorch/spmd_types/blob/v0.2.5/spmd_types/_collectives.py#L13
+    torch
+  ];
+
+  pythonImportsCheck = [ "spmd_types" ];
+
+  nativeCheckInputs = [
+    expecttest
+    numpy
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require internet access
+    "test_github_ci"
+
+    # SpmdTypeError not raised (type checking issues with raw distributed collectives)
+    "test_all_gather_into_tensor_wrong_input_context"
+    "test_factory_raw_collective_raises"
+    "test_raw_all_gather_into_tensor_v_to_i"
+    "test_raw_all_gather_into_tensor_wrong_input_type"
+    "test_raw_all_gather_into_tensor_wrong_output_type"
+    "test_raw_reduce_scatter_tensor_p_to_v"
+    "test_raw_reduce_scatter_tensor_wrong_input_type"
+    "test_strict_unknown_group_input_raises"
+    "test_strict_unknown_group_output_raises"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+
+    # Error message mismatch:
+    #   Expected: "'function' object does not support the context manager protocol"
+    #   Actual: "'function' object does not support the context manager protocol (missed __exit__ method)"
+    "test_context_form_rejects_types"
+  ];
+
+  meta = {
+    description = "Type system for distributed training code, based off of JAX's sharding in types, but adapted for the PyTorch ecosystem";
+    homepage = "https://github.com/meta-pytorch/spmd_types";
+    changelog = "https://github.com/meta-pytorch/spmd_types/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7903bf483d65..8e203f18cb48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19662,6 +19662,8 @@ self: super: with self; {
 
   splunk-sdk = callPackage ../development/python-modules/splunk-sdk { };
 
+  spmd-types = callPackage ../development/python-modules/spmd-types { };
+
   spotapi = callPackage ../development/python-modules/spotapi { };
 
   spotifyaio = callPackage ../development/python-modules/spotifyaio { };
