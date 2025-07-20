From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages312.mcp: 1.9.4 -> 1.12.0
Date: Sun, 20 Jul 2025 20:45:40 +0000
Message-ID: <427011.patch.b0ba84bbc105@nixpkgs.nixlore.dev>
In-Reply-To: <427011@nixpkgs.nixlore.dev>
References: <427011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427011/commits/b0ba84bbc1052faf31fc213b47928684e9a27921
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mcp/default.nix            | 39 ++++++-------------
 1 file changed, 12 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index b3564681af90..41ab3a65b4cb 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -11,6 +10,7 @@
   anyio,
   httpx,
   httpx-sse,
+  jsonschema,
   pydantic,
   pydantic-settings,
   python-multipart,
@@ -28,6 +28,7 @@
   websockets,
 
   # tests
+  dirty-equals,
   inline-snapshot,
   pytest-asyncio,
   pytest-examples,
@@ -38,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "mcp";
-  version = "1.9.4";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-VXbu/wHbXGS+cISJVUgCVEpTmZc0VfckNRoMj3GDi/A=";
+    hash = "sha256-Ta7QoGtocQUPjKsUUgXKfZC7meahdbKgVkEoYGeit+U=";
   };
 
   postPatch = ''
@@ -64,6 +65,7 @@ buildPythonPackage rec {
     anyio
     httpx
     httpx-sse
+    jsonschema
     pydantic
     pydantic-settings
     python-multipart
@@ -88,6 +90,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mcp" ];
 
   nativeCheckInputs = [
+    dirty-equals
     inline-snapshot
     pytest-asyncio
     pytest-examples
@@ -96,31 +99,13 @@ buildPythonPackage rec {
     requests
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlags = [
-    "-Wignore::pydantic.warnings.PydanticDeprecatedSince211"
-  ];
-
-  disabledTests =
-    [
-      # attempts to run the package manager uv
-      "test_command_execution"
-
-      # performance-dependent test
-      "test_messages_are_executed_concurrently"
-
-      # ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
-      "test_client_session_version_negotiation_failure"
+  disabledTests = [
+    # attempts to run the package manager uv
+    "test_command_execution"
 
-      # AttributeError: 'coroutine' object has no attribute 'client_metadata'
-      "TestOAuthClientProvider"
-
-      # inline_snapshot._exceptions.UsageError: snapshot value should not change. Use Is(...) for dynamic snapshot parts
-      "test_build_metadata"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Flaky: ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
-      "test_notification_validation_error"
-    ];
+    # ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
+    "test_lifespan_cleanup_executed"
+  ];
 
   __darwinAllowLocalNetworking = true;
 
