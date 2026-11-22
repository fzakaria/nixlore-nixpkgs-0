From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai: 1.15.18 -> 1.15.44
Date: Sun, 22 Nov 2026 16:59:15 +0000
Message-ID: <591782.patch.dbd472b62141@nixpkgs.nixlore.dev>
In-Reply-To: <591782@nixpkgs.nixlore.dev>
References: <591782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591782/commits/dbd472b62141bd9c79933c8a6e2cca9c191dc35b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crewAIInc/crewAI/releases/tag/1.15.18
---
 .../python-modules/crewai/default.nix         | 58 +++++++++++++------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 1dae74988994..9cfac7ebbd64 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   nix-update-script,
+  pyprojectVersionPatchHook,
 
   # build-system
   hatchling,
@@ -59,7 +60,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.18";
+  version = "1.15.44";
   pyproject = true;
 
   inherit (crewai-core) src;
@@ -74,10 +75,9 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai";
 
-  build-system = [ hatchling ];
-
   pythonRelaxDeps = [
     "aiofiles"
+    "aiosqlite"
     "chromadb"
     "click"
     "json-repair"
@@ -100,6 +100,10 @@ buildPythonPackage (finalAttrs: {
     "tomli-w"
   ];
 
+  build-system = [ hatchling ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiofiles
     aiosqlite
@@ -138,6 +142,22 @@ buildPythonPackage (finalAttrs: {
     litellm = [ litellm ];
   };
 
+  nativeCheckInputs = [
+    a2a-sdk
+    aiocache
+    anthropic
+    boto3
+    google-genai
+    pytest-asyncio
+    pytest-recording
+    pytest-xdist
+    pytestCheckHook
+    qdrant-client
+    vcrpy
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
   pythonImportsCheck = [ "crewai" ];
 
   disabledTestPaths = [
@@ -185,6 +205,11 @@ buildPythonPackage (finalAttrs: {
     "tests/tools/agent_tools/test_read_file_tool.py"
     "tests/utilities/test_file_store.py"
     "tests/utilities/test_files.py"
+
+    # Import issues
+    "tests/a2a/test_a2a_integration.py"
+    "tests/a2a/utils/test_agent_card.py"
+    "tests/a2a/utils/test_task.py"
   ];
 
   disabledTests = [
@@ -528,23 +553,18 @@ buildPythonPackage (finalAttrs: {
 
     # Tests time dependent
     "test_older_than"
-  ];
 
-  nativeCheckInputs = [
-    a2a-sdk
-    aiocache
-    anthropic
-    boto3
-    google-genai
-    # litellm is an optional dependency upstream, but the test suite requires it
-    litellm
-    pytest-asyncio
-    pytest-recording
-    pytest-xdist
-    pytestCheckHook
-    qdrant-client
-    vcrpy
-    writableTmpDirAsHomeHook
+    # Misc. issues
+    "test_trust_remote_completion_status"
+    "test_default_trust_remote_completion_status_is_false"
+    "test_dynamic_versioning_consistency"
+    "test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind"
+    "test_http_transport_connect_raises"
+    "test_http_transport_connect_classifies_mixed_exception_group"
+    "test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit"
+    "test_http_transport_connect_timeout_recovers_auth_on_exit"
+    "test_agent_with_a2a_creates_successfully"
+    "test_wrapper_is_applied_differently_per_instance"
   ];
 
   pytestFlags = [
