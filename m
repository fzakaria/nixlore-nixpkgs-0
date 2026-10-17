From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.choreographer: bundle brave
Date: Sat, 17 Oct 2026 20:34:00 +0000
Message-ID: <575385.patch.ef63048fc7c5@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/ef63048fc7c57b59d0f2348a96289119fa367abf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/choreographer/default.nix  | 62 ++++++++++++++++++-
 1 file changed, 59 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
index 32cdcfecaedb..9478b8f88289 100644
--- a/pkgs/development/python-modules/choreographer/default.nix
+++ b/pkgs/development/python-modules/choreographer/default.nix
@@ -10,6 +10,16 @@
   logistro,
   platformdirs,
   simplejson,
+
+  # bundled browser (no chromium on Darwin, so use brave)
+  brave,
+
+  # tests
+  numpy,
+  pytestCheckHook,
+  pytest-asyncio,
+  async-timeout,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -33,6 +43,8 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail ', "setuptools-git-versioning"' "" \
       --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
+    substituteInPlace src/choreographer/utils/_which.py \
+      --replace-fail '@NIX_BROWSER_PATH@' "${lib.getExe brave}"
   '';
 
   build-system = [
@@ -43,12 +55,56 @@ buildPythonPackage (finalAttrs: {
     logistro
     platformdirs
     simplejson
+    brave
   ];
 
-  pythonImportsCheck = [ "choreographer" ];
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+    pytest-asyncio
+    async-timeout
+    writableTmpDirAsHomeHook
+    # pytest-xdist causes deadlock
+  ];
 
-  # Tests require running chrome
-  doCheck = false;
+  pytestFlags = [
+    "-vv"
+  ];
+
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  # N.B. Most tests fail in the sandbox, but work with it disabled (browser needs system resources)
+  disabledTests = [
+    # AssertionError: assert 'brave' == 'chrome'
+    "test_internal"
+    # Looks for a browser named "chrome" but we have "brave"
+    "test_canary"
+    # Watchdog timer race condition causes test to fail
+    # (logging claims a BrowserFailedError issue, but the underlying condition is async execution cancelled)
+    "test_context"
+    "test_no_context"
+    "test_watchdog"
+    # RuntimeError: Temporary directory not deleted successfully
+    "test_subscribe_and_unsubscribe"
+    # asyncio.exceptions.CancelledError
+    "test_unsubscribe"
+    "test_placeholder"
+    "test_session_send_command"
+  ];
+
+  # These all fail in the sandbox
+  disabledTestPaths = [
+    # fails in the sandbox (browser needs system resources)
+    "tests/test_browser.py"
+    "tests/test_chunking.py"
+    # asyncio.exceptions.CancelledError (the cause of all the browser failures)
+    "tests/test_devtools_async_helpers.py"
+    "tests/test_tab.py"
+  ];
+
+  pythonImportsCheck = [ "choreographer" ];
 
   meta = {
     description = "Devtools Protocol implementation for chrome";
