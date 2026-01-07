From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyface: run tests
Date: Wed, 07 Jan 2026 11:08:26 +0000
Message-ID: <477702.patch.e9829c986832@nixpkgs.nixlore.dev>
In-Reply-To: <477702@nixpkgs.nixlore.dev>
References: <477702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477702/commits/e9829c986832fc98f655363840313a10a2dab556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyface/default.nix         | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyface/default.nix b/pkgs/development/python-modules/pyface/default.nix
index 0ac23c85c6d7..1131e4735939 100644
--- a/pkgs/development/python-modules/pyface/default.nix
+++ b/pkgs/development/python-modules/pyface/default.nix
@@ -9,9 +9,11 @@
   pyqt6,
   pyside2,
   pyside6,
+  pytestCheckHook,
   setuptools,
   traits,
   traitsui,
+  writableTmpDirAsHomeHook,
   wxpython,
 }:
 
@@ -59,7 +61,23 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  doCheck = false; # Needs X server
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  enabledTestPaths = "pyface/tests";
+
+  disabledTestPaths = [
+    # tests need an X server
+    "pyface/tests/test_beep.py"
+    "pyface/tests/test_clipboard.py"
+    "pyface/tests/test_font.py"
+    "pyface/tests/test_image_cache.py"
+    "pyface/tests/test_image_resource.py"
+    "pyface/tests/test_system_metrics.py"
+    "pyface/tests/test_widget.py"
+  ];
 
   pythonImportsCheck = [ "pyface" ];
 
