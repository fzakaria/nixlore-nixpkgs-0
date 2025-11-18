From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python314Packages.jedi: disable failing tests
Date: Tue, 18 Nov 2025 01:10:35 +0000
Message-ID: <462746.patch.c88688de9cf0@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/c88688de9cf00e0fa4a2ade5eaa442486aac1b83
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jedi/default.nix            | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 0c51b535ea88..dc6b87d43a9c 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonOlder,
+  pythonAtLeast,
   fetchFromGitHub,
 
   # build-system
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.19.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "jedi";
@@ -57,6 +55,20 @@ buildPythonPackage rec {
     "test_dict_completion"
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.14") [
+    # Jedi.api.environment.InvalidPythonEnvironment: The python binary is potentially unsafe
+    "test/test_inference/test_sys_path.py::test_venv_and_pths"
+    "test/test_api/test_environment.py::test_create_environment_venv_path"
+    "test/test_api/test_environment.py::test_create_environment_executable"
+    # can't find system env nor venv
+    "test/test_api/test_environment.py::test_find_system_environments"
+    "test/test_api/test_environment.py::test_scanning_venvs"
+    # https://github.com/davidhalter/jedi/issues/2064
+    "test/test_api/test_interpreter.py::test_string_annotation"
+    # type repr mismatch: Union[Type, int] vs Type | int
+    "test/test_inference/test_mixed.py::test_compiled_signature_annotation_string"
+  ];
+
   meta = with lib; {
     description = "Autocompletion tool for Python that can be used for text editors";
     homepage = "https://github.com/davidhalter/jedi";
