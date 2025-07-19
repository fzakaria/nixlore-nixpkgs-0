From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bugsnag: use unit tests
Date: Sat, 19 Jul 2025 15:18:02 +0000
Message-ID: <426688.patch.337d5d4e62fb@nixpkgs.nixlore.dev>
In-Reply-To: <426688@nixpkgs.nixlore.dev>
References: <426688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426688/commits/337d5d4e62fbf438fa482ba6bc0300122eb59715
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bugsnag/default.nix        | 34 +++++++++++++++----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bugsnag/default.nix b/pkgs/development/python-modules/bugsnag/default.nix
index 96fc02786e96..b9f416619acc 100644
--- a/pkgs/development/python-modules/bugsnag/default.nix
+++ b/pkgs/development/python-modules/bugsnag/default.nix
@@ -2,11 +2,12 @@
   lib,
   blinker,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   flask,
   pythonOlder,
   setuptools,
   webob,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -16,11 +17,18 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.10";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-m9YA/PauhWe20RZSJknqFzUXqpizc56bpzsf6ivIJEQ=";
+  src = fetchFromGitHub {
+    owner = "bugsnag";
+    repo = "bugsnag-python";
+    tag = "v${version}";
+    hash = "sha256-aN7/MpTdsRsAINPXOmSau4pG1+F8gmvjlx5czKpx7H8=";
   };
 
+  postPatch = ''
+    substituteInPlace tox.ini --replace-fail \
+      "--cov=bugsnag --cov-report html --cov-append --cov-report term" ""
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ webob ];
@@ -34,8 +42,22 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bugsnag" ];
 
-  # Module ha no tests
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Extra dependencies
+    "tests/integrations"
+    # Flaky due to timeout
+    "tests/test_client.py::ClientTest::test_flush_waits_for_outstanding_events_before_returning"
+    # Flaky due to timeout
+    "tests/test_client.py::ClientTest::test_flush_waits_for_outstanding_sessions_before_returning"
+    # Flaky failure due to AssertionError: assert 0 == 3
+    "tests/test_client.py::ClientTest::test_aws_lambda_handler_decorator_warns_of_potential_timeout"
+    # Flaky failure due to AssertionError: assert 0 == 1
+    "tests/test_client.py::ClientTest::test_exception_hook_does_not_leave_a_breadcrumb_if_errors_are_disabled"
+  ];
+
+  __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
     description = "Automatic error monitoring for Python applications";
