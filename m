From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylint: 4.1.3 -> 4.1.4
Date: Thu, 19 Nov 2026 07:32:04 +0000
Message-ID: <590263.patch.eb416286d02d@nixpkgs.nixlore.dev>
In-Reply-To: <590263@nixpkgs.nixlore.dev>
References: <590263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590263/commits/eb416286d02d44885af16b8b02b69d1c0cdddf5a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pylint-dev/pylint/compare/5f7e4013c004324f11eac6f310d932f505272e28...v4.1.4

Changelog: https://github.com/pylint-dev/pylint/releases/tag/v4.1.4
---
 .../python-modules/pylint/default.nix         | 60 ++++++-------------
 1 file changed, 17 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index a1e0049a05de..50a8032f5679 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -13,7 +13,7 @@
   pyprojectVersionPatchHook,
   pytest-timeout,
   pytest-xdist,
-  pytest7CheckHook,
+  pytestCheckHook,
   pythonAtLeast,
   requests,
   setuptools,
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylint";
-  version = "4.1.3";
+  version = "4.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pylint-dev";
     repo = "pylint";
-    rev = "5f7e4013c004324f11eac6f310d932f505272e28";
-    hash = "sha256-fdOA/ofrEMfzlbVbN6f5LE9nGC7QlggBU/SKW70iaC8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QM0+psWDnYyAfg9t1HJZmqMoZtiFHk5YchMeGowfNcw=";
   };
 
   build-system = [ setuptools ];
@@ -53,58 +53,32 @@ buildPythonPackage (finalAttrs: {
     py
     pytest-timeout
     pytest-xdist
-    pytest7CheckHook
+    pytestCheckHook
     requests
     typing-extensions
     writableTmpDirAsHomeHook
   ];
 
-  pytestFlags = [
-    # DeprecationWarning: pyreverse will drop support for resolving and
-    # displaying implemented interfaces in pylint 3.0. The
-    # implementation relies on the '__implements__'  attribute proposed
-    # in PEP 245, which was rejected in 2006.
-    "-Wignore::DeprecationWarning"
-    "-v"
-  ];
-
   disabledTestPaths = [
     "tests/benchmark"
-    # tests miss multiple input files
-    # FileNotFoundError: [Errno 2] No such file or directory
-    "tests/pyreverse/test_writer.py"
+    # FIXME package pytest-remaster
+    "tests/reporters/unittest_junit_reporter.py"
   ];
 
-  disabledTests = [
-    # AssertionError when self executing and checking output
-    # expected output looks like it should match though
-    "test_invocation_of_pylint_config"
-    "test_generate_rcfile"
-    "test_generate_toml_config"
-    "test_help_msg"
-    "test_output_of_callback_options"
-    # Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted. The list of emitted warnings is: [].
-    "test_save_and_load_not_a_linter_stats"
-    # Truncated string expectation mismatch
-    "test_truncated_compare"
-    # Probably related to pytest versions, see pylint-dev/pylint#9477 and pylint-dev/pylint#9483
-    "test_functional"
-    # AssertionError: assert [('specializa..., 'Ancestor')] == [('aggregatio..., 'Ancestor')]
-    "test_functional_relation_extraction"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
-    # ModuleNotFoundError: No module named 'completely_unknown'
-    "test_do_not_import_files_from_local_directory"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "test_parallel_execution"
-    "test_py3k_jobs_option"
-  ];
+  disabledTests =
+    lib.optionals (pythonAtLeast "3.14") [
+      # ModuleNotFoundError: No module named 'completely_unknown'
+      "test_do_not_import_files_from_local_directory"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "test_parallel_execution"
+      "test_py3k_jobs_option"
+    ];
 
   meta = {
     description = "Bug and style checker for Python";
     homepage = "https://pylint.readthedocs.io/en/stable/";
-    # changelog = "https://github.com/pylint-dev/pylint/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/pylint-dev/pylint/releases/tag/${finalAttrs.src.tag}";
     longDescription = ''
       Pylint is a Python static code analysis tool which looks for programming errors,
       helps enforcing a coding standard, sniffs for code smells and offers simple
