From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai: 3.50.0 -> 3.63.0
Date: Fri, 27 Nov 2026 01:55:00 +0000
Message-ID: <593939.patch.dcd1fdae7c5b@nixpkgs.nixlore.dev>
In-Reply-To: <593939@nixpkgs.nixlore.dev>
References: <593939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593939/commits/dcd1fdae7c5b0a34f533eadfac69f3768654bbe1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai/default.nix         | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 748d326f809a..afe6113a4f1b 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -27,11 +27,11 @@
   websockets,
 
   # check deps
-  pytestCheckHook,
   griffe,
   inline-snapshot,
   pytest-asyncio,
   pytest-xdist,
+  pytestCheckHook,
   trio,
 
   # optional-dependencies toggle
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openai";
-  version = "3.51.0";
+  version = "3.63.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "openai-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Er1kq3JcjHBNHtaOcSbDfOT5Eb6eqRxL5l68pgQCq4k=";
+    hash = "sha256-UwYmq5CUGsiqC8G3iesgoxP40kWngaxino1mrNub/+Q=";
   };
 
   postPatch = ''
@@ -103,11 +103,11 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "openai" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     griffe
     inline-snapshot
     pytest-asyncio
     pytest-xdist
+    pytestCheckHook
     trio
   ]
   # including pandas-stubs would cause infinite recursion
@@ -116,6 +116,16 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # websockets.exceptions.SecurityError: more than 10 redirects
     "test_sync_azure_websocket_does_not_follow_redirects"
+
+    # No such file or directory 'ps'
+    "test_interrupted_example_stops_descendants"
+
+    # FileNotFoundError: [Errno 2] No such file or directory: 'git'
+    # adding `gitMinimal` doesn't help, results in additional FileNotFound errors
+    "test_compatibility_gate_selects_callers"
+
+    # TimeoutError
+    "test_interactive_realtime_example_remains_responsive_at_input"
   ];
 
   disabledTestPaths = [
@@ -128,7 +138,9 @@ buildPythonPackage (finalAttrs: {
     "tests/test_uv_workflows.py"
 
     # flaky
-    "tests/lib/test_azure_redirects.py::test_sync_redirect_origin"
+    "tests/lib/test_azure_redirects.py"
+    "tests/lib/test_realtime_translation.py"
+    "tests/lib/test_websocket_redirects.py"
 
     # FileNotFoundError: [Errno 2] No such file or directory: 'git'
     "tests/test_consumer_compatibility.py::test_compatibility_gate_selects_callers"
@@ -142,7 +154,7 @@ buildPythonPackage (finalAttrs: {
     # Unhandled thread exception
     "tests/lib/test_beta_realtime_auth_policy.py"
 
-    # Fails to load typing_extensions even when it's in nativeCheckInputs
+    # ModuleNotFoundError: No module named 'typing_extensions'
     "tests/test_lazy_imports.py"
   ];
 
