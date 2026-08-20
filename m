From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qasync: fix build
Date: Thu, 20 Aug 2026 06:00:05 +0000
Message-ID: <554604.patch.78d6cf272a11@nixpkgs.nixlore.dev>
In-Reply-To: <554604@nixpkgs.nixlore.dev>
References: <554604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554604/commits/78d6cf272a11f8c0f40a4fb7866afbc680e5179b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run headless with QT_QPA_PLATFORM=offscreen so the Qt event-loop tests
no longer abort, and skip the two stale-reference tests that fail under
pytest's log capture.

(cherry picked from commit f451d227d28672640ddd9ca96cf6a0e8dd8a74d4)
---
 pkgs/development/python-modules/qasync/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index c1b317c445e2..0897b778ea5d 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -34,10 +34,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qasync" ];
 
-  # crashes the interpreter
-  disabledTestPaths = [
-    "tests/test_qeventloop.py"
-    "tests/test_run.py"
+  env.QT_QPA_PLATFORM = "offscreen";
+
+  disabledTests = [
+    "test_no_stale_reference_as_argument"
+    "test_no_stale_reference_as_result"
   ];
 
   meta = {
