From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.polygraphy: init at 0.53.6
Date: Thu, 22 Oct 2026 06:14:25 +0000
Message-ID: <577198.patch.c2ea9437d854@nixpkgs.nixlore.dev>
In-Reply-To: <577198@nixpkgs.nixlore.dev>
References: <577198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577198/commits/c2ea9437d854122fe7665d8dfa9c6abea86051e9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../add-missing-pyproject-toml.patch          |  64 ++++++++
 .../python-modules/polygraphy/default.nix     | 139 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 205 insertions(+)
 create mode 100644 pkgs/development/python-modules/polygraphy/add-missing-pyproject-toml.patch
 create mode 100644 pkgs/development/python-modules/polygraphy/default.nix

diff --git a/pkgs/development/python-modules/polygraphy/add-missing-pyproject-toml.patch b/pkgs/development/python-modules/polygraphy/add-missing-pyproject-toml.patch
new file mode 100644
index 000000000000..eff8e6267bda
--- /dev/null
+++ b/pkgs/development/python-modules/polygraphy/add-missing-pyproject-toml.patch
@@ -0,0 +1,64 @@
+From 08081862400247ed78c45b9ca901f1a57f1be309 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sun, 25 Oct 2026 17:59:00 -0700
+Subject: [PATCH] #4894 - Polygraphy: add the missing pyproject.toml
+
+The TensorRT 11.3 OSS release removed setup.py and setup.cfg from
+tools/Polygraphy and switched the Makefile and install.ps1 to
+`python -m build --wheel`, following the build system's migration to
+pyproject.toml (CHANGELOG, v0.49.34). The pyproject.toml itself was not
+included, so `make install`, install.ps1 and the README's "Building From
+Source" steps fail: with neither file, the directory isn't a Python
+project.
+
+Add a pyproject.toml that reproduces the metadata of the published
+polygraphy 0.53.6 wheel: the version from polygraphy.__version__, the
+description, README.md as the long description, the license, author,
+classifiers and homepage, `Requires-Python: >=3.8`, and the `polygraphy`
+console script. Only the polygraphy package is included, as
+tests/test_packaging.py expects.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
+---
+ pyproject.toml | 28 ++++++++++++++++++++++++++++
+ 1 file changed, 28 insertions(+)
+ create mode 100644 tools/Polygraphy/pyproject.toml
+
+diff --git a/pyproject.toml b/pyproject.toml
+new file mode 100644
+index 0000000..4ea5f0b
+--- /dev/null
++++ b/pyproject.toml
+@@ -0,0 +1,28 @@
++[build-system]
++requires = ["setuptools>=61"]
++build-backend = "setuptools.build_meta"
++
++[project]
++name = "polygraphy"
++dynamic = ["version"]
++description = "Polygraphy: A Deep Learning Inference Prototyping and Debugging Toolkit"
++readme = "README.md"
++license = { text = "Apache 2.0" }
++authors = [{ name = "NVIDIA", email = "svc_tensorrt@nvidia.com" }]
++requires-python = ">=3.8"
++classifiers = [
++    "Intended Audience :: Developers",
++    "Programming Language :: Python :: 3",
++]
++
++[project.urls]
++Homepage = "https://github.com/NVIDIA/TensorRT/tree/main/tools/Polygraphy"
++
++[project.scripts]
++polygraphy = "polygraphy.tools:main"
++
++[tool.setuptools.dynamic]
++version = { attr = "polygraphy.__version__" }
++
++[tool.setuptools.packages.find]
++include = ["polygraphy", "polygraphy.*"]
+-- 
+2.43.0
+
diff --git a/pkgs/development/python-modules/polygraphy/default.nix b/pkgs/development/python-modules/polygraphy/default.nix
new file mode 100644
index 000000000000..f2105c779629
--- /dev/null
+++ b/pkgs/development/python-modules/polygraphy/default.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  cudaPackages,
+  writeShellApplication,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  numpy,
+
+  # optional-dependencies
+  onnx,
+  onnx-graphsurgeon,
+  onnxruntime,
+  tensorrt,
+
+  # tests
+  pytestCheckHook,
+  torch,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "polygraphy";
+  # `__version__` of polygraphy, which is versioned independently of TensorRT. A cudaPackages.tensorrt update that changes
+  # `__version__` breaks this package (pythonMetadataCheckHook) until passthru.updateScript is run, so run it in the same
+  # change. It also fails where cudaPackages uses an older TensorRT, such as with Jetson capabilities.
+  version = "0.53.6";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # cudaPackages.tensorrt-samples's source, the TensorRT OSS release of cudaPackages.tensorrt, so that Nixpkgs has one
+  # TensorRT OSS tree
+  inherit (cudaPackages.tensorrt-samples) src;
+
+  sourceRoot = "${finalAttrs.src.name}/tools/Polygraphy";
+
+  patches = [
+    # The TensorRT 11.3 OSS release removed setup.py but left out the pyproject.toml that replaced it
+    # (https://github.com/NVIDIA/TensorRT/issues/4894). This adds one that reproduces the metadata of the polygraphy
+    # wheel on PyPI, from https://github.com/NVIDIA/TensorRT/pull/4896 (open, a draft), so it is vendored: the output of
+    # `git format-patch --relative=tools/Polygraphy` for that PR's commit 08081862400247ed78c45b9ca901f1a57f1be309,
+    # whose parent is the v11.4 tag. Once the PR merges, fetch its merge commit with fetchpatch2
+    # (`relative = "tools/Polygraphy"`) instead; drop the patch once a TensorRT release includes the file.
+    ./add-missing-pyproject-toml.patch
+  ];
+
+  build-system = [ setuptools ];
+
+  # Upstream declares no dependencies: every module is imported lazily, when a backend needs it. NumPy is needed by all
+  # of the backends and comparators.
+  dependencies = [ numpy ];
+
+  # Upstream declares no extras; these group the lazily-imported dependencies of the backends.
+  optional-dependencies = {
+    onnx = [
+      onnx
+      onnx-graphsurgeon
+    ];
+    onnxruntime = [ onnxruntime ];
+    tensorrt = [ tensorrt ];
+  };
+
+  pythonImportsCheck = [
+    "polygraphy"
+    "polygraphy.tools"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    torch # the comparator tests also run on torch tensors
+    writableTmpDirAsHomeHook
+  ];
+
+  # Enables the checks of internal invariants that some tests exercise, as upstream's Makefile does.
+  env.POLYGRAPHY_INTERNAL_CORRECTNESS_CHECKS = "1";
+
+  # Most of the test modules (and tests/tools/conftest.py) import tensorrt, which is unfree and needs a GPU for most
+  # tests; these modules don't.
+  enabledTestPaths = [
+    "tests/backend/base/test_loader.py"
+    "tests/common/test_interface.py"
+    "tests/common/test_struct.py"
+    "tests/comparator/test_compare.py"
+    "tests/comparator/test_postprocess.py"
+    "tests/func/test_func.py"
+    "tests/logger/test_logger.py"
+    "tests/mod/test_exporter.py"
+    "tests/mod/test_util.py"
+    "tests/test_deprecated_aliases.py"
+  ];
+
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "comparator/test_compare.py::TestSimpleCompareFunc::test_comparison[values07-values17-dtype7-5-expected_max_reldiff7-torch]"
+    "comparator/test_compare.py::TestSimpleCompareFunc::test_comparison[values08-values18-dtype8-1-4503599627370496.0-torch]"
+    "comparator/test_compare.py::TestSimpleCompareFunc::test_quantile[values00-values10-dtype0-0.5-1.5-0.75-torch]"
+    "comparator/test_compare.py::TestSimpleCompareFunc::test_quantile[values01-values11-dtype1-0.75-1.9-0.95-torch]"
+    "comparator/test_compare.py::TestSimpleCompareFunc::test_quantile[values02-values12-dtype2-0.5-0.0625-0.625-torch]"
+    "comparator/test_postprocess.py::TestTopK::test_top_k_half[<lambda>]"
+  ];
+
+  # Sets `version` to the `__version__` of polygraphy in the source, which cudaPackages.tensorrt updates move. (The default,
+  # nix-update, would set `version` to the TensorRT release.) The file is an argument so that
+  # maintainers/scripts/update.py can redirect it to its worktree.
+  passthru.updateScript = [
+    (lib.getExe (writeShellApplication {
+      name = "polygraphy-updater";
+      text = ''
+        init=${finalAttrs.src}/tools/Polygraphy/polygraphy/__init__.py
+        version="$(sed -nE 's/^__version__ = "(.+)"$/\1/p' "$init")"
+        if [[ -z $version ]]; then
+          echo "error: no __version__ in $init" >&2
+          exit 1
+        fi
+        sed -i "s|^  version = \"${finalAttrs.version}\";$|  version = \"$version\";|" "$1"
+        if ! grep -q "^  version = \"$version\";$" "$1"; then
+          echo "error: could not set version = \"$version\" in $1" >&2
+          exit 1
+        fi
+      '';
+    }))
+    (toString ./default.nix)
+  ];
+
+  meta = {
+    description = "Deep learning inference prototyping and debugging toolkit";
+    homepage = "https://github.com/NVIDIA/TensorRT/tree/main/tools/Polygraphy";
+    changelog = "https://github.com/NVIDIA/TensorRT/blob/${finalAttrs.src.tag}/tools/Polygraphy/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ connorbaker ];
+    teams = [ lib.teams.cuda ];
+    mainProgram = "polygraphy";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6ba42d8854f..357336fe9d0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13991,6 +13991,8 @@ self: super: with self; {
 
   polygon3 = callPackage ../development/python-modules/polygon3 { };
 
+  polygraphy = callPackage ../development/python-modules/polygraphy { };
+
   polyline = callPackage ../development/python-modules/polyline { };
 
   polyswarm-api = callPackage ../development/python-modules/polyswarm-api { };
