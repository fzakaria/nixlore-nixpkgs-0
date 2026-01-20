From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python311Packages.nbmake: relax darwin timeout
Date: Tue, 20 Jan 2026 10:47:00 +0000
Message-ID: <481916.patch.e230fd19e014@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916/commits/e230fd19e014b1dbfe256f4c277d7ba782cd0231
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nbmake/darwin-timeout.patch               | 20 +++++++++++++++++++
 .../python-modules/nbmake/default.nix         |  4 ++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/nbmake/darwin-timeout.patch

diff --git a/pkgs/development/python-modules/nbmake/darwin-timeout.patch b/pkgs/development/python-modules/nbmake/darwin-timeout.patch
new file mode 100644
index 000000000000..6dde5c422e05
--- /dev/null
+++ b/pkgs/development/python-modules/nbmake/darwin-timeout.patch
@@ -0,0 +1,20 @@
+diff --git a/tests/test_nb_run.py b/tests/test_nb_run.py
+index 44a09f1..b784a05 100644
+--- a/tests/test_nb_run.py
++++ b/tests/test_nb_run.py
+@@ -1,4 +1,5 @@
+ from pathlib import Path
++import sys
+ 
+ import pytest
+ from nbformat import write
+@@ -113,7 +114,8 @@ class TestNotebookRun:
+ 
+     def test_when_import_error_then_fails(self, testdir2: Never):
+         nb = Path(__file__).parent / "resources" / "import_errs.ipynb"
+-        run = NotebookRun(nb, 1, find_import_errors=True)
++        timeout = 5 if sys.platform == "darwin" else 1
++        run = NotebookRun(nb, timeout, find_import_errors=True)
+         res: NotebookResult = run.execute()
+         assert res.error is not None
+         assert "ModuleNotFoundError" in res.error.summary
diff --git a/pkgs/development/python-modules/nbmake/default.nix b/pkgs/development/python-modules/nbmake/default.nix
index f6780ba38981..b00f0d41cef5 100644
--- a/pkgs/development/python-modules/nbmake/default.nix
+++ b/pkgs/development/python-modules/nbmake/default.nix
@@ -49,6 +49,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  patches = [
+    ./darwin-timeout.patch
+  ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
