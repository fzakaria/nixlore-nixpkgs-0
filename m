From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pmdarima: 2.0.4 -> 2.1.1
Date: Mon, 24 Nov 2025 05:03:34 +0000
Message-ID: <464466.patch.d54b9fa3cd92@nixpkgs.nixlore.dev>
In-Reply-To: <464466@nixpkgs.nixlore.dev>
References: <464466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464466/commits/d54b9fa3cd9217e4b8a404583a80af65395c253b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alkaline-ml/pmdarima/compare/v2.0.4...v2.1.1

Changelog: https://github.com/alkaline-ml/pmdarima/releases/tag/v2.1.0
           https://github.com/alkaline-ml/pmdarima/releases/tag/v2.1.1
---
 .../python-modules/pmdarima/default.nix       | 32 ++++++++-----------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
index 5a98e4569a32..cadd521996d7 100644
--- a/pkgs/development/python-modules/pmdarima/default.nix
+++ b/pkgs/development/python-modules/pmdarima/default.nix
@@ -5,51 +5,45 @@
   cython,
   joblib,
   matplotlib,
+  meson-python,
   numpy,
   pandas,
   scikit-learn,
   scipy,
   statsmodels,
   urllib3,
-  pythonOlder,
   python,
-  pytest7CheckHook,
-  setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pmdarima";
-  version = "2.0.4";
+  version = "2.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "alkaline-ml";
     repo = "pmdarima";
     tag = "v${version}";
-    hash = "sha256-LHwPgQRB/vP3hBM8nqafoCrN3ZSRIMWLzqTqDOETOEc=";
+    hash = "sha256-NSBmii+2AQidZo8sPARxtLELk5Ec6cHaZddswifFqwQ=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "numpy==" "numpy>=" \
-      --replace-fail "scipy==" "scipy>=" \
-      --replace-fail "statsmodels==" "statsmodels>="
+    patchShebangs build_tools/get_tag.py
   '';
 
   env = {
     GITHUB_REF = "refs/tags/v${version}";
   };
 
-  preBuild = ''
-    python build_tools/get_tag.py
-  '';
-
-  nativeBuildInputs = [ cython ];
-
   build-system = [
-    setuptools
+    cython
+    meson-python
+  ];
+
+  pythonRemoveDeps = [
+    # https://github.com/alkaline-ml/pmdarima/pull/616
+    "setuptools"
   ];
 
   dependencies = [
@@ -70,7 +64,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     matplotlib
-    pytest7CheckHook
+    pytestCheckHook
   ];
 
   disabledTests = [
