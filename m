From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.azure-core: 1.32.0 -> 1.35.0
Date: Fri, 08 Aug 2025 13:44:58 +0000
Message-ID: <432016.patch.0efa6d07dd8f@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016/commits/0efa6d07dd8f5fff3ef1cc3d87500e7ff1e73df3
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/azure-core/default.nix          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-core/default.nix b/pkgs/development/python-modules/azure-core/default.nix
index 6bcdd65876ef..991fe8643587 100644
--- a/pkgs/development/python-modules/azure-core/default.nix
+++ b/pkgs/development/python-modules/azure-core/default.nix
@@ -17,10 +17,13 @@
   six,
   trio,
   typing-extensions,
+  opentelemetry-api,
+  opentelemetry-sdk,
+  opentelemetry-instrumentation-requests,
 }:
 
 buildPythonPackage rec {
-  version = "1.32.0";
+  version = "1.35.0";
   pname = "azure-core";
   pyproject = true;
 
@@ -31,7 +34,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "azure_core";
     inherit version;
-    hash = "sha256-IrPDXWstrhSZD2wb4pEr8j/+ULIg5wiiirG7krHHMOU=";
+    hash = "sha256-wL5ShIlIXp7eWbaXHrY8HqrPg+9TABv+OQTkdelyvlw=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -44,6 +47,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     aio = [ aiohttp ];
+    tracing = [ opentelemetry-api ];
   };
 
   nativeCheckInputs = [
@@ -55,6 +59,8 @@ buildPythonPackage rec {
     pytest-asyncio
     pytestCheckHook
     trio
+    opentelemetry-sdk
+    opentelemetry-instrumentation-requests
   ]
   ++ lib.flatten (builtins.attrValues optional-dependencies);
 
@@ -83,6 +89,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # requires testing modules which aren't published, and likely to create cyclic dependencies
     "tests/test_connection_string_parsing.py"
+    "tests/test_serialization.py"
     # wants network
     "tests/async_tests/test_streaming_async.py"
     "tests/test_streaming.py"
@@ -95,6 +102,9 @@ buildPythonPackage rec {
     "tests/test_polling.py"
     "tests/async_tests/test_base_polling_async.py"
     "tests/async_tests/test_polling_async.py"
+    # azure-core needs azure-storage-blog which needs azure-core
+    "tests/test_tracing_live.py"
+    "tests/async_tests/test_tracing_live_async.py"
   ];
 
   meta = with lib; {
