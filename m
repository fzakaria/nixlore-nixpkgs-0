From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] barman: 3.19.1 -> 3.20.1; barman: fix build failure on darwin
Date: Thu, 05 Nov 2026 08:13:34 +0000
Message-ID: <583510.patch.858fbb375948@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/858fbb37594800ae3f0ae2ece9a56775c97e7fd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/EnterpriseDB/barman/releases/tag/release%2F3.20.1
* diff: https://github.com/EnterpriseDB/barman/compare/release/3.19.1...release/3.20.1
* impl patch to remove reference to `stat` binary and replace with
  python `os` module
* fix `versionCheckHook`
  https://github.com/NixOS/nixpkgs/pull/564426#discussion_r4471039872
  https://github.com/NixOS/nixpkgs/pull/564426#pullrequestreview-5774735815
* re-introduce 2 disabled tests (test_get_file_mode, test_exits_on_unsupported_target)

Resolves: #564411
---
 .../ba/barman/01-unwrap-subprocess.patch      | 41 +++++++++++++
 .../by-name/ba/barman/02-py-stdlib-stat.patch | 57 +++++++++++++++++++
 pkgs/by-name/ba/barman/package.nix            | 24 +++-----
 .../by-name/ba/barman/unwrap-subprocess.patch | 30 ----------
 4 files changed, 107 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ba/barman/01-unwrap-subprocess.patch
 create mode 100644 pkgs/by-name/ba/barman/02-py-stdlib-stat.patch
 delete mode 100644 pkgs/by-name/ba/barman/unwrap-subprocess.patch

diff --git a/pkgs/by-name/ba/barman/01-unwrap-subprocess.patch b/pkgs/by-name/ba/barman/01-unwrap-subprocess.patch
new file mode 100644
index 000000000000..ece0b6247273
--- /dev/null
+++ b/pkgs/by-name/ba/barman/01-unwrap-subprocess.patch
@@ -0,0 +1,41 @@
+diff --git a/src/barman/command_wrappers.py b/src/barman/command_wrappers.py
+index 455f05d1..3d1d85b9 100644
+--- a/src/barman/command_wrappers.py
++++ b/src/barman/command_wrappers.py
+@@ -1415,7 +1415,7 @@ class BarmanSubProcess(object):
+         # * be sure to run it with the right python interpreter
+         # * pass the current configuration file with -c
+         # * set it quiet with -q
+-        self.command = [sys.executable, command, "-c", config, "-q", subcommand]
++        self.command = [command, "-c", config, "-q", subcommand]
+         self.keep_descriptors = keep_descriptors
+         # Handle args for the sub-command (like the server name)
+         if args:
+diff --git a/tests/test_command_wrappers.py b/tests/test_command_wrappers.py
+index 22fcef18..d3ba693f 100644
+--- a/tests/test_command_wrappers.py
++++ b/tests/test_command_wrappers.py
+@@ -2282,7 +2282,6 @@ class TestBarmanSubProcess(object):
+             subcommand="fake-cmd", config="fake_conf"
+         )
+         assert subprocess.command == [
+-            sys.executable,
+             sys.argv[0],
+             "-c",
+             "fake_conf",
+@@ -2307,7 +2306,6 @@ class TestBarmanSubProcess(object):
+             args=["a", "b"],
+         )
+         assert subprocess.command == [
+-            sys.executable,
+             "path/to/barman",
+             "-c",
+             "fake_conf",
+@@ -2329,7 +2327,6 @@ class TestBarmanSubProcess(object):
+         subprocess.execute()
+ 
+         command = [
+-            sys.executable,
+             "path/to/barman",
+             "-c",
+             "fake_conf",
diff --git a/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch b/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch
new file mode 100644
index 000000000000..6a7133ef88a8
--- /dev/null
+++ b/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch
@@ -0,0 +1,57 @@
+diff --git a/src/barman/fs.py b/src/barman/fs.py
+index 3870a342..955d6eae 100644
+--- a/src/barman/fs.py
++++ b/src/barman/fs.py
+@@ -17,6 +17,7 @@
+ # along with Barman.  If not, see <http://www.gnu.org/licenses/>.
+ 
+ import logging
++import os
+ import re
+ import shutil
+ import sys
+@@ -163,26 +164,7 @@ class UnixLocalCommand(object):
+         """
+         if not self.exists(path):
+             raise FsOperationFailed("Following path does not exist: %s" % path)
+-        args = ["-c", "%a", path]
+-        if self.is_osx():
+-            print("is osx")
+-            args = ["-f", "%Lp", path]
+-        cmd_ret = self.cmd("stat", args=args)
+-        if cmd_ret != 0:
+-            raise FsOperationFailed(
+-                "Failed to get file mode for %s: %s" % (path, self.internal_cmd.err)
+-            )
+-        return self.internal_cmd.out.strip()
+-
+-    def is_osx(self):
+-        """
+-        Identify whether is is a Linux or Darwin system
+-        :return: True is it is osx os
+-        """
+-        self.cmd("uname", args=["-s"])
+-        if self.internal_cmd.out.strip() == "Darwin":
+-            return True
+-        return False
++        return str(oct(os.stat(path).st_mode)[-3:])
+ 
+     def validate_file_mode(self, path, mode):
+         """
+@@ -434,15 +416,7 @@ class UnixLocalCommand(object):
+         """
+         if not self.exists(path):
+             raise FsOperationFailed("Following path does not exist: %s" % path)
+-        args = ["-c", "%d", path]
+-        if self.is_osx():
+-            args = ["-f", "%d", path]
+-        cmd_ret = self.cmd("stat", args=args)
+-        if cmd_ret != 0:
+-            raise FsOperationFailed(
+-                "Failed to get file mode for %s: %s" % (path, self.internal_cmd.err)
+-            )
+-        return self.internal_cmd.out.strip()
++        return str(os.stat(path).st_dev)
+ 
+ 
+ class UnixRemoteCommand(UnixLocalCommand):
diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index df7e38409bd7..37f007680c1a 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   file,
   python3Packages,
@@ -8,32 +7,32 @@
   versionCheckHook,
   nix-update-script,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "barman";
-  version = "3.19.1";
+  version = "3.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "barman";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-7K7ibg2/hr5wBzGR8cW5FZNtPPFEBA7xPwmOl2c1fOU=";
+    hash = "sha256-wNagSqTuDHGnqUW/DWQ42juse5F+WPsvevB0OLhH06U=";
   };
 
   patches = [
-    ./unwrap-subprocess.patch
+    ./01-unwrap-subprocess.patch
+    # 20260917: known issue in upstream (https://github.com/EnterpriseDB/barman/issues/753) since 2023. Temporary patch until redesign implemented or this patch is upstreamed (https://github.com/EnterpriseDB/barman/pull/1223)
+    ./02-py-stdlib-stat.patch
   ];
 
   # https://github.com/EnterpriseDB/barman/blob/release/3.14.1/barman/encryption.py#L214
   postPatch = ''
-    substituteInPlace barman/encryption.py \
+    substituteInPlace src/barman/encryption.py \
       --replace-fail '"file"' '"${lib.getExe file}"'
   '';
 
   build-system = with python3Packages; [
-    distutils
-    setuptools
+    uv-build
   ];
 
   dependencies = with python3Packages; [
@@ -61,14 +60,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   disabledTests = [
-    # Assertion error
+    # 20260917: AssertionError: assert 'usage: __mai...ilog string\n' == 'usage: pytho...ilog string\n'
+    # https://github.com/EnterpriseDB/barman/blob/release/3.20.0/tests/test_cli.py#L2893
     "test_help_output"
-    "test_exits_on_unsupported_target"
-    "test_resolve_mounted_volume_failure"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # FsOperationFailed
-    "test_get_file_mode"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/ba/barman/unwrap-subprocess.patch b/pkgs/by-name/ba/barman/unwrap-subprocess.patch
deleted file mode 100644
index 7dfd6529a293..000000000000
--- a/pkgs/by-name/ba/barman/unwrap-subprocess.patch
+++ /dev/null
@@ -1,30 +0,0 @@
---- a/barman/command_wrappers.py
-+++ b/barman/command_wrappers.py
-@@ -1144,5 +1144,5 @@
-         # * pass the current configuration file with -c
-         # * set it quiet with -q
--        self.command = [sys.executable, command, "-c", config, "-q", subcommand]
-+        self.command = [command, "-c", config, "-q", subcommand]
-         self.keep_descriptors = keep_descriptors
-         # Handle args for the sub-command (like the server name)
-
---- a/tests/test_command_wrappers.py
-+++ a/tests/test_command_wrappers.py
-@@ -1595,5 +1595,4 @@
-         )
-         assert subprocess.command == [
--            sys.executable,
-             sys.argv[0],
-             "-c",
-@@ -1622,5 +1621,4 @@
-         )
-         assert subprocess.command == [
--            sys.executable,
-             "path/to/barman",
-             "-c",
-@@ -1644,5 +1642,4 @@
- 
-         command = [
--            sys.executable,
-             "path/to/barman",
-             "-c",
