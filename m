From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] angr-management: 9.2.154 -> 10.0.4
Date: Thu, 20 Aug 2026 23:03:18 +0000
Message-ID: <554851.patch.d61670d2b50b@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/d61670d2b50bda0a01b33b4fea8a597aa65bbc49
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the GUI and its dependencies together with the angr stack. Fix Qt wrapping and add a headless window and launcher smoke test.

https://github.com/angr/angr-management/releases/tag/v10.0.4

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/an/angr-management/package.nix   | 113 ++++++++++++------
 .../by-name/an/angr-management/tests/smoke.py |  52 ++++++++
 2 files changed, 128 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/an/angr-management/tests/smoke.py

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 28037d583dfd..34082b9986f5 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -1,66 +1,104 @@
 {
   lib,
   fetchFromGitHub,
-  python312,
+  fontconfig,
   libxcb-cursor,
+  python3,
+  qt6,
+  runCommand,
 }:
 
-python312.pkgs.buildPythonApplication (finalAttrs: {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "angr-management";
-  version = "9.2.154";
+  # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
+  # nixpkgs-update: no auto update
+  version = "10.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZaQRXCt6u5FGApiXTToJdIXBnBLv3emo13YG5ip0lJA=";
+    hash = "sha256-jK1ctIiLHUbZZs5A9lWF2Jsl8y91LrB4RAK2NAsQSHM=";
   };
 
   pythonRelaxDeps = [
-    "angr"
     "binsync"
     "qtawesome"
   ];
+  pythonRemoveDeps = [ "PySide6-Essentials" ];
 
-  buildInputs = [ libxcb-cursor ];
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
-  build-system = with python312.pkgs; [ setuptools ];
+  buildInputs = [
+    libxcb-cursor
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies =
-    with python312.pkgs;
-    (
-      [
-        # requirements from setup.cfg
-        angr
-        bidict
-        binsync
-        ipython
-        pyqodeng-angr
-        pyside6
-        pyside6-qtads
-        qtawesome
-        qtpy
-        requests
-        rpyc
-        thefuzz
-        tomlkit
-        # requirements from setup.cfg -- vendorized qtconsole package
-        ipykernel
-        jupyter-client
-        jupyter-core
-        packaging
-        pygments
-        pyzmq
-        traitlets
-      ]
-      ++ angr.optional-dependencies.angrdb
-      ++ requests.optional-dependencies.socks
-      ++ thefuzz.optional-dependencies.speedup
-    );
+    with python3.pkgs;
+    [
+      angr
+      bidict
+      binsync
+      cle
+      ipython
+      pyside6
+      pyside6-qtads
+      pyqodeng
+      (qtawesome.override { pyqt6 = pyside6; })
+      (qtconsole.override { pyqt6 = pyside6; })
+      qtpy
+      requests
+      rpyc
+      thefuzz
+      tomlkit
+    ]
+    ++ angr.optional-dependencies.angrdb
+    ++ requests.optional-dependencies.socks
+    ++ thefuzz.optional-dependencies.speedup;
 
   pythonImportsCheck = [ "angrmanagement" ];
 
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(--set-default QT_API pyside6)
+    makeWrapperArgs+=(--set-default FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf")
+  '';
+
+  passthru.tests.smoke =
+    runCommand "angr-management-smoke-test"
+      {
+        __structuredAttrs = true;
+        nativeBuildInputs = [
+          (python3.withPackages (_: finalAttrs.finalPackage.dependencies))
+        ];
+      }
+      ''
+        export CI=1
+        export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
+        export HOME="$TMPDIR"
+        export PYTHONPATH=${finalAttrs.finalPackage}/${python3.sitePackages}
+        export QT_API=pyside6
+        export QT_QPA_PLATFORM=offscreen
+        python ${./tests/smoke.py} ${finalAttrs.version}
+
+        set +e
+        timeout 5s ${finalAttrs.finalPackage}/bin/angr-management >launcher.log 2>&1
+        launcher_status=$?
+        set -e
+        if [ "$launcher_status" -ne 124 ]; then
+          cat launcher.log
+          exit 1
+        fi
+
+        touch "$out"
+      '';
+
   meta = {
     description = "Graphical binary analysis tool powered by the angr binary analysis platform";
     homepage = "https://github.com/angr/angr-management";
@@ -71,5 +109,6 @@ python312.pkgs.buildPythonApplication (finalAttrs: {
       scoder12
     ];
     mainProgram = "angr-management";
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/an/angr-management/tests/smoke.py b/pkgs/by-name/an/angr-management/tests/smoke.py
new file mode 100644
index 000000000000..daf331edf5b1
--- /dev/null
+++ b/pkgs/by-name/an/angr-management/tests/smoke.py
@@ -0,0 +1,52 @@
+import sys
+from importlib.metadata import version
+
+import angr
+import angrmanagement
+import binsync
+import declib
+import pyqodeng
+import PySide6QtAds
+import qtawesome
+import qtconsole
+import qtpy
+from angrmanagement.logic import GlobalInfo
+from angrmanagement.ui.main_window import MainWindow
+from declib.api.type_parser import CTypeParser
+from PySide6 import QtCore
+from PySide6.QtWidgets import QApplication
+
+expected_version = sys.argv[1]
+
+assert version("angr") == expected_version
+assert version("angr-management") == expected_version
+assert angr.__version__ == angrmanagement.__version__ == expected_version
+assert qtpy.API_NAME == "PySide6"
+assert QtCore.qVersion()
+assert PySide6QtAds.__file__
+assert all(
+    module.__file__ for module in (binsync, declib, pyqodeng, qtawesome, qtconsole)
+)
+
+# Validate compatibility with nixpkgs' pycparser 3.
+parsed = CTypeParser().parse_type("unsigned long *")
+assert parsed.is_ptr and parsed.type == "unsigned long"
+
+app = QApplication([])
+assert app.platformName() == "offscreen"
+
+GlobalInfo.gui_thread = QtCore.QThread.currentThread()
+window = MainWindow(app=app, show=False, use_daemon=False, use_mcp=False)
+assert window.windowTitle() == "angr management"
+assert window.workspace is not None
+assert window.menuBar() is not None
+
+window.show()
+app.processEvents()
+assert window.isVisible()
+window.close()
+app.processEvents()
+assert not window.isVisible()
+app.quit()
+
+print("angr-management dependencies, PySide6/QtAds, declib, and MainWindow: OK")
