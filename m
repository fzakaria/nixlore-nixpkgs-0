From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] protontricks: move to by-name
Date: Sun, 16 Nov 2025 16:52:12 +0000
Message-ID: <462296.patch.b21e3d6d41da@nixpkgs.nixlore.dev>
In-Reply-To: <462296@nixpkgs.nixlore.dev>
References: <462296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462296/commits/b21e3d6d41da37ebb02cb7bf84958677dc939171
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protontricks/package.nix      | 86 ++++++++++++++++++
 pkgs/by-name/pr/protontricks/steam-run.patch  | 65 ++++++++++++++
 .../protontricks/default.nix                  | 90 -------------------
 .../protontricks/steam-run.patch              | 65 --------------
 pkgs/top-level/all-packages.nix               |  5 --
 5 files changed, 151 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/by-name/pr/protontricks/package.nix
 create mode 100644 pkgs/by-name/pr/protontricks/steam-run.patch
 delete mode 100644 pkgs/tools/package-management/protontricks/default.nix
 delete mode 100644 pkgs/tools/package-management/protontricks/steam-run.patch

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
new file mode 100644
index 000000000000..190e3057f97d
--- /dev/null
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  replaceVars,
+  writeShellScript,
+  steam-run-free,
+  fetchpatch2,
+  winetricks,
+  yad,
+  nix-update-script,
+  extraCompatPaths ? "",
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "protontricks";
+  version = "1.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Matoking";
+    repo = "protontricks";
+    tag = version;
+    hash = "sha256-6z6J31EBXf0FU3fWjjg3dX7OAOiN9Z3ONdKIweJiZBY=";
+  };
+
+  patches = [
+    # Use steam-run to run Proton binaries
+    (replaceVars ./steam-run.patch {
+      steamRun = lib.getExe steam-run-free;
+      bash = writeShellScript "steam-run-bash" ''
+        exec ${lib.getExe steam-run-free} bash "$@"
+      '';
+    })
+
+    # Revert vendored vdf since our vdf includes `appinfo.vdf` v29 support
+    (fetchpatch2 {
+      url = "https://github.com/Matoking/protontricks/commit/4198b7ea82369a91e3084d6e185f9b370f78eaec.patch";
+      revert = true;
+      hash = "sha256-1U/LiAliKtk3ygbIBsmoavXN0RSykiiegtml+bO8CnI=";
+    })
+  ];
+
+  build-system = with python3Packages; [ setuptools-scm ];
+
+  dependencies = with python3Packages; [
+    vdf
+    pillow
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        winetricks
+        yad
+      ]
+    }"
+    # Steam Runtime does not work outside of steam-run, so don't use it
+    "--set STEAM_RUNTIME 0"
+  ]
+  ++ lib.optional (extraCompatPaths != "") "--set STEAM_EXTRA_COMPAT_TOOLS_PATHS ${extraCompatPaths}";
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  # From 1.6.0 release notes (https://github.com/Matoking/protontricks/releases/tag/1.6.0):
+  # In most cases the script is unnecessary and should be removed as part of the packaging process.
+  postInstall = ''
+    rm "$out/bin/protontricks-desktop-install"
+  '';
+
+  pythonImportsCheck = [ "protontricks" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Simple wrapper for running Winetricks commands for Proton-enabled games";
+    homepage = "https://github.com/Matoking/protontricks";
+    changelog = "https://github.com/Matoking/protontricks/blob/${src.tag}/CHANGELOG.md";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ kira-bruneau ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/pr/protontricks/steam-run.patch b/pkgs/by-name/pr/protontricks/steam-run.patch
new file mode 100644
index 000000000000..8f8f921ec7a6
--- /dev/null
+++ b/pkgs/by-name/pr/protontricks/steam-run.patch
@@ -0,0 +1,65 @@
+diff --git a/src/protontricks/data/scripts/bwrap_launcher.sh b/src/protontricks/data/scripts/bwrap_launcher.sh
+index 922c59d..54742a4 100644
+--- a/src/protontricks/data/scripts/bwrap_launcher.sh
++++ b/src/protontricks/data/scripts/bwrap_launcher.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ # Helper script
+ set -o errexit
+ 
+diff --git a/src/protontricks/data/scripts/wine_launch.sh b/src/protontricks/data/scripts/wine_launch.sh
+index 1b0a0ce..127f13e 100644
+--- a/src/protontricks/data/scripts/wine_launch.sh
++++ b/src/protontricks/data/scripts/wine_launch.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ # Helper script created by Protontricks to run Wine binaries using Steam Runtime
+ set -o errexit
+ 
+diff --git a/src/protontricks/data/scripts/wineserver_keepalive.sh b/src/protontricks/data/scripts/wineserver_keepalive.sh
+index 8168dae..cb3e7d9 100644
+--- a/src/protontricks/data/scripts/wineserver_keepalive.sh
++++ b/src/protontricks/data/scripts/wineserver_keepalive.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ # A simple keepalive script that will ensure a wineserver process is kept alive
+ # for the duration of the Protontricks session.
+ # This is accomplished by launching a simple Windows batch script that will
+diff --git a/src/protontricks/util.py b/src/protontricks/util.py
+index 0c7de98..afea7e4 100644
+--- a/src/protontricks/util.py
++++ b/src/protontricks/util.py
+@@ -99,7 +99,7 @@ def get_host_library_paths():
+     # Since that command is unavailable with newer Steam Runtime releases,
+     # do it ourselves here.
+     result = run(
+-        ["/sbin/ldconfig", "-XNv"],
++        ["@steamRun@", "/sbin/ldconfig", "-XNv"],
+         check=True, stdout=PIPE, stderr=PIPE
+     )
+     lines = result.stdout.decode("utf-8").split("\n")
+diff --git a/tests/conftest.py b/tests/conftest.py
+index fdb44ed..4758799 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -175,7 +175,7 @@ def steam_runtime_dir(steam_dir):
+     """
+     (steam_dir.parent / "root" / "ubuntu12_32" / "steam-runtime").mkdir(parents=True)
+     (steam_dir.parent / "root" / "ubuntu12_32" / "steam-runtime" / "run.sh").write_text(
+-        "#!/bin/bash\n"
++        "#!/bin/sh\n"
+         """if [ "$1" = "--print-steam-runtime-library-paths" ]; then\n"""
+         "    echo 'fake_steam_runtime/lib:fake_steam_runtime/lib64'\n"
+         "fi"
+@@ -768,7 +768,7 @@ def xdg_user_dir_bin(home_dir):
+     # Only mock PICTURES and DOWNLOAD; mocking everything isn't necessary
+     # for the tests.
+     (home_dir / ".local" / "bin" / "xdg-user-dir").write_text(
+-        '#!/bin/bash\n'
++        '#!/bin/sh\n'
+         'if [[ "$1" == "PICTURES" ]]; then\n'
+         '    echo "$HOME/Pictures"\n'
+         'elif [[ "$1" == "DOWNLOAD" ]]; then\n'
diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
deleted file mode 100644
index 0d09dbff1778..000000000000
--- a/pkgs/tools/package-management/protontricks/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  replaceVars,
-  writeShellScript,
-  steam-run,
-  fetchpatch2,
-  setuptools-scm,
-  vdf,
-  pillow,
-  winetricks,
-  yad,
-  pytestCheckHook,
-  nix-update-script,
-  extraCompatPaths ? "",
-}:
-
-buildPythonApplication rec {
-  pname = "protontricks";
-  version = "1.13.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Matoking";
-    repo = "protontricks";
-    tag = version;
-    hash = "sha256-6z6J31EBXf0FU3fWjjg3dX7OAOiN9Z3ONdKIweJiZBY=";
-  };
-
-  patches = [
-    # Use steam-run to run Proton binaries
-    (replaceVars ./steam-run.patch {
-      steamRun = lib.getExe steam-run;
-      bash = writeShellScript "steam-run-bash" ''
-        exec ${lib.getExe steam-run} bash "$@"
-      '';
-    })
-
-    # Revert vendored vdf since our vdf includes `appinfo.vdf` v29 support
-    (fetchpatch2 {
-      url = "https://github.com/Matoking/protontricks/commit/4198b7ea82369a91e3084d6e185f9b370f78eaec.patch";
-      revert = true;
-      hash = "sha256-1U/LiAliKtk3ygbIBsmoavXN0RSykiiegtml+bO8CnI=";
-    })
-  ];
-
-  build-system = [ setuptools-scm ];
-
-  dependencies = [
-    vdf
-    pillow
-  ];
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        winetricks
-        yad
-      ]
-    }"
-    # Steam Runtime does not work outside of steam-run, so don't use it
-    "--set STEAM_RUNTIME 0"
-  ]
-  ++ lib.optional (extraCompatPaths != "") "--set STEAM_EXTRA_COMPAT_TOOLS_PATHS ${extraCompatPaths}";
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # From 1.6.0 release notes (https://github.com/Matoking/protontricks/releases/tag/1.6.0):
-  # In most cases the script is unnecessary and should be removed as part of the packaging process.
-  postInstall = ''
-    rm "$out/bin/protontricks-desktop-install"
-  '';
-
-  pythonImportsCheck = [ "protontricks" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Simple wrapper for running Winetricks commands for Proton-enabled games";
-    homepage = "https://github.com/Matoking/protontricks";
-    changelog = "https://github.com/Matoking/protontricks/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ kira-bruneau ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-  };
-}
diff --git a/pkgs/tools/package-management/protontricks/steam-run.patch b/pkgs/tools/package-management/protontricks/steam-run.patch
deleted file mode 100644
index 8f8f921ec7a6..000000000000
--- a/pkgs/tools/package-management/protontricks/steam-run.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-diff --git a/src/protontricks/data/scripts/bwrap_launcher.sh b/src/protontricks/data/scripts/bwrap_launcher.sh
-index 922c59d..54742a4 100644
---- a/src/protontricks/data/scripts/bwrap_launcher.sh
-+++ b/src/protontricks/data/scripts/bwrap_launcher.sh
-@@ -1,4 +1,4 @@
--#!/bin/bash
-+#!@bash@
- # Helper script
- set -o errexit
- 
-diff --git a/src/protontricks/data/scripts/wine_launch.sh b/src/protontricks/data/scripts/wine_launch.sh
-index 1b0a0ce..127f13e 100644
---- a/src/protontricks/data/scripts/wine_launch.sh
-+++ b/src/protontricks/data/scripts/wine_launch.sh
-@@ -1,4 +1,4 @@
--#!/bin/bash
-+#!@bash@
- # Helper script created by Protontricks to run Wine binaries using Steam Runtime
- set -o errexit
- 
-diff --git a/src/protontricks/data/scripts/wineserver_keepalive.sh b/src/protontricks/data/scripts/wineserver_keepalive.sh
-index 8168dae..cb3e7d9 100644
---- a/src/protontricks/data/scripts/wineserver_keepalive.sh
-+++ b/src/protontricks/data/scripts/wineserver_keepalive.sh
-@@ -1,4 +1,4 @@
--#!/bin/bash
-+#!@bash@
- # A simple keepalive script that will ensure a wineserver process is kept alive
- # for the duration of the Protontricks session.
- # This is accomplished by launching a simple Windows batch script that will
-diff --git a/src/protontricks/util.py b/src/protontricks/util.py
-index 0c7de98..afea7e4 100644
---- a/src/protontricks/util.py
-+++ b/src/protontricks/util.py
-@@ -99,7 +99,7 @@ def get_host_library_paths():
-     # Since that command is unavailable with newer Steam Runtime releases,
-     # do it ourselves here.
-     result = run(
--        ["/sbin/ldconfig", "-XNv"],
-+        ["@steamRun@", "/sbin/ldconfig", "-XNv"],
-         check=True, stdout=PIPE, stderr=PIPE
-     )
-     lines = result.stdout.decode("utf-8").split("\n")
-diff --git a/tests/conftest.py b/tests/conftest.py
-index fdb44ed..4758799 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -175,7 +175,7 @@ def steam_runtime_dir(steam_dir):
-     """
-     (steam_dir.parent / "root" / "ubuntu12_32" / "steam-runtime").mkdir(parents=True)
-     (steam_dir.parent / "root" / "ubuntu12_32" / "steam-runtime" / "run.sh").write_text(
--        "#!/bin/bash\n"
-+        "#!/bin/sh\n"
-         """if [ "$1" = "--print-steam-runtime-library-paths" ]; then\n"""
-         "    echo 'fake_steam_runtime/lib:fake_steam_runtime/lib64'\n"
-         "fi"
-@@ -768,7 +768,7 @@ def xdg_user_dir_bin(home_dir):
-     # Only mock PICTURES and DOWNLOAD; mocking everything isn't necessary
-     # for the tests.
-     (home_dir / ".local" / "bin" / "xdg-user-dir").write_text(
--        '#!/bin/bash\n'
-+        '#!/bin/sh\n'
-         'if [[ "$1" == "PICTURES" ]]; then\n'
-         '    echo "$HOME/Pictures"\n'
-         'elif [[ "$1" == "DOWNLOAD" ]]; then\n'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d79a0a739829..cc5ba6a2fc7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13208,11 +13208,6 @@ with pkgs;
 
   steamback = python3.pkgs.callPackage ../tools/games/steamback { };
 
-  protontricks = python3Packages.callPackage ../tools/package-management/protontricks {
-    steam-run = steam-run-free;
-    inherit winetricks yad;
-  };
-
   protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
   stuntrally = callPackage ../games/stuntrally { boost = boost183; };
