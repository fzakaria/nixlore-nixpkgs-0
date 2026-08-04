From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] python3Packages.tempest: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:11 +0000
Message-ID: <549305.patch.463be7a9ba25@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/463be7a9ba250651b7e6cf03ce6587903085c601
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tempest/default.nix        | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index 7a258ce52e73..f5be47d2f668 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -23,6 +23,7 @@
   pyyaml,
   setuptools,
   stestr,
+  stestrCheckHook,
   stevedore,
   python-subunit,
   testscenarios,
@@ -76,28 +77,33 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     hacking
     oslotest
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
+  preCheck = ''
     # Tests expect these applications available as such.
     mkdir -p bin
     export PATH="$PWD/bin:$PATH"
     printf '#!${bash}/bin/bash\nexec ${python.interpreter} -m tempest.cmd.main "$@"\n' > bin/tempest
     printf '#!${bash}/bin/bash\nexec ${python.interpreter} -m tempest.cmd.subunit_describe_calls "$@"\n' > bin/subunit-describe-calls
     chmod +x bin/*
-
-    stestr --test-path tempest/tests run -e <(echo "
-      tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_dict_return_values
-      tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_multiple_workers
-      tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_single_process
-      tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_success
-      tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_with_exception
-      tempest.tests.lib.cli.test_execute.TestExecute.test_execute_with_prefix
-      tempest.tests.lib.common.test_rest_client.TestRestClientServiceToken.test_log_request_full_omits_service_token
-    ")
   '';
 
+  stestrFlags = [
+    "--test-path"
+    "tempest/tests"
+  ];
+
+  disabledTests = [
+    "tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_dict_return_values"
+    "tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_multiple_workers"
+    "tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_single_process"
+    "tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_success"
+    "tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_with_exception"
+    "tempest.tests.lib.cli.test_execute.TestExecute.test_execute_with_prefix"
+    "tempest.tests.lib.common.test_rest_client.TestRestClientServiceToken.test_log_request_full_omits_service_token"
+  ];
+
   pythonImportsCheck = [ "tempest" ];
 
   meta = {
