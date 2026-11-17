From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grain: init at 0.2.19
Date: Tue, 17 Nov 2026 12:55:09 +0000
Message-ID: <589503.patch.a6def6632df4@nixpkgs.nixlore.dev>
In-Reply-To: <589503@nixpkgs.nixlore.dev>
References: <589503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589503/commits/a6def6632df42338e2e13df1400e85a2a5e01079
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/grain/default.nix          | 124 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 126 insertions(+)
 create mode 100644 pkgs/development/python-modules/grain/default.nix

diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
new file mode 100644
index 000000000000..bdf1cb7acbae
--- /dev/null
+++ b/pkgs/development/python-modules/grain/default.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  grpcio-tools,
+  pybind11,
+  setuptools,
+
+  # dependencies
+  absl-py,
+  array-record,
+  cloudpickle,
+  etils,
+  numpy,
+  portpicker,
+  protobuf,
+
+  # optional-dependencies
+  pyarrow,
+
+  # tests
+  attrs,
+  jax,
+  parameterized,
+  prometheus-client,
+  pytest-xdist,
+  pytestCheckHook,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "grain";
+  version = "0.2.19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "grain";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZP08rQM9zUvShb2Gvz3V/lcOj2Yi3qx/JRYXF7Tvt8U=";
+  };
+
+  build-system = [
+    grpcio-tools
+    pybind11
+    setuptools
+  ];
+
+  dependencies = [
+    absl-py
+    array-record
+    cloudpickle
+    etils
+    numpy
+    portpicker
+    protobuf
+  ]
+  ++ etils.optional-dependencies.epath
+  ++ etils.optional-dependencies.epy;
+
+  optional-dependencies = {
+    parquet = [ pyarrow ];
+  };
+
+  pythonImportsCheck = [
+    "grain"
+    "grain.experimental"
+    "grain.python"
+  ];
+
+  nativeCheckInputs = [
+    attrs
+    jax
+    parameterized
+    prometheus-client
+    pytest-xdist
+    pytestCheckHook
+    typing-extensions
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  # Tests live inside the package: run them against the installed copy, which has the
+  # compiled extension.
+  preCheck = ''
+    rm -rf grain
+  '';
+  enabledTestPaths = [
+    "${placeholder "out"}/${python.sitePackages}/grain"
+  ];
+  disabledTestPaths = [
+    # Requires tensorflow
+    "${placeholder "out"}/${python.sitePackages}/grain/_src/core/tf_import_smoke_test.py"
+  ];
+  disabledTests = [
+    # AssertionError: no logs of level INFO or higher triggered on root
+    "test_execution_summary_with_no_logging"
+  ];
+
+  # Upstream sets these per bazel test target
+  env = {
+    EXPECTED_FRAMEWORK = "jax";
+    PYTHON_VERSION = python.pythonVersion;
+  };
+
+  pytestFlags = [
+    "-pno:cacheprovider"
+    "-opython_files=*_test.py"
+    # Prevent test dirs from being prepended to sys.path: grain/_src/python/ipc/queue.py would
+    # shadow the stdlib `queue` module in multiprocessing workers.
+    "--import-mode=importlib"
+    "-oconsider_namespace_packages=true"
+  ];
+
+  meta = {
+    description = "Library for reading and processing ML training data";
+    homepage = "https://github.com/google/grain";
+    changelog = "https://github.com/google/grain/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b547a49a506..6e9c78145011 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7364,6 +7364,8 @@ self: super: with self; {
 
   grafanalib = callPackage ../development/python-modules/grafanalib/default.nix { };
 
+  grain = callPackage ../development/python-modules/grain { };
+
   grammalecte = callPackage ../development/python-modules/grammalecte { };
 
   grandalf = callPackage ../development/python-modules/grandalf { };
