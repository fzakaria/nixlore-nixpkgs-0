From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.osrf-pycommon: modernize
Date: Sun, 10 Aug 2025 08:54:06 +0000
Message-ID: <432464.patch.55a5425fc4f9@nixpkgs.nixlore.dev>
In-Reply-To: <432464@nixpkgs.nixlore.dev>
References: <432464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432464/commits/55a5425fc4f9e59a52a852b06561f2823769ff92
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osrf-pycommon/default.nix  | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/osrf-pycommon/default.nix b/pkgs/development/python-modules/osrf-pycommon/default.nix
index 6ee7a3cc50a6..bf40562a528e 100644
--- a/pkgs/development/python-modules/osrf-pycommon/default.nix
+++ b/pkgs/development/python-modules/osrf-pycommon/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "osrf-pycommon";
   version = "2.1.7";
   pyproject = true;
@@ -15,16 +15,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "osrf";
     repo = "osrf_pycommon";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-gKYeCvcJDJkW2OYP7K3eyztuPSkzE8dHoTUh4sKvxcM=";
   };
 
   build-system = [ setuptools ];
 
-  disabledTestPaths = [
-    "tests/test_code_format.py" # flake8 based tests don't work
-  ];
-
   nativeCheckInputs = [
     pytest-cov-stub
     pytestCheckHook
@@ -32,14 +28,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "osrf_pycommon" ];
 
+  disabledTestPaths = [
+    "tests/test_code_format.py" # flake8 based tests don't work
+  ];
+
   meta = {
     description = "Commonly needed Python modules used by Python software developed at OSRF";
     homepage = "http://osrf-pycommon.readthedocs.org/";
-    changelog = "https://github.com/osrf/osrf_pycommon/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/osrf/osrf_pycommon/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     downloadPage = "https://github.com/osrf/osrf_pycommon";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      guelakais
-    ];
+    maintainers = with lib.maintainers; [ guelakais ];
   };
-}
+})
