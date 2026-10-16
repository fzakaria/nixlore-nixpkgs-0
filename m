From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rimsort: 1.14.1 -> 1.17.1, add twstagg as maintainer, drop patches for upstream env hooks
Date: Fri, 16 Oct 2026 17:04:29 +0000
Message-ID: <574912.patch.39fc598c3fb4@nixpkgs.nixlore.dev>
In-Reply-To: <574912@nixpkgs.nixlore.dev>
References: <574912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574912/commits/39fc598c3fb4f32bf626b23d5dce1b53c182714e
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream v1.16.0 adds packager env hooks (RIMSORT_LAUNCH_PREFIX,
RIMSORT_TODDS_PATH) plus the runner-panel fix for wrapped programs,
so the replaceVars patches for todds and steam-run are no longer
needed. The Steamworks SDK libraries are now vendored in-tree under
libs/, dropping the steamworksSrc fetchzip from web.archive.org.

v1.17.0 adapts Qt object lifetimes to PySide6 6.12 and bumps the
dependency, keeping the test suite green against nixpkgs' Qt 6.12.

v1.17.1 is a hotfix by Adda0 restoring drag-and-drop functionality
broken under Qt 6.12.

Re-enable the three tests that only failed because the patches
hard-coded executable paths; upstream runs them unpatched. Ship a
version.xml so the app reports its version instead of "Unknown
version" (mirrors the upstream flake package).

https://github.com/RimSort/RimSort/releases/tag/v1.17.1

Assisted-by: Bob:Qwen3.8-Flash-Yamz
---
 pkgs/by-name/ri/rimsort/package.nix      | 38 ++++-----
 pkgs/by-name/ri/rimsort/steam-run.patch  | 99 ------------------------
 pkgs/by-name/ri/rimsort/todds-path.patch | 17 ----
 3 files changed, 14 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/by-name/ri/rimsort/steam-run.patch
 delete mode 100644 pkgs/by-name/ri/rimsort/todds-path.patch

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 573e02a9f6c7..fb2bddff62cb 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -4,34 +4,27 @@
   python3Packages,
   qt6,
   fetchFromGitHub,
-  fetchzip,
   makeBinaryWrapper,
   nix-update-script,
 
   makeDesktopItem,
   copyDesktopItems,
-  replaceVars,
 
   todds,
   steam,
 }:
 let
   pname = "rimsort";
-  version = "1.14.1";
+  version = "1.17.1";
 
   src = fetchFromGitHub {
     owner = "RimSort";
     repo = "RimSort";
     tag = "v${version}";
-    hash = "sha256-zS5RbJRk7tk9/3EI+Q2FfAOMOMuL8fYp/IPjTy882Mk=";
+    hash = "sha256-GtXzpJlA4x4fpEq+Ku6ObmzTUNWk7cVQP93P4NkdknU=";
     fetchSubmodules = true;
   };
 
-  steamworksSrc = fetchzip {
-    url = "https://web.archive.org/web/20250527013243/https://partner.steamgames.com/downloads/steamworks_sdk_162.zip"; # Steam sometimes requires auth to download.
-    hash = "sha256-yDA92nGj3AKTNI4vnoLaa+7mDqupQv0E4YKRRUWqyZw=";
-  };
-
   steamfiles = python3Packages.buildPythonPackage {
     pname = "steamfiles";
     inherit version;
@@ -62,18 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -r ${finalAttrs.src} source
     chmod -R 755 source
-    cp ${steamworksSrc}/redistributable_bin/linux64/libsteam_api.so source/
 
     runHook postUnpack
   '';
 
   sourceRoot = "source";
 
-  patches = [
-    (replaceVars ./todds-path.patch { inherit todds; })
-    (replaceVars ./steam-run.patch { inherit steam-run; })
-  ];
-
   nativeBuildInputs = [
     makeBinaryWrapper
     copyDesktopItems
@@ -143,13 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
     "tests/utils/test_privatebin.py"
   ];
 
-  disabledTests = [
-    # Works with hard-coded executable paths.
-    "test_execute_calls_runner_when_binary_exists"
-    "test_execute_shows_error_when_binary_missing"
-    "test_download_mods_sets_console_log_path"
-  ];
-
   pytestFlags = [ "--doctest-modules" ];
 
   desktopItems = [
@@ -172,6 +152,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin
 
+    # AppInfo reads the displayed version from version.xml
+    # (the release workflow writes it for the other builds)
+    cat > $out/lib/rimsort/version.xml <<EOF
+    <version>
+      <version>${version}</version>
+    </version>
+    EOF
+
     install -D ./themes/default-icons/AppIcon_a.png $out/share/icons/hicolor/512x512/apps/rimsort.png
 
     runHook postInstall
@@ -185,6 +173,8 @@ stdenv.mkDerivation (finalAttrs: {
       --chdir $out/lib/rimsort \
       --prefix PYTHONPATH : "$PYTHONPATH" \
       --set RIMSORT_DISABLE_UPDATER 1 \
+      --set RIMSORT_LAUNCH_PREFIX ${steam-run}/bin/steam-run \
+      --set RIMSORT_TODDS_PATH ${todds}/bin/todds \
       "''${qtWrapperArgs[@]}"
   '';
 
@@ -201,14 +191,14 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/RimSort/RimSort";
     license = with lib.licenses; [
       gpl3Only
-      # For libsteam_api.so
+      # For vendored libs/libsteam_api.so
       valveSDK
     ];
     maintainers = with lib.maintainers; [
       adda
+      twstagg
     ];
     mainProgram = "rimsort";
-    # steamworksSrc is x86_64-linux only
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/ri/rimsort/steam-run.patch b/pkgs/by-name/ri/rimsort/steam-run.patch
deleted file mode 100644
index 0aa287d8ac82..000000000000
--- a/pkgs/by-name/ri/rimsort/steam-run.patch
+++ /dev/null
@@ -1,99 +0,0 @@
-From fa9420a311df176c887c6eb667068c16ffcd1eb7 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?David=20Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
-Date: Fri, 5 Jun 2026 10:02:54 +0200
-Subject: [PATCH] fix(steam-run): Run the game and SteamCMD through Nix-resolved steam-run
-
----
- app/utils/generic.py                |  3 +++
- app/utils/steam/steamcmd/wrapper.py |  4 ++--
- app/windows/runner_panel.py         | 20 +++++++++++++++-----
- 3 files changed, 20 insertions(+), 7 deletions(-)
-
-diff --git a/app/utils/generic.py b/app/utils/generic.py
-index 379d7da..1bba282 100644
---- a/app/utils/generic.py
-+++ b/app/utils/generic.py
-@@ -346,6 +346,9 @@ def launch_game_process(game_install_path: Path, run_args: str = "") -> None:
-         f"Launching the game with subprocess.Popen(): `{executable_path}` "
-         f"with env_vars: {list(env_vars.keys())}, wrappers: {wrapper_commands}, args: {game_args}"
-     )
-+    if sys.platform == "linux":
-+        game_args = [executable_path] + game_args
-+        executable_path = "@steam-run@/bin/steam-run"
-     pid, popen_args = launch_process(
-         executable_path,
-         game_args,
-diff --git a/app/utils/steam/steamcmd/wrapper.py b/app/utils/steam/steamcmd/wrapper.py
-index 83d9b26..8039efa 100644
---- a/app/utils/steam/steamcmd/wrapper.py
-+++ b/app/utils/steam/steamcmd/wrapper.py
-@@ -404,8 +404,8 @@ class SteamcmdInterface:
-         runner.message(f"Compiled & using script: {script_path}")
-         runner._steamcmd_console_log_path = str(self.console_log_path)
-         runner.execute(
--            self.steamcmd,
--            [f'+runscript "{script_path}"'],
-+            "@steam-run@/bin/steam-run",
-+            [self.steamcmd, f'+runscript "{script_path}"'],
-             total,
-             environment=runner._steamcmd_environment,
-         )
-diff --git a/app/windows/runner_panel.py b/app/windows/runner_panel.py
-index 6a40435..6cf2ee0 100644
---- a/app/windows/runner_panel.py
-+++ b/app/windows/runner_panel.py
-@@ -338,6 +338,10 @@ class RunnerPanel(QWidget):
-         self.process_last_args = args
-         self.process_last_environment = dict(environment) if environment else None
- 
-+        # SteamCMD is launched through the Nix steam-run FHS wrapper, so the
-+        # SteamCMD executable is the first argument instead of the program.
-+        is_steamcmd = "steamcmd" in command or any("steamcmd" in arg for arg in args)
-+
-         # Show control buttons
-         self.restart_process_button.show()
-         self.kill_process_button.show()
-@@ -356,7 +360,7 @@ class RunnerPanel(QWidget):
-         if progress_bar is not None:
-             self.progress_bar.show()
-             self.progress_bar.setValue(0)
--            if progress_bar > 0 and "steamcmd" in command:
-+            if progress_bar > 0 and is_steamcmd:
-                 self.progress_bar.setRange(0, progress_bar)
-                 self.progress_bar.setFormat("%v/%m")
- 
-@@ -364,7 +368,7 @@ class RunnerPanel(QWidget):
-         if not self.todds_dry_run_support:
-             self.message(f"\nExecuting command:\n{command} {' '.join(args)}\n\n")
- 
--        if "steamcmd" in command and self._steamcmd_console_log_path:
-+        if is_steamcmd and self._steamcmd_console_log_path:
-             self._start_steamcmd_log_tail()
- 
-         # Start the process
-@@ -526,7 +530,11 @@ class RunnerPanel(QWidget):
-             return False
-         if self.process.state() != QProcess.ProcessState.Running:
-             return False
--        return program_name in self.process.program()
-+        if program_name in self.process.program():
-+            return True
-+        # The program may be the Nix steam-run FHS wrapper, which receives the
-+        # real executable as its first argument.
-+        return any(program_name in argument for argument in self.process.arguments())
- 
-     def _handle_steamcmd_output(self, line: str) -> bool:
-         """
-@@ -682,8 +690,10 @@ class RunnerPanel(QWidget):
- 
-         # Re-wire the finished signal before starting the new process.
-         self.process = QProcess(self)
--        self.process.setProgram(self._steamcmd_executable)
--        self.process.setArguments([f'+runscript "{script_path}"'])
-+        self.process.setProgram("@steam-run@/bin/steam-run")
-+        self.process.setArguments(
-+            [self._steamcmd_executable, f'+runscript "{script_path}"']
-+        )
-         self._apply_process_environment(self.process, self._steamcmd_environment)
-         self.process.setProcessChannelMode(QProcess.ProcessChannelMode.MergedChannels)
-         self.process.readyReadStandardError.connect(self.handle_output)
diff --git a/pkgs/by-name/ri/rimsort/todds-path.patch b/pkgs/by-name/ri/rimsort/todds-path.patch
deleted file mode 100644
index 0174a2954b2e..000000000000
--- a/pkgs/by-name/ri/rimsort/todds-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/app/utils/todds/wrapper.py b/app/utils/todds/wrapper.py
-index a239fe0..3375b70 100644
---- a/app/utils/todds/wrapper.py
-+++ b/app/utils/todds/wrapper.py
-@@ -66,11 +66,7 @@ class ToddsInterface:
-         :param todds_arguments: list of todds args to be passed to the todds executable
-         """
- 
--        if self.system == "Windows":
--            todds_executable = "todds.exe"
--        else:
--            todds_executable = "todds"
--        todds_exe_path = str(AppInfo().application_folder / "todds" / todds_executable)
-+        todds_exe_path = "@todds@/bin/todds"
-         logger.info("Checking for todds...")
-         if os.path.exists(todds_exe_path):
-             logger.debug(f"Found todds executable at: {todds_exe_path}")
