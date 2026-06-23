From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.openai-agents: add optional-dependencies and tests
Date: Tue, 23 Jun 2026 20:21:00 +0000
Message-ID: <534727.patch.0ac017f93c59@nixpkgs.nixlore.dev>
In-Reply-To: <534727@nixpkgs.nixlore.dev>
References: <534727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534727/commits/0ac017f93c595ba859bb8e8fca0b7a0d9a55984a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai-agents/default.nix  | 79 ++++++++++++++++++-
 1 file changed, 76 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index f7be51471051..a542a9c021b9 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -1,15 +1,37 @@
 {
   lib,
+  aiohttp,
+  aiosqlite,
+  asyncpg,
+  boto3,
   buildPythonPackage,
+  cryptography,
+  docker,
+  e2b-code-interpreter,
+  e2b,
+  fastapi,
   fetchPypi,
+  graphviz,
+  griffelib,
   hatchling,
-  griffe,
+  inline-snapshot,
+  litellm,
   mcp,
+  numpy,
   openai,
   pydantic,
+  pymongo,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  redis,
   requests,
+  sqlalchemy,
+  temporalio,
+  textual,
   types-requests,
   typing-extensions,
+  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,10 +45,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-avmv1LQN4jSTyasoXCjNTo/QiCQK9uluLe5FgmrVaP0=";
   };
 
-  build-system = [ hatchling  ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    griffe
+    griffelib
     mcp
     openai
     pydantic
@@ -35,8 +57,59 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  optional-dependencies = {
+    voice = [
+      numpy
+      websockets
+    ];
+    viz = [ graphviz ];
+    litellm = [ litellm ];
+    realtime = [ websockets ];
+    sqlalchemy = [
+      asyncpg
+      sqlalchemy
+    ];
+    encrypt = [ cryptography ];
+    redis = [ redis ];
+    mongodb = [ pymongo ];
+    docker = [ docker ];
+    cloudflare = [ aiohttp ];
+    e2b = [
+      e2b
+      e2b-code-interpreter
+    ];
+    s3 = [ boto3 ];
+    temporal = [
+      temporalio
+      textual
+    ];
+  };
+
+  nativeCheckInputs = [
+    aiosqlite
+    fastapi
+    inline-snapshot
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
   pythonImportsCheck = [ "agents" ];
 
+  disabledTestPaths = [
+    # Missing dependencies
+    "tests/extensions/sandbox/test_runloop_capabilities_example.py"
+    "tests/sandbox/integration_tests/test_runner_pause_resume.py"
+    "tests/extensions/memory/test_redis_session.py"
+    "tests/sandbox/test_runtime.py"
+  ];
+
+  disabledTests = [
+    # AssertionError
+    "test_runloop_extension_re_exports_cloud_bucket_strategy"
+  ];
+
   meta = {
     description = "Lightweight, powerful framework for multi-agent workflows";
     homepage = "https://github.com/openai/openai-agents-python";
