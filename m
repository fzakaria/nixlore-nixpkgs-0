From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Fri, 20 Mar 2026 20:11:53 +0000
Message-ID: <501635.c4100722916@nixpkgs.nixlore.dev>
In-Reply-To: <501635@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#issuecomment-4100722916
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> diff --git a/pkgs/by-name/pi/pince/set-gdb-path.patch b/pkgs/by-name/pi/pince/set-gdb-path.patch
> index d382f3e1c070..4a174be7a47d 100644
> --- a/pkgs/by-name/pi/pince/set-gdb-path.patch
> +++ b/pkgs/by-name/pi/pince/set-gdb-path.patch
> @@ -1,5 +1,5 @@
>  diff --git a/GUI/Settings/settings.py b/GUI/Settings/settings.py
> -index 05cf0fa..598ac87 100644
> +index 40e5d08ce9b1..6df04e2a13e9 100644
>  --- a/GUI/Settings/settings.py
>  +++ b/GUI/Settings/settings.py
>  @@ -118,7 +118,7 @@ def set_default_settings():
> @@ -12,7 +12,7 @@ index 05cf0fa..598ac87 100644
>       settings.setValue("interrupt_signal", "SIGINT")
>       settings.setValue("handle_signals", json.dumps(default_signals))
>  diff --git a/GUI/Widgets/Settings/Settings.py b/GUI/Widgets/Settings/Settings.py
> -index 11ae44e..8ca87a1 100644
> +index aa975a34914e..7ed8fb1e903d 100644
>  --- a/GUI/Widgets/Settings/Settings.py
>  +++ b/GUI/Widgets/Settings/Settings.py
>  @@ -91,7 +91,7 @@ class SettingsDialog(QDialog, Ui_Dialog):
> @@ -34,28 +34,28 @@ index 11ae44e..8ca87a1 100644
>               self.label_GDBPath.setToolTip(tr.UNUSED_APPIMAGE_SETTING)
>               self.lineEdit_GDBPath.setDisabled(True)
>  diff --git a/PINCE.py b/PINCE.py
> -index aa5da2f..b356458 100644
> +index a9322bfd326b..8b15a896b0d4 100755
>  --- a/PINCE.py
>  +++ b/PINCE.py
> -@@ -334,7 +334,7 @@ class MainForm(QMainWindow, MainWindow):
> +@@ -321,7 +321,7 @@ class MainForm(QMainWindow, MainWindow):
> +         self.memory_view_window = MemoryViewWindowForm(self)
> +         self.session_notes = SessionNotesWidget(None)
>   
> -         settings.init_settings()
> -         self.settings_changed()
>  -        if os.environ.get("APPDIR"):
>  +        if True:
>               gdb_path = utils.get_default_gdb_path()
>           else:
>               gdb_path = states.gdb_path
> -@@ -1426,7 +1426,7 @@ class MainForm(QMainWindow, MainWindow):
> +@@ -1415,7 +1415,7 @@ class MainForm(QMainWindow, MainWindow):
>   
>       # Returns: a bool value indicates whether the operation succeeded.
>       def attach_to_pid(self, pid: int):
> --        attach_result = debugcore.attach(pid, states.gdb_path)
> -+        attach_result = debugcore.attach(pid, utils.get_default_gdb_path())
> -         if attach_result == typedefs.ATTACH_RESULT.SUCCESSFUL:
> -             settings.apply_after_init()
> -             scanmem.pid(pid)
> -@@ -1524,7 +1524,7 @@ class MainForm(QMainWindow, MainWindow):
> +-        if os.environ.get("APPDIR"):
> ++        if True:
> +             gdb_path = utils.get_default_gdb_path()
> +         else:
> +             gdb_path = states.gdb_path
> +@@ -1518,7 +1518,7 @@ class MainForm(QMainWindow, MainWindow):
>           self.flashAttachButtonTimer.start(100)
>           self.label_SelectedProcess.setText(tr.NO_PROCESS_SELECTED)
>           self.memory_view_window.setWindowTitle(tr.NO_PROCESS_SELECTED)
> @@ -65,23 +65,23 @@ index aa5da2f..b356458 100644
>           else:
>               gdb_path = states.gdb_path
>  diff --git a/libpince/debugcore.py b/libpince/debugcore.py
> -index 987762f..9779120 100644
> +index b8e1e9a02c5d..44f7e8d78e3d 100644
>  --- a/libpince/debugcore.py
>  +++ b/libpince/debugcore.py
> -@@ -498,7 +498,7 @@ def init_gdb(gdb_path=utils.get_default_gdb_path()):
> +@@ -542,7 +542,7 @@ def init_gdb(gdb_path=utils.get_default_gdb_path()):
>       status_thread.start()
>       gdb_initialized = True
>       set_logging(False)
> --    if not is_appimage:
> +-    if not os.environ.get("APPDIR"):
>  +    if False:
>           send_command("source ./gdbinit_venv")
>       set_pince_paths()
>       send_command("source " + utils.get_user_path(typedefs.USER_PATHS.GDBINIT))
>  diff --git a/libpince/utils.py b/libpince/utils.py
> -index 604aeb3..0569a7e 100644
> +index c30349abd5d6..5a92f6da50cc 100644
>  --- a/libpince/utils.py
>  +++ b/libpince/utils.py
> -@@ -881,10 +881,7 @@ def get_user_path(user_path):
> +@@ -924,10 +924,7 @@ def get_user_path(user_path):
>   
>   
>   def get_default_gdb_path():
> @@ -94,7 +94,7 @@ index 604aeb3..0569a7e 100644
>   
>   def execute_script(file_path):
>  diff --git a/tr/tr.py b/tr/tr.py
> -index 81e156c..74aef4c 100644
> +index 572de183eeeb..5f3463064029 100644
>  --- a/tr/tr.py
>  +++ b/tr/tr.py
>  @@ -148,7 +148,7 @@ class TranslationConstants(QObject):
> ```
> 
> This should fix the build

thank you, I've been busy with work.

I think I might rework this to just a nix string replace, patches don't carry over to new version well as the lines and hashes change.
