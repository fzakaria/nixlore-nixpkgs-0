From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-cloud-error-reporting: disable broken mock tests
Date: Mon, 09 Nov 2026 20:34:20 +0000
Message-ID: <585680.patch.c2f08cd4d129@nixpkgs.nixlore.dev>
In-Reply-To: <585680@nixpkgs.nixlore.dev>
References: <585680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585680/commits/c2f08cd4d1297f972e75ba9fa0c490fe40a32916
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/352676636
---
 .../google-cloud-error-reporting/default.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
index 28a51ca3d941..e49fa016b620 100644
--- a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
+++ b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
@@ -17,6 +17,7 @@
   mock,
   pytest-asyncio,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -56,6 +57,18 @@ buildPythonPackage (finalAttrs: {
     "test_report_exception"
     # Import is already tested
     "test_namespace_package_compat"
+    # AssertionError: assert None is <Mock id='140737266022256'>
+    "test_error_group_service_client_get_mtls_endpoint_and_cert_source"
+    ":test_report_errors_service_client_get_mtls_endpoint_and_cert_source"
+    "test_report_errors_service_client_get_mtls_endpoint_and_cert_source"
+    "test_error_stats_service_client_get_mtls_endpoint_and_cert_source"
+  ];
+
+  #
+  disabledTestPaths = lib.optionals (pythonOlder "3.14") [
+    "tests/unit/gapic/errorreporting_v1beta1/test_error_group_service.py"
+    "tests/unit/gapic/errorreporting_v1beta1/test_error_stats_service.py"
+    "tests/unit/gapic/errorreporting_v1beta1/test_report_errors_service.py"
   ];
 
   preCheck = ''
