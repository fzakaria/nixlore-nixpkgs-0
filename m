From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rclone-python: 0.1.23 -> 0.1.25
Date: Wed, 09 Dec 2026 22:08:16 +0000
Message-ID: <600049.patch.59f0af373d88@nixpkgs.nixlore.dev>
In-Reply-To: <600049@nixpkgs.nixlore.dev>
References: <600049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600049/commits/59f0af373d88fa6fdb1e2e6ab91afdfea1f6d5b4
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209220816.QXrqEBh8Nd5Ar_4ZVbeMZyib2jwfqB8x6kSSog_17A8@z>

* rebase patch
* 0.1.23 has test failure in `tests/test_copy.py`, but resolved with
  update
* diff: https://github.com/Johannes11833/rclone_python/compare/v0.1.23...v0.1.25
* changelog: https://github.com/Johannes11833/rclone_python/releases/tag/v0.1.25
---
 .../python-modules/rclone-python/default.nix  |  6 ++-
 .../rclone-python/hardcode-rclone-path.patch  | 48 +++++++++----------
 2 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/rclone-python/default.nix b/pkgs/development/python-modules/rclone-python/default.nix
index b4469d714dbc..b5617e9ac554 100644
--- a/pkgs/development/python-modules/rclone-python/default.nix
+++ b/pkgs/development/python-modules/rclone-python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "rclone-python";
-  version = "0.1.23";
+  version = "0.1.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Johannes11833";
     repo = "rclone_python";
     tag = "v${version}";
-    hash = "sha256-vvsiXS3uI0TcL+X8+75BQmycrF+EGIgQE1dmGef35rI=";
+    hash = "sha256-DDXxEqc+twEjzk4GnoQTggsO/OpiY6rlwPOZSfmhopA=";
   };
 
   patches = [
@@ -55,6 +55,8 @@ buildPythonPackage rec {
     "tests/test_link.py"
     # test looks up latest version on rclone.org
     "tests/test_version.py"
+    # depends on downloading resource from rclone.org
+    "tests/test_set_executable.py"
   ];
 
   pythonImportsCheck = [ "rclone_python" ];
diff --git a/pkgs/development/python-modules/rclone-python/hardcode-rclone-path.patch b/pkgs/development/python-modules/rclone-python/hardcode-rclone-path.patch
index 238f92c619d0..aaa54df33938 100644
--- a/pkgs/development/python-modules/rclone-python/hardcode-rclone-path.patch
+++ b/pkgs/development/python-modules/rclone-python/hardcode-rclone-path.patch
@@ -1,17 +1,18 @@
 diff --git a/rclone_python/rclone.py b/rclone_python/rclone.py
-index da399b4..e05365a 100644
+index f82aa50..ba86f2e 100644
 --- a/rclone_python/rclone.py
 +++ b/rclone_python/rclone.py
-@@ -43,7 +43,7 @@ def is_installed() -> bool:
+@@ -65,8 +65,7 @@ def is_installed() -> bool:
+     :return: True if rclone is correctly installed on the system or a valid custom executable path is set.
      """
-     :return: True if rclone is correctly installed on the system.
-     """
--    return which("rclone") is not None
+     # Check if rclone is in system PATH
+-    if which("rclone") is not None:
+-        return True
 +    return True
  
- 
- @__check_installed
-@@ -199,7 +199,7 @@ def copy(
+     # Check if a custom executable path was set
+     config = utils.Config()
+@@ -229,7 +228,7 @@ def copy(
          in_path,
          out_path,
          ignore_existing=ignore_existing,
@@ -20,7 +21,7 @@ index da399b4..e05365a 100644
          command_descr="Copying",
          show_progress=show_progress,
          listener=listener,
-@@ -234,7 +234,7 @@ def copyto(
+@@ -264,7 +263,7 @@ def copyto(
          in_path,
          out_path,
          ignore_existing=ignore_existing,
@@ -29,7 +30,7 @@ index da399b4..e05365a 100644
          command_descr="Copying",
          show_progress=show_progress,
          listener=listener,
-@@ -269,7 +269,7 @@ def move(
+@@ -299,7 +298,7 @@ def move(
          in_path,
          out_path,
          ignore_existing=ignore_existing,
@@ -38,7 +39,7 @@ index da399b4..e05365a 100644
          command_descr="Moving",
          show_progress=show_progress,
          listener=listener,
-@@ -304,7 +304,7 @@ def moveto(
+@@ -334,7 +333,7 @@ def moveto(
          in_path,
          out_path,
          ignore_existing=ignore_existing,
@@ -47,7 +48,7 @@ index da399b4..e05365a 100644
          command_descr="Moving",
          show_progress=show_progress,
          listener=listener,
-@@ -336,7 +336,7 @@ def sync(
+@@ -366,7 +365,7 @@ def sync(
      _rclone_transfer_operation(
          src_path,
          dest_path,
@@ -69,7 +70,7 @@ index b1d30fd..bc00cad 100644
  
      return stdout.split("\n")[0].replace("rclone ", "")
 diff --git a/rclone_python/scripts/update_hash_types.py b/rclone_python/scripts/update_hash_types.py
-index 92fbd0a..ef963cf 100644
+index 1887a10..06fca68 100755
 --- a/rclone_python/scripts/update_hash_types.py
 +++ b/rclone_python/scripts/update_hash_types.py
 @@ -14,7 +14,7 @@ def update_hashes(output_path: str):
@@ -82,21 +83,18 @@ index 92fbd0a..ef963cf 100644
  
      hashes = []
 diff --git a/rclone_python/utils.py b/rclone_python/utils.py
-index d4a8413..1b29bd8 100644
+index db73b98..bc090ef 100644
 --- a/rclone_python/utils.py
 +++ b/rclone_python/utils.py
-@@ -66,9 +66,9 @@ def run_rclone_cmd(
-     # otherwise the default rclone config path is used:
-     config = Config()
-     if config.config_path is not None:
--        base_command = f"rclone --config={config.config_path}"
-+        base_command = f"@rclone@ --config={config.config_path}"
-     else:
--        base_command = "rclone"
-+        base_command = "@rclone@"
+@@ -34,7 +34,7 @@ class Config:
+     _instance = None
+     _initialized = False
+     config_path = None
+-    executable_path = "rclone"
++    executable_path = "@rclone@"
  
-     # add optional arguments and flags to the command
-     args_str = args2string(args)
+     def __new__(cls, *args, **kwargs):
+         """Create a new instance of the Config class if it doesn't exist yet."""
 diff --git a/tests/test_copy.py b/tests/test_copy.py
 index 4ded5fa..1cae53b 100644
 --- a/tests/test_copy.py
