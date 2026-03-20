From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pince: 0.4.5 -> 0.5
Date: Fri, 20 Mar 2026 13:11:54 +0000
Message-ID: <501635.patch.62663ffaf9ea@nixpkgs.nixlore.dev>
In-Reply-To: <501635@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635/commits/62663ffaf9ea1942ec97f8b45b5b2be03bf3241d
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pince/package.nix        | 118 ++++++++++++++++++++---
 pkgs/by-name/pi/pince/set-gdb-path.patch | 108 ---------------------
 2 files changed, 107 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pince/set-gdb-path.patch

diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index 9a757ae3c59d..2bb72cb7982c 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -9,6 +9,7 @@
 
   cmake,
   makeWrapper,
+  makeDesktopItem,
 
   python3Packages,
   python3,
@@ -16,6 +17,8 @@
   qt6,
   gtk3,
   gobject-introspection,
+
+  coreutils,
 }:
 
 let
@@ -33,8 +36,8 @@ let
     cargoLock.lockFile = ./libptrscan/Cargo.lock;
 
     postPatch = ''
-      cp ${./libptrscan/Cargo.lock} Cargo.lock
-      chmod +w Cargo.lock
+      cp ${./libptrscan/Cargo.lock} Cargo.lock;
+      chmod +w Cargo.lock;
     '';
 
     cargoBuildFlags = [ "-p libptrscan" ];
@@ -76,23 +79,17 @@ in
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pince";
-  version = "0.4.5";
+  version = "0.5";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "korcankaraokcu";
     repo = "PINCE";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NgoZmmcMEPGpIF3IPEIoeRPOwwuxdinBlkeP0P5eVmU=";
+    hash = "sha256-D3IBzsY22GbqezFylvkT7ctthgK1vBgLaGG2Ahxj/fM=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (replaceVars ./set-gdb-path.patch {
-      gdb_exe_path = lib.getExe gdb';
-    })
-  ];
-
   build-system = with python3Packages; [
     setuptools
   ];
@@ -116,6 +113,68 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
+  postPatch = ''
+    if [ "$(grep -c 'typedefs.PATHS.GDB' GUI/Settings/settings.py)" = "1" ]; then
+      substituteInPlace GUI/Settings/settings.py \
+        --replace-fail 'typedefs.PATHS.GDB' 'utils.get_default_gdb_path()';
+    else
+      echo "GUI/Settings/settings.py: expected 1 occurrence of typedefs.PATHS.GDB";
+      exit 1;
+    fi;
+
+    if [ "$(grep -c 'not os.environ.get("APPDIR")' GUI/Widgets/Settings/Settings.py)" = "1" ]; then
+      if [ "$(grep -c 'os.environ.get("APPDIR")' GUI/Widgets/Settings/Settings.py)" = "2" ]; then
+        substituteInPlace GUI/Widgets/Settings/Settings.py \
+          --replace-fail 'not os.environ.get("APPDIR")' 'False' \
+          --replace-fail 'os.environ.get("APPDIR")' 'True';
+      else
+        echo "GUI/Widgets/Settings/Settings.py: expected 2 occurrences of os.environ.get(APPDIR)"
+        exit 1;
+      fi;
+    else
+      echo "GUI/Widgets/Settings/Settings.py: expected 1 occurrence of not os.environ.get(APPDIR)";
+      exit 1;
+    fi;
+
+    if [ "$(grep -c 'os.environ.get("APPDIR")' PINCE.py)" = "3" ]; then
+      substituteInPlace PINCE.py \
+        --replace-fail 'os.environ.get("APPDIR")' 'True';
+    else
+      echo "PINCE.py: expected 3 occurrences of os.environ.get(APPDIR)";
+      exit 1;
+    fi;
+
+    if [ "$(grep -c 'not os.environ.get("APPDIR")' libpince/debugcore.py)" = "1" ]; then
+      substituteInPlace libpince/debugcore.py \
+        --replace-fail 'not os.environ.get("APPDIR")' 'False';
+    else
+      echo "libpince/debugcore.py: expected 1 occurrence of not os.environ.get(APPDIR)";
+      exit 1;
+    fi;
+    if [ "$(grep -c 'return appdir + "/usr/bin/gdb"' libpince/utils.py)" = "1" ]; then
+      substituteInPlace libpince/utils.py \
+        --replace-fail \
+          'def get_default_gdb_path():
+        appdir = os.environ.get("APPDIR")
+        if appdir:
+            return appdir + "/usr/bin/gdb"
+        return typedefs.PATHS.GDB' \
+          'def get_default_gdb_path():
+        return "${lib.getExe gdb'}"';
+    else
+      echo "libpince/utils.py: expected 1 occurrence of get_default_gdb_path body";
+      exit 1;
+    fi;
+
+    if [ "$(grep -c 'AppImage builds' tr/tr.py)" = "1" ]; then
+      substituteInPlace tr/tr.py \
+        --replace-fail 'AppImage builds' 'nixpkgs-based builds';
+    else
+      echo "tr/tr.py: expected 1 occurrence of AppImage builds";
+      exit 1;
+    fi;
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -157,14 +216,51 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mkdir -p $out/lib/pince/
     cp -r GUI i18n libpince media tr AUTHORS COPYING COPYING.CC-BY PINCE.py THANKS $out/lib/pince/
 
+    install -Dm644 media/logo/ozgurozbek/pince_big_transparent.png \
+      $out/share/icons/hicolor/512x512/apps/PINCE.png
+    install -Dm644 media/logo/ozgurozbek/pince_small_transparent.png \
+      $out/share/icons/hicolor/256x256/apps/PINCE.png
+
+
+    install -Dm644 ${makeDesktopItem {
+      name = "pince";
+      desktopName = "PINCE";
+      exec = "pince";
+      icon = "PINCE";
+      terminal = false;
+      categories = [ "Debugger" ];
+    }}/share/applications/pince.desktop \
+      $out/share/applications/pince.desktop
+
     mkdir -p $out/bin
-    ln -s $out/lib/pince/PINCE.py $out/bin/pince
+    ln -s $out/lib/pince/PINCE.py $out/bin/.pince-wrapped
+
+    cat > $out/bin/pince << 'EOF'
+    #!/usr/bin/env bash
+    INNER="$(dirname -- "$(realpath -- "$0")")/.pince-wrapped";
+    if type pkexec &> /dev/null; then
+      ENV=();
+      while IFS= read -r line; do
+        ENV+=("$line");
+      done < <(printenv);
+      pkexec ${coreutils}/bin/env "''${ENV[@]}" "$INNER";
+    elif type sudo &> /dev/null; then
+      sudo -E --preserve-env=PATH PYTHONDONTWRITEBYTECODE=1 "$INNER";
+    else
+      echo "No supported privilege escalation utility found.";
+      exit 1;
+    fi;
+    EOF
+
+    chmod +x $out/bin/pince;
 
     runHook postInstall
   '';
 
   postFixup = ''
+    makeWrapperArgs="$makeWrapperArgs ''${qtWrapperArgs[*]}"
     wrapPythonProgramsIn "$out/lib/pince" "$out ''${pythonPath[*]}"
+    patchShebangs --build $out/bin/pince;
   '';
 
   passthru = {
diff --git a/pkgs/by-name/pi/pince/set-gdb-path.patch b/pkgs/by-name/pi/pince/set-gdb-path.patch
deleted file mode 100644
index d382f3e1c070..000000000000
--- a/pkgs/by-name/pi/pince/set-gdb-path.patch
+++ /dev/null
@@ -1,108 +0,0 @@
-diff --git a/GUI/Settings/settings.py b/GUI/Settings/settings.py
-index 05cf0fa..598ac87 100644
---- a/GUI/Settings/settings.py
-+++ b/GUI/Settings/settings.py
-@@ -118,7 +118,7 @@ def set_default_settings():
-     settings.setValue("bytes_per_scroll", 0x40)
-     settings.endGroup()
-     settings.beginGroup("Debug")
--    settings.setValue("gdb_path", typedefs.PATHS.GDB)
-+    settings.setValue("gdb_path", utils.get_default_gdb_path())
-     settings.setValue("gdb_logging", False)
-     settings.setValue("interrupt_signal", "SIGINT")
-     settings.setValue("handle_signals", json.dumps(default_signals))
-diff --git a/GUI/Widgets/Settings/Settings.py b/GUI/Widgets/Settings/Settings.py
-index 11ae44e..8ca87a1 100644
---- a/GUI/Widgets/Settings/Settings.py
-+++ b/GUI/Widgets/Settings/Settings.py
-@@ -91,7 +91,7 @@ class SettingsDialog(QDialog, Ui_Dialog):
-         self.settings.setValue("MemoryView/show_memory_view_on_stop", self.checkBox_ShowMemoryViewOnStop.isChecked())
-         self.settings.setValue("MemoryView/instructions_per_scroll", self.spinBox_InstructionsPerScroll.value())
-         self.settings.setValue("MemoryView/bytes_per_scroll", self.spinBox_BytesPerScroll.value())
--        if not os.environ.get("APPDIR"):
-+        if False:
-             selected_gdb_path = self.lineEdit_GDBPath.text()
-             if selected_gdb_path != states.gdb_path:
-                 if utilwidgets.InputDialog(self, tr.GDB_RESET).exec():
-@@ -147,7 +147,7 @@ class SettingsDialog(QDialog, Ui_Dialog):
-         self.spinBox_InstructionsPerScroll.setValue(self.settings.value("MemoryView/instructions_per_scroll", type=int))
-         self.spinBox_BytesPerScroll.setValue(self.settings.value("MemoryView/bytes_per_scroll", type=int))
-         self.lineEdit_GDBPath.setText(str(self.settings.value("Debug/gdb_path", type=str)))
--        if os.environ.get("APPDIR"):
-+        if True:
-             self.label_GDBPath.setDisabled(True)
-             self.label_GDBPath.setToolTip(tr.UNUSED_APPIMAGE_SETTING)
-             self.lineEdit_GDBPath.setDisabled(True)
-diff --git a/PINCE.py b/PINCE.py
-index aa5da2f..b356458 100644
---- a/PINCE.py
-+++ b/PINCE.py
-@@ -334,7 +334,7 @@ class MainForm(QMainWindow, MainWindow):
- 
-         settings.init_settings()
-         self.settings_changed()
--        if os.environ.get("APPDIR"):
-+        if True:
-             gdb_path = utils.get_default_gdb_path()
-         else:
-             gdb_path = states.gdb_path
-@@ -1426,7 +1426,7 @@ class MainForm(QMainWindow, MainWindow):
- 
-     # Returns: a bool value indicates whether the operation succeeded.
-     def attach_to_pid(self, pid: int):
--        attach_result = debugcore.attach(pid, states.gdb_path)
-+        attach_result = debugcore.attach(pid, utils.get_default_gdb_path())
-         if attach_result == typedefs.ATTACH_RESULT.SUCCESSFUL:
-             settings.apply_after_init()
-             scanmem.pid(pid)
-@@ -1524,7 +1524,7 @@ class MainForm(QMainWindow, MainWindow):
-         self.flashAttachButtonTimer.start(100)
-         self.label_SelectedProcess.setText(tr.NO_PROCESS_SELECTED)
-         self.memory_view_window.setWindowTitle(tr.NO_PROCESS_SELECTED)
--        if os.environ.get("APPDIR"):
-+        if True:
-             gdb_path = utils.get_default_gdb_path()
-         else:
-             gdb_path = states.gdb_path
-diff --git a/libpince/debugcore.py b/libpince/debugcore.py
-index 987762f..9779120 100644
---- a/libpince/debugcore.py
-+++ b/libpince/debugcore.py
-@@ -498,7 +498,7 @@ def init_gdb(gdb_path=utils.get_default_gdb_path()):
-     status_thread.start()
-     gdb_initialized = True
-     set_logging(False)
--    if not is_appimage:
-+    if False:
-         send_command("source ./gdbinit_venv")
-     set_pince_paths()
-     send_command("source " + utils.get_user_path(typedefs.USER_PATHS.GDBINIT))
-diff --git a/libpince/utils.py b/libpince/utils.py
-index 604aeb3..0569a7e 100644
---- a/libpince/utils.py
-+++ b/libpince/utils.py
-@@ -881,10 +881,7 @@ def get_user_path(user_path):
- 
- 
- def get_default_gdb_path():
--    appdir = os.environ.get("APPDIR")
--    if appdir:
--        return appdir + "/usr/bin/gdb"
--    return typedefs.PATHS.GDB
-+    return "@gdb_exe_path@"
- 
- 
- def execute_script(file_path):
-diff --git a/tr/tr.py b/tr/tr.py
-index 81e156c..74aef4c 100644
---- a/tr/tr.py
-+++ b/tr/tr.py
-@@ -148,7 +148,7 @@ class TranslationConstants(QObject):
-         r"\[asdf\] --> search for opcodes that contain [asdf]"
-     )
-     SEPARATE_PROCESSES_WITH = QT_TR_NOOP("Separate processes with {}")
--    UNUSED_APPIMAGE_SETTING = QT_TR_NOOP("This setting is unused in AppImage builds")
-+    UNUSED_APPIMAGE_SETTING = QT_TR_NOOP("This setting is unused in nixpkgs-based builds")
-     SELECT_GDB_BINARY = QT_TR_NOOP("Select the gdb binary")
-     QUIT_SESSION_CRASH = QT_TR_NOOP("Quitting current session will crash PINCE")
-     CONT_SESSION_CRASH = QT_TR_NOOP("Use global hotkeys or the commands 'interrupt' and 'c&' to stop/run the inferior")
