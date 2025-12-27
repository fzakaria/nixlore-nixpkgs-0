From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.langsmith: Audit tests and checkInputs, limit to tests/unit_tests
Date: Sat, 27 Dec 2025 19:42:33 +0000
Message-ID: <474623.patch.bc0c2696731a@nixpkgs.nixlore.dev>
In-Reply-To: <474623@nixpkgs.nixlore.dev>
References: <474623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474623/commits/bc0c2696731a63042da324848cf9a81d65ffbd95
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langsmith/default.nix      | 49 ++++++++-----------
 1 file changed, 21 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 6fc35838fd41..d8aa90d054d9 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -18,16 +18,14 @@
 
   # tests
   anthropic,
+  attrs,
   dataclasses-json,
-  fastapi,
-  freezegun,
-  instructor,
+  multipart,
   opentelemetry-sdk,
   pytest-asyncio,
+  pytest-socket,
   pytest-vcr,
   pytestCheckHook,
-  uvicorn,
-  attr,
 }:
 
 buildPythonPackage rec {
@@ -60,46 +58,41 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     anthropic
+    attrs
     dataclasses-json
-    fastapi
-    freezegun
-    instructor
     opentelemetry-sdk
     pytest-asyncio
+    multipart
+    pytest-socket
     pytest-vcr
     pytestCheckHook
-    uvicorn
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ attr ];
+  ];
+
+  # evaluation and external tests require OpenAPI key
+  # integration tests are all marked flaky
+  enabledTestPaths = [
+    "tests/unit_tests"
+  ];
+
+  disabledTestMarks = [
+    "flaky"
+  ];
 
   disabledTests = [
-    # These tests require network access
-    "integration_tests"
     # due to circular import
     "test_as_runnable"
     "test_as_runnable_batch"
     "test_as_runnable_async"
     "test_as_runnable_async_batch"
-    # Test requires git repo
-    "test_git_info"
-    # Tests require OpenAI API key
-    "test_chat_async_api"
-    "test_chat_sync_api"
-    "test_completions_async_api"
-    "test_completions_sync_api"
   ];
 
   disabledTestPaths = [
-    # Circular import
-    "tests/integration_tests/"
+    # due to circular import
     "tests/unit_tests/test_client.py"
     "tests/unit_tests/evaluation/test_runner.py"
-    "tests/unit_tests/evaluation/test_runner.py"
-    # Require a Langsmith API key
-    "tests/evaluation/test_evaluation.py"
-    "tests/external/test_instructor_evals.py"
-    # Marked as flaky in source
-    "tests/unit_tests/test_run_helpers.py"
+    # flaky time comparisons
+    # https://github.com/langchain-ai/langsmith-sdk/issues/2245
+    "tests/unit_tests/test_uuid_v7.py"
   ];
 
   pythonImportsCheck = [ "langsmith" ];
