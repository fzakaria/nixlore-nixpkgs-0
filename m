From: =?utf-8?q?J=C3=A9r=C3=A9my_Audiger?= <jeremy.audiger@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] agent-client-protocol: 0.12.0 to 0.12.1
Date: Mon, 31 Aug 2026 15:54:46 +0000
Message-ID: <558455.patch.67ba6522dc24@nixpkgs.nixlore.dev>
In-Reply-To: <558455@nixpkgs.nixlore.dev>
References: <558455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558455/commits/67ba6522dc24c7518a0f8a72a0b898ac256ce4fb
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jérémy Audiger <jeremy.audiger@icloud.com>
---
 .../agent-client-protocol/default.nix         | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index 36c8d4a1d56c..be7a56f36f30 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -10,16 +10,20 @@
   pydantic,
 
   # optional-dependencies
+  h2,
+  httpx,
   opentelemetry-sdk,
+  websockets,
 
   # tests
   pytest-asyncio,
   pytestCheckHook,
+  uvicorn,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "0.12.0";
+  version = "0.12.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "agentclientprotocol";
     repo = "python-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-IJJ4zgwkLP7CnU330X1K6p/We3A+tm/Veu64C2XhPS8=";
+    hash = "sha256-GBMzhDHOiXGQDyHtDEBpGL4SH/I16Zh/QMePhiLHJSE=";
   };
 
   build-system = [
@@ -39,6 +43,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
+    http = [
+      h2
+      httpx
+      websockets
+    ];
     logfire = [
       # logfire (unpackaged)
       opentelemetry-sdk
@@ -50,18 +59,15 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
-  ];
+    uvicorn
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.http;
 
   disabledTests = [
-    # Hangs forever
+    # Agent subprocess cannot complete in the sandbox.
     "test_spawn_agent_process_roundtrip"
   ];
 
-  disabledTestPaths = [
-    # Optional HTTP transport dependencies are not packaged here.
-    "tests/http"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
