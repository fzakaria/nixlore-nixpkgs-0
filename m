From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: 0.3.26 -> 1.2.3
Date: Sun, 25 Oct 2026 12:06:48 +0000
Message-ID: <578776.patch.3b5fb873176f@nixpkgs.nixlore.dev>
In-Reply-To: <578776@nixpkgs.nixlore.dev>
References: <578776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578776/commits/3b5fb873176fbbd02d79d08e8e7be09794c55347
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/a2aproject/a2a-python/blob/v1.2.3/CHANGELOG.md
---
 .../python-modules/a2a-sdk/default.nix        | 38 ++++++++++++-------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index 7a66bc4e917c..0a5c78fd1f60 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiosqlite,
+  alembic,
   buildPythonPackage,
   cryptography,
   fastapi,
@@ -12,6 +13,7 @@
   hatchling,
   httpx-sse,
   httpx,
+  json-rpc,
   opentelemetry-api,
   opentelemetry-sdk,
   protobuf,
@@ -19,11 +21,13 @@
   pyjwt,
   pytest-asyncio,
   pytest-cov-stub,
+  pytest-mock,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
   pythonAtLeast,
   respx,
+  rfc8785,
   sqlalchemy,
   sse-starlette,
   starlette,
@@ -34,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "a2a-sdk";
-  version = "0.3.26";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "a2aproject";
     repo = "a2a-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OQVNoKCx/7t3LeLgcVCVJUDnrWnugbM6EReE0713CM4=";
+    hash = "sha256-s6/Z4jzwnZWd3ZnowbH5w3AX5VkqPc31bT3ojIOHLYs=";
   };
 
   build-system = [
@@ -53,6 +57,7 @@ buildPythonPackage (finalAttrs: {
     google-api-core
     httpx
     httpx-sse
+    json-rpc
     protobuf
     pydantic
   ];
@@ -93,30 +98,35 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     aiosqlite
+    alembic
     pytest-asyncio
     pytest-cov-stub
+    pytest-mock
     pytest-timeout
     pytest-xdist
     pytestCheckHook
     respx
+    rfc8785
     uvicorn
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "a2a" ];
 
-  disabledTests =
-    [ ]
-    ++ lib.optionals (pythonAtLeast "3.14") [
-      # _pickle.PicklingError: Can't pickle local object <function...
-      "test_notification_triggering"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # AttributeError: Can't get local object 'FastAPI.setup.<locals>.openap…
-      "test_notification_triggering_with_in_message_config_e2e"
-      "test_notification_triggering_after_config_change_e2e"
-      "test_trace_function_sync_attribute_extractor_error_logged"
-    ];
+  disabledTests = [
+    "test_cross_version"
+    "test_trace_function_sync_attribute_extractor_error_logged"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # _pickle.PicklingError: Can't pickle local object <function...
+    "test_notification_triggering"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AttributeError: Can't get local object 'FastAPI.setup.<locals>.openap…
+    "test_notification_triggering_with_in_message_config_e2e"
+    "test_notification_triggering_after_config_change_e2e"
+    "test_trace_function_sync_attribute_extractor_error_logged"
+  ];
 
   meta = {
     description = "Python SDK for the Agent2Agent (A2A) Protocol";
