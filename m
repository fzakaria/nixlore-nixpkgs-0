From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.13.0 -> 7.13.1
Date: Mon, 29 Dec 2025 13:14:32 +0000
Message-ID: <475042.patch.d533b9246470@nixpkgs.nixlore.dev>
In-Reply-To: <475042@nixpkgs.nixlore.dev>
References: <475042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475042/commits/d533b92464709a1264d210e6b2432b768dbf12a9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.13.0...7.13.1

Changelog: https://github.com/coveragepy/coveragepy/blob/7.13.1/CHANGES.rst
---
 .../python-modules/coverage/default.nix       | 32 ++-----------------
 1 file changed, 2 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 61ca6abc8c44..36d367e81759 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   isPy312,
   fetchFromGitHub,
-  fetchpatch,
   flaky,
   hypothesis,
   pytest-xdist,
@@ -16,27 +15,16 @@
 
 buildPythonPackage rec {
   pname = "coverage";
-  version = "7.13.0";
+  version = "7.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = version;
-    hash = "sha256-2i01Jlk4oj/0WhoYE1BgeKKjZK3YpEOrGHEgNhTruR4=";
+    hash = "sha256-xdbgHUE+vbSiqLRDhd5G5u90VU5+TxLehAuwdhdGzBQ=";
   };
 
-  patches = [
-    # test: correctly default the core being tested
-    # This fixes test_coverage_stop_in_threads
-    # https://github.com/coveragepy/coveragepy/issues/2109
-    (fetchpatch {
-      url = "https://github.com/coveragepy/coveragepy/commit/2f2e540709371f6184c2731f6d076bc782d37a3d.patch";
-      hash = "sha256-lwQ8OM9OWZAwrjExuPeGKSLEF+pYhgDHyAlgXzHiQ0M=";
-      excludes = [ "CHANGES.rst" ];
-    })
-  ];
-
   build-system = [ setuptools ];
 
   optional-dependencies = {
@@ -59,27 +47,11 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
-    "test_doctest"
-    "test_files_up_one_level"
-    "test_get_encoded_zip_files"
-    "test_multi"
-    "test_no_duplicate_packages"
-    "test_zipfile"
     # tests expect coverage source to be there
     "test_all_our_source_files"
-    "test_metadata"
-    "test_more_metadata"
     "test_real_code_regions"
   ];
 
-  disabledTestPaths = [
-    "tests/test_debug.py"
-    "tests/test_plugins.py"
-    "tests/test_process.py"
-    "tests/test_report.py"
-    "tests/test_venv.py"
-  ];
-
   meta = {
     changelog = "https://github.com/coveragepy/coveragepy/blob/${src.tag}/CHANGES.rst";
     description = "Code coverage measurement for Python";
