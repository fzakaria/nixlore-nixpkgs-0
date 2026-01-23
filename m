From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] python3Packages.magika: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:54 +0000
Message-ID: <482889.patch.aa6449418aee@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/aa6449418aee3f678a5cdd062c36df0885335b65
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magika/package.nix            |  5 +
 pkgs/by-name/ma/magika/unwrapped.nix          | 91 +++++++++++++++++++
 .../python-modules/magika/default.nix         | 91 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 97 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/ma/magika/package.nix
 create mode 100644 pkgs/by-name/ma/magika/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/magika/default.nix

diff --git a/pkgs/by-name/ma/magika/package.nix b/pkgs/by-name/ma/magika/package.nix
new file mode 100644
index 000000000000..1c93348953f5
--- /dev/null
+++ b/pkgs/by-name/ma/magika/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.magika
diff --git a/pkgs/by-name/ma/magika/unwrapped.nix b/pkgs/by-name/ma/magika/unwrapped.nix
new file mode 100644
index 000000000000..0cf1c3bcc49d
--- /dev/null
+++ b/pkgs/by-name/ma/magika/unwrapped.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  click,
+  numpy,
+  onnxruntime,
+  python-dotenv,
+  tabulate,
+  tqdm,
+
+  # tests
+  pytestCheckHook,
+  dacite,
+  versionCheckHook,
+}:
+
+let
+  isNotAarch64Linux = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+in
+buildPythonPackage (finalAttrs: {
+  pname = "magika";
+  version = "1.0.2";
+  pyproject = true;
+
+  # Use pypi tarball instead of GitHub source
+  # Pypi tarball contains a pure python implementation of magika
+  # while GitHub source requires compiling magika-cli
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-jtkS2PFNBE9D/b0X1r0svdbouCRuib5J9s1UcFNjZnc=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/test_python_magika_client.py \
+      --replace-fail 'python_root_dir / "src" / "magika" / "cli" / "magika_client.py"' \
+        "Path('$out/bin/magika-python-client')"
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    numpy
+    onnxruntime
+    python-dotenv
+    tabulate
+    tqdm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    dacite
+    versionCheckHook
+  ];
+
+  disabledTests = [
+    # These tests require test data which doesn't exist in pypi tarball
+    "test_features_extraction_vs_reference"
+    "test_reference_generation"
+    "test_inference_vs_reference"
+    "test_reference_generation"
+    "test_magika_module_with_one_test_file"
+    "test_magika_module_with_explicit_model_dir"
+    "test_magika_module_with_basic"
+    "test_magika_module_with_all_models"
+    "test_magika_module_with_previously_missdetected_samples"
+  ];
+
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+  #
+  # -> Skip all tests that require importing magika
+  pythonImportsCheck = lib.optionals isNotAarch64Linux [ "magika" ];
+  doCheck = isNotAarch64Linux;
+
+  meta = {
+    description = "Detect file content types with deep learning";
+    homepage = "https://github.com/google/magika";
+    changelog = "https://github.com/google/magika/blob/python-v${finalAttrs.version}/python/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mihaimaruseac ];
+    mainProgram = "magika-python-client";
+  };
+})
diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
deleted file mode 100644
index 0cf1c3bcc49d..000000000000
--- a/pkgs/development/python-modules/magika/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchPypi,
-
-  # build-system
-  hatchling,
-
-  # dependencies
-  click,
-  numpy,
-  onnxruntime,
-  python-dotenv,
-  tabulate,
-  tqdm,
-
-  # tests
-  pytestCheckHook,
-  dacite,
-  versionCheckHook,
-}:
-
-let
-  isNotAarch64Linux = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-in
-buildPythonPackage (finalAttrs: {
-  pname = "magika";
-  version = "1.0.2";
-  pyproject = true;
-
-  # Use pypi tarball instead of GitHub source
-  # Pypi tarball contains a pure python implementation of magika
-  # while GitHub source requires compiling magika-cli
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-jtkS2PFNBE9D/b0X1r0svdbouCRuib5J9s1UcFNjZnc=";
-  };
-
-  postPatch = ''
-    substituteInPlace tests/test_python_magika_client.py \
-      --replace-fail 'python_root_dir / "src" / "magika" / "cli" / "magika_client.py"' \
-        "Path('$out/bin/magika-python-client')"
-  '';
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    click
-    numpy
-    onnxruntime
-    python-dotenv
-    tabulate
-    tqdm
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    dacite
-    versionCheckHook
-  ];
-
-  disabledTests = [
-    # These tests require test data which doesn't exist in pypi tarball
-    "test_features_extraction_vs_reference"
-    "test_reference_generation"
-    "test_inference_vs_reference"
-    "test_reference_generation"
-    "test_magika_module_with_one_test_file"
-    "test_magika_module_with_explicit_model_dir"
-    "test_magika_module_with_basic"
-    "test_magika_module_with_all_models"
-    "test_magika_module_with_previously_missdetected_samples"
-  ];
-
-  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
-  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
-  #
-  # -> Skip all tests that require importing magika
-  pythonImportsCheck = lib.optionals isNotAarch64Linux [ "magika" ];
-  doCheck = isNotAarch64Linux;
-
-  meta = {
-    description = "Detect file content types with deep learning";
-    homepage = "https://github.com/google/magika";
-    changelog = "https://github.com/google/magika/blob/python-v${finalAttrs.version}/python/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mihaimaruseac ];
-    mainProgram = "magika-python-client";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16694e92a099..d13cf1bfe036 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -483,8 +483,6 @@ with pkgs;
 
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
-  magika = with python3Packages; toPythonApplication magika;
-
   mysql-shell = mysql-shell_8;
 
   inherit
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9065a51ef1a..a6bb0268ca66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9403,7 +9403,7 @@ self: super: with self; {
 
   magicgui = callPackage ../development/python-modules/magicgui { };
 
-  magika = callPackage ../development/python-modules/magika { };
+  magika = callPackage ../by-name/ma/magika/unwrapped.nix { };
 
   mahotas = callPackage ../development/python-modules/mahotas { };
 
