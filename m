From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.google-cloud-error-reporting: migrate to google-cloud-python
Date: Tue, 01 Dec 2026 00:03:56 +0000
Message-ID: <595869.patch.46a8f4ab3731@nixpkgs.nixlore.dev>
In-Reply-To: <595869@nixpkgs.nixlore.dev>
References: <595869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595869/commits/46a8f4ab3731ea1103eda17870ba4a8e488d515e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-error-reporting/default.nix  | 37 +++++++++++++++----
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
index fbcf46eb4f6f..f14fbbba49d3 100644
--- a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
+++ b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
@@ -18,6 +18,9 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+
+  # update
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -27,12 +30,13 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "python-error-reporting";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-do/pxm+Bo2c57ehg1cRlpax+UggSUMv8WSK30sXhHpo=";
+    repo = "google-cloud-python";
+    tag = "google-cloud-error-reporting-v${finalAttrs.version}";
+    hash = "sha256-xZi39AKlfJJTkRiy7tCNxUKMTA/9RDcYyOa7ZucaBBM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-error-reporting";
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "protobuf" ];
@@ -65,8 +69,13 @@ buildPythonPackage (finalAttrs: {
     "test_error_stats_service_client_get_mtls_endpoint_and_cert_source"
   ];
 
-  #
-  disabledTestPaths = lib.optionals (pythonOlder "3.14") [
+  disabledTestPaths = [
+    # RuntimeError: There is no current event loop in thread 'MainThread'.
+    "tests/unit/gapic/errorreporting_v1beta1/test_error_group_service.py"
+    "tests/unit/gapic/errorreporting_v1beta1/test_error_stats_service.py"
+    "tests/unit/gapic/errorreporting_v1beta1/test_report_errors_service.py"
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
     "tests/unit/gapic/errorreporting_v1beta1/test_error_group_service.py"
     "tests/unit/gapic/errorreporting_v1beta1/test_error_stats_service.py"
     "tests/unit/gapic/errorreporting_v1beta1/test_report_errors_service.py"
@@ -82,10 +91,24 @@ buildPythonPackage (finalAttrs: {
     "google.cloud.errorreporting_v1beta1"
   ];
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-error-reporting-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
+  };
+
   meta = {
     description = "Stackdriver Error Reporting API client library";
-    homepage = "https://github.com/googleapis/python-error-reporting";
-    changelog = "https://github.com/googleapis/python-error-reporting/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-error-reporting";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-error-reporting-${finalAttrs.src.tag}/packages/google-cloud-error-reporting/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
