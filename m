From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.onnx-graphsurgeon: init at 0.6.2
Date: Thu, 22 Oct 2026 06:14:24 +0000
Message-ID: <577198.patch.b39bcaeabf04@nixpkgs.nixlore.dev>
In-Reply-To: <577198@nixpkgs.nixlore.dev>
References: <577198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577198/commits/b39bcaeabf046d2d95348fb6b7da8cf6f5317d08
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../onnx-graphsurgeon/default.nix             | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnx-graphsurgeon/default.nix

diff --git a/pkgs/development/python-modules/onnx-graphsurgeon/default.nix b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
new file mode 100644
index 000000000000..2c39681eae21
--- /dev/null
+++ b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  cudaPackages,
+  writeShellApplication,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  ml-dtypes,
+  numpy,
+  onnx,
+
+  # tests
+  onnxruntime,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "onnx-graphsurgeon";
+  # `__version__` of onnx_graphsurgeon, which is versioned independently of TensorRT. A cudaPackages.tensorrt update that
+  # changes `__version__` breaks this package (pythonMetadataCheckHook) until passthru.updateScript is run, so run it in
+  # the same change. It also fails where cudaPackages uses an older TensorRT, such as with Jetson capabilities.
+  # 0.6.2 is only on GitHub; PyPI's latest is 0.6.1 (https://github.com/NVIDIA/TensorRT/issues/4895).
+  version = "0.6.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # cudaPackages.tensorrt-samples's source, the TensorRT OSS release of cudaPackages.tensorrt, so that Nixpkgs has one
+  # TensorRT OSS tree
+  inherit (cudaPackages.tensorrt-samples) src;
+
+  sourceRoot = "${finalAttrs.src.name}/tools/onnx-graphsurgeon";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ml-dtypes
+    numpy
+    onnx
+  ];
+
+  pythonImportsCheck = [ "onnx_graphsurgeon" ];
+
+  nativeCheckInputs = [
+    onnxruntime
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Runs the example scripts, some of which download models
+    "tests/test_examples.py"
+  ];
+
+  # Sets `version` to the `__version__` of onnx_graphsurgeon in the source, which cudaPackages.tensorrt updates move. (The
+  # default, nix-update, would set `version` to the TensorRT release.) The file is an argument so that
+  # maintainers/scripts/update.py can redirect it to its worktree.
+  passthru.updateScript = [
+    (lib.getExe (writeShellApplication {
+      name = "onnx-graphsurgeon-updater";
+      text = ''
+        init=${finalAttrs.src}/tools/onnx-graphsurgeon/onnx_graphsurgeon/__init__.py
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
+    description = "Generate, modify and transform ONNX graphs";
+    homepage = "https://github.com/NVIDIA/TensorRT/tree/main/tools/onnx-graphsurgeon";
+    changelog = "https://github.com/NVIDIA/TensorRT/blob/${finalAttrs.src.tag}/tools/onnx-graphsurgeon/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ connorbaker ];
+    teams = [ lib.teams.cuda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b61b2e1b9a62..b6ba42d8854f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12633,6 +12633,8 @@ self: super: with self; {
 
   onnx-asr = callPackage ../development/python-modules/onnx-asr { };
 
+  onnx-graphsurgeon = callPackage ../development/python-modules/onnx-graphsurgeon { };
+
   onnx-ir = callPackage ../development/python-modules/onnx-ir { };
 
   onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common { };
