From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.magika: run tests
Date: Sun, 07 Dec 2025 03:03:06 +0000
Message-ID: <468596.patch.7303fc6ced8b@nixpkgs.nixlore.dev>
In-Reply-To: <468596@nixpkgs.nixlore.dev>
References: <468596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468596/commits/7303fc6ced8b52926f8b4895f9707a26b4730d89
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/magika/default.nix         | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index aab40bbe1b87..504063f6e12c 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -9,6 +9,8 @@
   python-dotenv,
   tabulate,
   tqdm,
+  pytestCheckHook,
+  dacite,
   versionCheckHook,
 }:
 
@@ -17,11 +19,20 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
+  # Use pypi tarball instead of GitHub source
+  # Pypi tarball contains a pure python implementation of magika
+  # while GitHub source requires compiling magika-cli
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-MT+Mv83Jp+VcJChicyMKJzK4mCXlipPeK1dlMTk7g5g=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_python_magika_client.py \
+      --replace-fail 'python_root_dir / "src" / "magika" / "cli" / "magika_client.py"' \
+        "Path('$out/bin/magika-python-client')"
+  '';
+
   build-system = [ hatchling ];
 
   dependencies = [
@@ -34,9 +45,24 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytestCheckHook
+    dacite
     versionCheckHook
   ];
 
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
   pythonImportsCheck = [ "magika" ];
 
   meta = {
