From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dupeguru: migrate to pkgs/by-name
Date: Wed, 04 Mar 2026 03:23:19 +0000
Message-ID: <496465.patch.420c60f61ab5@nixpkgs.nixlore.dev>
In-Reply-To: <496465@nixpkgs.nixlore.dev>
References: <496465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496465/commits/420c60f61ab5f39a88f6d7b90408e1dcfd1d47f8
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dupeguru/default.nix   | 82 ------------------
 .../dupeguru/remove-setuptools-sandbox.patch  | 27 ------
 pkgs/by-name/du/dupeguru/package.nix          | 84 +++++++++++++++++++
 .../dupeguru/remove-setuptools-sandbox.patch  | 27 ++++++
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 111 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/applications/misc/dupeguru/default.nix
 delete mode 100644 pkgs/applications/misc/dupeguru/remove-setuptools-sandbox.patch
 create mode 100644 pkgs/by-name/du/dupeguru/package.nix
 create mode 100644 pkgs/by-name/du/dupeguru/remove-setuptools-sandbox.patch

diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
deleted file mode 100644
index 06af2c764027..000000000000
--- a/pkgs/applications/misc/dupeguru/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  stdenv,
-  lib,
-  python3Packages,
-  gettext,
-  qt5,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "dupeguru";
-  version = "4.3.1";
-
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "arsenetar";
-    repo = "dupeguru";
-    rev = version;
-    hash = "sha256-/jkZiCapmCLMp7WfgUmpsR8aNCfb3gBELlMYaC4e7zI=";
-  };
-
-  patches = [
-    ./remove-setuptools-sandbox.patch
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    python3Packages.pyqt5
-    python3Packages.setuptools
-    qt5.wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    hsaudiotag3k
-    mutagen
-    polib
-    pyqt5
-    pyqt5-sip
-    semantic-version
-    send2trash
-    sphinx
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "NO_VENV=1"
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
-  # Avoid double wrapping Python programs.
-  dontWrapQtApps = true;
-
-  # TODO: A bug in python wrapper
-  # see https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357656916
-  preFixup = ''
-    makeWrapperArgs="''${qtWrapperArgs[@]}"
-  '';
-
-  # Executable in $out/bin is a symlink to $out/share/dupeguru/run.py
-  # so wrapPythonPrograms hook does not handle it automatically.
-  postFixup = ''
-    wrapPythonProgramsIn "$out/share/dupeguru" "$out ''${pythonPath[*]}"
-  '';
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "GUI tool to find duplicate files in a system";
-    homepage = "https://github.com/arsenetar/dupeguru";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ novoxd ];
-    mainProgram = "dupeguru";
-  };
-}
diff --git a/pkgs/applications/misc/dupeguru/remove-setuptools-sandbox.patch b/pkgs/applications/misc/dupeguru/remove-setuptools-sandbox.patch
deleted file mode 100644
index 983ea4dd7efc..000000000000
--- a/pkgs/applications/misc/dupeguru/remove-setuptools-sandbox.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/build.py b/build.py
-index 06905a11..56d54a17 100644
---- a/build.py
-+++ b/build.py
-@@ -10,7 +10,7 @@ from optparse import OptionParser
- import shutil
- from multiprocessing import Pool
- 
--from setuptools import sandbox
-+import subprocess
- from hscommon import sphinxgen
- from hscommon.build import (
-     add_to_pythonpath,
-@@ -118,7 +118,12 @@ def build_normpo():
- def build_pe_modules():
-     print("Building PE Modules")
-     # Leverage setup.py to build modules
--    sandbox.run_setup("setup.py", ["build_ext", "--inplace"])
-+    result = subprocess.run(
-+        [sys.executable, "setup.py", "build_ext", "--inplace"],
-+        check=True,
-+    )
-+    if result.returncode != 0:
-+        sys.exit("Error building PE modules. Please check the output above.")
- 
- 
- def build_normal():
diff --git a/pkgs/by-name/du/dupeguru/package.nix b/pkgs/by-name/du/dupeguru/package.nix
new file mode 100644
index 000000000000..201afbaa00a3
--- /dev/null
+++ b/pkgs/by-name/du/dupeguru/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  python311Packages,
+  gettext,
+  qt5,
+  fetchFromGitHub,
+}:
+let
+  python3Packages = python311Packages;
+in
+python3Packages.buildPythonApplication rec {
+  pname = "dupeguru";
+  version = "4.3.1";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "arsenetar";
+    repo = "dupeguru";
+    rev = version;
+    hash = "sha256-/jkZiCapmCLMp7WfgUmpsR8aNCfb3gBELlMYaC4e7zI=";
+  };
+
+  patches = [
+    ./remove-setuptools-sandbox.patch
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    python3Packages.pyqt5
+    python3Packages.setuptools
+    qt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    hsaudiotag3k
+    mutagen
+    polib
+    pyqt5
+    pyqt5-sip
+    semantic-version
+    send2trash
+    sphinx
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "NO_VENV=1"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
+  # Avoid double wrapping Python programs.
+  dontWrapQtApps = true;
+
+  # TODO: A bug in python wrapper
+  # see https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357656916
+  preFixup = ''
+    makeWrapperArgs="''${qtWrapperArgs[@]}"
+  '';
+
+  # Executable in $out/bin is a symlink to $out/share/dupeguru/run.py
+  # so wrapPythonPrograms hook does not handle it automatically.
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/dupeguru" "$out ''${pythonPath[*]}"
+  '';
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "GUI tool to find duplicate files in a system";
+    homepage = "https://github.com/arsenetar/dupeguru";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ novoxd ];
+    mainProgram = "dupeguru";
+  };
+}
diff --git a/pkgs/by-name/du/dupeguru/remove-setuptools-sandbox.patch b/pkgs/by-name/du/dupeguru/remove-setuptools-sandbox.patch
new file mode 100644
index 000000000000..983ea4dd7efc
--- /dev/null
+++ b/pkgs/by-name/du/dupeguru/remove-setuptools-sandbox.patch
@@ -0,0 +1,27 @@
+diff --git a/build.py b/build.py
+index 06905a11..56d54a17 100644
+--- a/build.py
++++ b/build.py
+@@ -10,7 +10,7 @@ from optparse import OptionParser
+ import shutil
+ from multiprocessing import Pool
+ 
+-from setuptools import sandbox
++import subprocess
+ from hscommon import sphinxgen
+ from hscommon.build import (
+     add_to_pythonpath,
+@@ -118,7 +118,12 @@ def build_normpo():
+ def build_pe_modules():
+     print("Building PE Modules")
+     # Leverage setup.py to build modules
+-    sandbox.run_setup("setup.py", ["build_ext", "--inplace"])
++    result = subprocess.run(
++        [sys.executable, "setup.py", "build_ext", "--inplace"],
++        check=True,
++    )
++    if result.returncode != 0:
++        sys.exit("Error building PE modules. Please check the output above.")
+ 
+ 
+ def build_normal():
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f23d78fa371e..14bf66f7c49e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -439,9 +439,6 @@ with pkgs;
 
   buildDotnetPackage = callPackage ../build-support/dotnet/build-dotnet-package { };
   fetchNuGet = callPackage ../build-support/dotnet/fetchnuget { };
-  dupeguru = callPackage ../applications/misc/dupeguru {
-    python3Packages = python311Packages;
-  };
 
   fetchbzr = callPackage ../build-support/fetchbzr { };
 
