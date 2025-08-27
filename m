From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.apache-beam: 2.66.0 -> 2.67.0
Date: Wed, 27 Aug 2025 21:39:10 +0000
Message-ID: <437683.patch.628c4052dbce@nixpkgs.nixlore.dev>
In-Reply-To: <437683@nixpkgs.nixlore.dev>
References: <437683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437683/commits/628c4052dbce11527300ded40877346d42e3f8f0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/beam/compare/v2.66.0...v2.67.0

Changelog: https://github.com/apache/beam/blob/release-v2.67.0/CHANGES.md
---
 .../python-modules/apache-beam/default.nix    | 43 ++++++++++++-------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index f13ce79961f7..645b3b76c92f 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -31,6 +31,7 @@
   protobuf,
   pyarrow,
   pydot,
+  pymilvus,
   pymongo,
   python-dateutil,
   pytz,
@@ -62,16 +63,27 @@
 
 buildPythonPackage rec {
   pname = "apache-beam";
-  version = "2.66.0";
+  version = "2.67.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "beam";
     tag = "v${version}";
-    hash = "sha256-nRofy9pvhO5SUvkIk73ViFm1gPWxEhj1rAUeCVYIpYs=";
+    hash = "sha256-gHlbmPNtSKjYO4YPPtWnjul977APsHwe/2cq2UG4wuk=";
   };
 
+  sourceRoot = "${src.name}/sdks/python";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "==" ">=" \
+      --replace-fail ",<2.3.0" ""
+
+    substituteInPlace setup.py \
+      --replace-fail "  copy_tests_from_docs()" ""
+  '';
+
   pythonRelaxDeps = [
     "grpcio"
     "jsonpickle"
@@ -95,8 +107,6 @@ buildPythonPackage rec {
     "redis"
   ];
 
-  sourceRoot = "${src.name}/sdks/python";
-
   build-system = [
     cython
     distlib
@@ -125,6 +135,7 @@ buildPythonPackage rec {
     protobuf
     pyarrow
     pydot
+    pymilvus
     pymongo
     python-dateutil
     pytz
@@ -136,18 +147,6 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "distlib==0.3.7" "distlib" \
-      --replace-fail "yapf==0.29.0" "yapf" \
-      --replace-fail "grpcio-tools==1.62.1" "grpcio-tools" \
-      --replace-fail "mypy-protobuf==3.5.0" "mypy-protobuf" \
-      --replace-fail "numpy>=1.14.3,<2.3.0" "numpy"
-
-    substituteInPlace setup.py \
-      --replace-fail "  copy_tests_from_docs()" ""
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "apache_beam" ];
@@ -178,6 +177,14 @@ buildPythonPackage rec {
   '';
 
   disabledTestPaths = [
+    #  FileNotFoundError: [Errno 2] No such file or directory:
+    # '/nix/store/...-python3.13-apache-beam-2.67.0/lib/python3.13/site-packages/apache_beam/yaml/docs/yaml.md'
+    "apache_beam/yaml/examples/testing/examples_test.py"
+
+    # from google.cloud.sql.connector import Connector
+    # E   ModuleNotFoundError: No module named 'google.cloud'
+    "apache_beam/ml/rag/ingestion/cloudsql_it_test.py"
+
     # Fails with
     #     _______ ERROR collecting apache_beam/io/external/xlang_jdbcio_it_test.py _______
     #     apache_beam/io/external/xlang_jdbcio_it_test.py:80: in <module>
@@ -339,6 +346,10 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # fixture 'self' not found
+    "test_with_batched_input_exceeds_size_limit"
+    "test_with_batched_input_splits_large_batch"
+
     # IndexError: list index out of range
     "test_only_sample_exceptions"
 
