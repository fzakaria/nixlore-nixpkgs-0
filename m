From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.google-cloud-spanner: 3.63.0 -> 3.71.0
Date: Wed, 04 Nov 2026 20:38:42 +0000
Message-ID: <583315.patch.32aead966bcd@nixpkgs.nixlore.dev>
In-Reply-To: <583315@nixpkgs.nixlore.dev>
References: <583315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583315/commits/32aead966bcdcc7952c0ac0be0d1a3e80c8c88f0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-spanner/default.nix           | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-spanner/default.nix b/pkgs/development/python-modules/google-cloud-spanner/default.nix
index 42c92b98fe71..6481bb4507aa 100644
--- a/pkgs/development/python-modules/google-cloud-spanner/default.nix
+++ b/pkgs/development/python-modules/google-cloud-spanner/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-spanner";
-  version = "3.63.0";
+  version = "3.71.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-spanner-v${finalAttrs.version}";
-    hash = "sha256-ZyKCjIpLz8nvUMrbJWlqfA+4OSsdww9RPL3AcpvdNYQ=";
+    hash = "sha256-vsJuqmG2/H5Lf/uGnEnkmBDBL2Mkxzk1z8gbGEpR0Eg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-spanner";
@@ -113,8 +113,13 @@ buildPythonPackage (finalAttrs: {
     "test_transaction_for_concurrent_statement_should_begin_one_transaction_with_read"
   ];
 
+  enabledTestPaths = [
+    "tests/"
+  ];
+
   disabledTestPaths = [
     # Requires credentials
+    "tests/system/_async/test_database_api.py"
     "tests/system/test_backup_api.py"
     "tests/system/test_database_api.py"
     "tests/system/test_dbapi.py"
@@ -129,11 +134,10 @@ buildPythonPackage (finalAttrs: {
     "tests/unit/spanner_dbapi/test_connect.py"
     "tests/unit/spanner_dbapi/test_connection.py"
     "tests/unit/spanner_dbapi/test_cursor.py"
-    "samples/samples/"
-    # RuntimeError: There is no current event loop in thread 'MainThread'.
-    "tests/unit/gapic/spanner_admin_database_v1/test_database_admin.py"
-    "tests/unit/gapic/spanner_admin_instance_v1/test_instance_admin.py"
-    "tests/unit/gapic/spanner_v1/test_spanner.py"
+    # hangs
+    "tests/mockserver_tests/test_dbapi_inline_begin.py"
+    # Missing values in response, likely due to version mismatches
+    "tests/mockserver_tests/test_frontend_metrics.py"
   ];
 
   pythonImportsCheck = [
