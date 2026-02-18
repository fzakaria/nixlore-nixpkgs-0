From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: pass --preserve-env to sudo calls
Date: Wed, 18 Feb 2026 19:35:26 +0000
Message-ID: <491848.patch.60e8a363029e@nixpkgs.nixlore.dev>
In-Reply-To: <491848@nixpkgs.nixlore.dev>
References: <491848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491848/commits/60e8a363029e78793e224e549ef09c4212159f18
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #491557.
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py | 12 +++++++++++-
 .../ni/nixos-rebuild-ng/src/tests/test_main.py       |  2 ++
 .../ni/nixos-rebuild-ng/src/tests/test_process.py    |  6 +++---
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index b3cea3b15d68..df6beac95412 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -143,7 +143,17 @@ def run_wrapper(
             env = os.environ | extra_env
         if sudo:
             sudo_args = shlex.split(os.getenv("NIX_SUDOOPTS", ""))
-            run_args = ["sudo", *sudo_args, *run_args]
+            # Using --preserve-env is less than ideal since it will cause
+            # the following warn during usage:
+            # > warning: $HOME ('/home/<user>') is not owned by you,
+            # > falling back to the one defined in the 'passwd' file ('/root')
+            # However, right now it is the only way to guarantee the semantics
+            # expected for the commands, e.g. activation with systemd-run
+            # expects access to environment variables like LOCALE_ARCHIVE,
+            # NIXOS_NO_CHECK.
+            # For now, for anyone that the above warn bothers you, please
+            # use `sudo nixos-rebuild` instead of `--sudo` flag.
+            run_args = ["sudo", "--preserve-env", *sudo_args, *run_args]
 
     logger.debug(
         "calling run with args=%r, kwargs=%r, extra_env=%r",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 5a9f61be1f25..b0ef88b2963e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -487,6 +487,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "sudo",
+                    "--preserve-env",
                     "nix-env",
                     "-p",
                     Path("/nix/var/nix/profiles/system"),
@@ -504,6 +505,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "sudo",
+                    "--preserve-env",
                     *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     config_path / "bin/switch-to-configuration",
                     "switch",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index b11e039adf60..a47ebe31f9bb 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -27,7 +27,7 @@ def test_run(mock_run: Any) -> None:
             extra_env={"FOO": "bar"},
         )
     mock_run.assert_called_with(
-        ["sudo", "test", "--with", "flags"],
+        ["sudo", "--preserve-env", "test", "--with", "flags"],
         check=False,
         text=True,
         errors="surrogateescape",
@@ -164,14 +164,14 @@ def test_ssh_host() -> None:
 
 @patch("subprocess.run", autospec=True)
 def test_custom_sudo_args(mock_run: Any) -> None:
-    with patch.dict(p.os.environ, {"NIX_SUDOOPTS": "--custom sudo --args"}):
+    with patch.dict(p.os.environ, {"NIX_SUDOOPTS": "--custom foo --args"}):
         p.run_wrapper(
             ["test"],
             check=False,
             sudo=True,
         )
     mock_run.assert_called_with(
-        ["sudo", "--custom", "sudo", "--args", "test"],
+        ["sudo", "--preserve-env", "--custom", "foo", "--args", "test"],
         check=False,
         env=None,
         input=None,
