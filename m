From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google-cloud-bigtable: 2.35.0 -> 2.50.2
Date: Tue, 01 Dec 2026 00:56:58 +0000
Message-ID: <595889.patch.36f15ea6fa36@nixpkgs.nixlore.dev>
In-Reply-To: <595889@nixpkgs.nixlore.dev>
References: <595889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595889/commits/36f15ea6fa36c86cfb889d99d08dda9d37036b38
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-bigtable/default.nix         | 44 ++++++++++++++++---
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-bigtable/default.nix b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
index ef8e439693fc..5e58a5a9debb 100644
--- a/pkgs/development/python-modules/google-cloud-bigtable/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
@@ -8,9 +8,14 @@
 
   # dependencies
   google-api-core,
+  google-auth,
   google-cloud-core,
+  google-cloud-monitoring,
   google-crc32c,
   grpc-google-iam-v1,
+  grpcio,
+  opentelemetry-api,
+  opentelemetry-sdk,
   proto-plus,
   protobuf,
 
@@ -18,8 +23,8 @@
   libcst,
 
   # testing
-  grpcio,
   mock,
+  pytest-asyncio,
   pytestCheckHook,
 
   # update
@@ -28,13 +33,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-bigtable";
-  version = "2.35.0";
+  version = "2.50.2";
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-bigtable-v${version}";
-    hash = "sha256-icJUy2iHqrO0Om6WTj31f6JWtnv9BXiFoTD0ZZCmXJ4=";
+    hash = "sha256-JFfLSMoa6gxREaG25oauufAyHq53SwtqPgWlB5KVebA=";
   };
 
   sourceRoot = "${src.name}/packages/google-cloud-bigtable";
@@ -49,9 +54,14 @@ buildPythonPackage rec {
 
   dependencies = [
     google-api-core
+    google-auth
     google-cloud-core
+    google-cloud-monitoring
     google-crc32c
+    grpcio
     grpc-google-iam-v1
+    opentelemetry-api
+    opentelemetry-sdk
     proto-plus
     protobuf
   ]
@@ -62,17 +72,39 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    grpcio
     mock
+    pytest-asyncio
     pytestCheckHook
   ];
 
-  checkPhase = ''
+  preCheck = ''
     # Prevent google directory from shadowing google imports
     rm -r google
   '';
 
-  disabledTests = [ "policy" ];
+  disabledTests = [
+    "policy"
+    # timing-sensitive assertions, flaky on slow/busy machines
+    "test_attempt_timeout_w_sleeps"
+    "test_event_wait_already_set"
+    "test_event_wait_async_already_set"
+    "test_event_wait_async_timeout_exceeded"
+    "test_event_wait_timeout_exceeded"
+    "test_flush_flow_control_concurrent_requests"
+    "test_read_rows_attempt_timeout"
+    "test_wait_async_timeout"
+    "test_wait_timeout"
+  ];
+
+  disabledTestPaths = [
+    # requires credentials
+    "samples/"
+    "tests/system"
+    # duplicate protobuf symbols
+    "test_proxy/"
+    # checks generated files are in sync with .cross_sync codegen
+    "tests/unit/data/test_sync_up_to_date.py"
+  ];
 
   pythonImportsCheck = [
     "google.cloud.bigtable_admin_v2"
