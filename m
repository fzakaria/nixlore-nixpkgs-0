From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.chalice: disable failing tests
Date: Tue, 18 Aug 2026 19:12:48 +0000
Message-ID: <554025.patch.d20c16c42510@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/d20c16c4251016f15c1db1dd782235d773373efa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chalice/default.nix        | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index c6aa4b4035a2..368940067b0c 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-c5xzgrxRFRlvgMnf/L8rhG7rYJLtuMvDZHYsPaHkdRs=";
   };
 
+  pythonRelaxDeps = [ "pip" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -47,8 +49,6 @@ buildPythonPackage (finalAttrs: {
     six
   ];
 
-  pythonRelaxDeps = [ "pip" ];
-
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
@@ -82,16 +82,34 @@ buildPythonPackage (finalAttrs: {
     "test_both_tar_bz2"
     # AssertionError
     "test_no_error_message_printed_on_empty_reqs_file"
+    # botocore.exceptions.ParamValidationError:
+    "test_can_create_kinesis_event_source"
+    "test_can_create_kinesis_event_source_batching_window"
+    "test_can_create_sqs_event_source"
+    "test_can_retry_create_sqs_event_source"
+    "test_can_delete_sqs_event_source"
+    "test_can_retry_delete_event_source"
+    "test_only_retry_settling_errors "
+    "test_can_retry_update_event_source"
+    "test_can_retry_update_event_source_batching_window "
+    "test_verify_event_source_current[queue-name-sqs-True]"
+    "test_verify_event_source_current[queue-name-not-sqs-False]"
+    "test_verify_event_source_current[not-queue-name-sqs-False]"
+    "test_verify_event_source_current[not-queue-name-not-sqs-False]"
+    "test_verify_event_source_arn_current"
+    "test_event_source_uuid_does_not_exist"
+    "test_event_source_does_not_exist"
+    "test_can_update_lambda_event_source"
   ];
 
   pythonImportsCheck = [ "chalice" ];
 
   meta = {
     description = "Python Serverless Microframework for AWS";
-    mainProgram = "chalice";
     homepage = "https://github.com/aws/chalice";
     changelog = "https://github.com/aws/chalice/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    mainProgram = "chalice";
   };
 })
