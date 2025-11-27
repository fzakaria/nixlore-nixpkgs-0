From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clu: init at 0.0.12
Date: Thu, 27 Nov 2025 21:22:06 +0000
Message-ID: <465743.patch.cb002546c540@nixpkgs.nixlore.dev>
In-Reply-To: <465743@nixpkgs.nixlore.dev>
References: <465743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465743/commits/cb002546c540d1e4c8ef304c5ef023b89b4caa64
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clu/default.nix            | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/clu/default.nix

diff --git a/pkgs/development/python-modules/clu/default.nix b/pkgs/development/python-modules/clu/default.nix
new file mode 100644
index 000000000000..383565e6ea80
--- /dev/null
+++ b/pkgs/development/python-modules/clu/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  absl-py,
+  etils,
+  flax,
+  jax,
+  jaxlib,
+  ml-collections,
+  numpy,
+  packaging,
+  typing-extensions,
+  wrapt,
+
+  # tests
+  keras,
+  pytestCheckHook,
+  tensorflow,
+  tensorflow-datasets,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "clu";
+  version = "0.0.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "CommonLoopUtils";
+    tag = "v${version}";
+    hash = "sha256-ntqRz3fCXMf0EDQsddT68Mdi105ECBVQpVsStzk2kvQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    absl-py
+    etils
+    flax
+    jax
+    jaxlib
+    ml-collections
+    numpy
+    packaging
+    typing-extensions
+    wrapt
+  ]
+  ++ etils.optional-dependencies.epath;
+
+  pythonImportsCheck = [ "clu" ];
+
+  nativeCheckInputs = [
+    keras
+    pytestCheckHook
+    tensorflow
+    tensorflow-datasets
+    torch
+  ];
+
+  disabledTests = [
+    # AssertionError: [Chex] Assertion assert_trees_all_close failed
+    "test_collection_mixed_async"
+  ];
+
+  meta = {
+    description = "Common training loops in JAX";
+    homepage = "https://github.com/google/CommonLoopUtils";
+    changelog = "https://github.com/google/CommonLoopUtils/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ef277c2d54d..ba2fe90abbf5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2792,6 +2792,8 @@ self: super: with self; {
 
   cltk = callPackage ../development/python-modules/cltk { };
 
+  clu = callPackage ../development/python-modules/clu { };
+
   clustershell = callPackage ../development/python-modules/clustershell { };
 
   clx-sdk-xms = callPackage ../development/python-modules/clx-sdk-xms { };
