From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qasync: fix build
Date: Mon, 27 Jul 2026 12:35:19 +0000
Message-ID: <546289.patch.f451d227d286@nixpkgs.nixlore.dev>
In-Reply-To: <546289@nixpkgs.nixlore.dev>
References: <546289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546289/commits/f451d227d28672640ddd9ca96cf6a0e8dd8a74d4
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run headless with QT_QPA_PLATFORM=offscreen so the Qt event-loop tests
no longer abort, and skip the two stale-reference tests that fail under
pytest's log capture.
---
 pkgs/development/python-modules/qasync/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index db54bb345ed2..47f36aca596d 100644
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
