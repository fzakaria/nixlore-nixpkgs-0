From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos-rebuild-ng: use remote journalctl instead of pipe for logs"
Date: Sat, 14 Mar 2026 14:39:00 +0000
Message-ID: <499837.patch.99211afc4b7e@nixpkgs.nixlore.dev>
In-Reply-To: <499837@nixpkgs.nixlore.dev>
References: <499837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499837/commits/99211afc4b7e20f92eb4f4ef0c54a98885ace1a0
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 385085d8f01673335b2be2d127098077c8d53b06.
---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 118 ++-------
 .../src/nixos_rebuild/process.py              |  80 +-----
 .../nixos-rebuild-ng/src/tests/test_main.py   | 103 ++------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 238 ++++++++----------
 4 files changed, 163 insertions(+), 376 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 946a965c01c8..65c6be145abf 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -25,14 +25,12 @@ from .models import (
     Profile,
     Remote,
 )
-from .process import PRESERVE_ENV, SSH_DEFAULT_OPTS, run_wrapper, run_wrapper_bg
-from .process import Args as ProcessArgs
+from .process import PRESERVE_ENV, SSH_DEFAULT_OPTS, run_wrapper
 from .utils import Args, dict_to_flags
 
 FLAKE_FLAGS: Final = ["--extra-experimental-features", "nix-command flakes"]
 FLAKE_REPL_TEMPLATE: Final = "repl.nix.template"
-SYSTEMD_RUN_UNIT_PREFIX: Final = "nixos-rebuild-switch-to-configuration"
-SYSTEMD_RUN_CMD_PREFIX: Final = [
+SWITCH_TO_CONFIGURATION_CMD_PREFIX: Final = [
     "systemd-run",
     "-E",
     # Will be set to new value early in switch-to-configuration script,
@@ -43,10 +41,11 @@ SYSTEMD_RUN_CMD_PREFIX: Final = [
     "-E",
     "NIXOS_NO_CHECK",
     "--collect",
-    "--wait",
     "--no-ask-password",
+    "--pipe",
     "--quiet",
     "--service-type=exec",
+    "--unit=nixos-rebuild-switch-to-configuration",
 ]
 logger: Final = logging.getLogger(__name__)
 
@@ -665,80 +664,6 @@ def set_profile(
         remote=target_host,
         sudo=sudo,
     )
-
-
-def _has_systemd(target_host: Remote | None) -> bool:
-    r = run_wrapper(
-        ["test", "-d", "/run/systemd/system"],
-        remote=target_host,
-        check=False,
-    )
-    return r.returncode == 0
-
-
-def _run_action(
-    action: Literal[Action.SWITCH, Action.BOOT, Action.TEST, Action.DRY_ACTIVATE],
-    path_to_config: Path,
-    install_bootloader: bool,
-    target_host: Remote | None,
-    sudo: bool,
-    prefix: ProcessArgs | None = None,
-) -> None:
-    cmd: ProcessArgs = [path_to_config / "bin/switch-to-configuration", str(action)]
-    if prefix:
-        cmd = [*prefix, *cmd]
-
-    run_wrapper(
-        cmd,
-        env={
-            "LOCALE_ARCHIVE": PRESERVE_ENV,
-            "NIXOS_NO_CHECK": PRESERVE_ENV,
-            "NIXOS_INSTALL_BOOTLOADER": "1" if install_bootloader else "0",
-        },
-        remote=target_host,
-        sudo=sudo,
-    )
-
-
-def _run_action_with_systemd(
-    action: Literal[Action.SWITCH, Action.BOOT, Action.TEST, Action.DRY_ACTIVATE],
-    path_to_config: Path,
-    install_bootloader: bool,
-    target_host: Remote | None,
-    sudo: bool,
-) -> None:
-    unique_unit_name = SYSTEMD_RUN_UNIT_PREFIX + "-" + uuid.uuid4().hex[:8]
-    journalctl = run_wrapper_bg(
-        [
-            "journalctl",
-            "-f",
-            f"--unit={unique_unit_name}",
-            "--output=cat",
-        ],
-        remote=target_host,
-        sudo=sudo,
-    )
-
-    try:
-        _run_action(
-            action=action,
-            path_to_config=path_to_config,
-            install_bootloader=install_bootloader,
-            target_host=target_host,
-            sudo=sudo,
-            prefix=[*SYSTEMD_RUN_CMD_PREFIX, f"--unit={unique_unit_name}"],
-        )
-    except KeyboardInterrupt:
-        run_wrapper(
-            ["systemctl", "stop", unique_unit_name],
-            remote=target_host,
-            sudo=sudo,
-        )
-        raise
-    finally:
-        journalctl.terminate()
-
-
 def switch_to_configuration(
     path_to_config: Path,
     action: Literal[Action.SWITCH, Action.BOOT, Action.TEST, Action.DRY_ACTIVATE],
@@ -762,26 +687,29 @@ def switch_to_configuration(
         if not path_to_config.exists():
             raise NixOSRebuildError(f"specialisation not found: {specialisation}")
 
-    if _has_systemd(target_host):
-        _run_action_with_systemd(
-            action=action,
-            path_to_config=path_to_config,
-            install_bootloader=install_bootloader,
-            target_host=target_host,
-            sudo=sudo,
-        )
-    else:
+    r = run_wrapper(
+        ["test", "-d", "/run/systemd/system"],
+        remote=target_host,
+        check=False,
+    )
+    cmd = SWITCH_TO_CONFIGURATION_CMD_PREFIX
+    if r.returncode:
         logger.debug(
             "skipping systemd-run to switch configuration since systemd is "
             "not working in target host"
         )
-        _run_action(
-            action=action,
-            path_to_config=path_to_config,
-            install_bootloader=install_bootloader,
-            target_host=target_host,
-            sudo=sudo,
-        )
+        cmd = []
+
+    run_wrapper(
+        [*cmd, path_to_config / "bin/switch-to-configuration", str(action)],
+        env={
+            "LOCALE_ARCHIVE": PRESERVE_ENV,
+            "NIXOS_NO_CHECK": PRESERVE_ENV,
+            "NIXOS_INSTALL_BOOTLOADER": "1" if install_bootloader else "0",
+        },
+        remote=target_host,
+        sudo=sudo,
+    )
 
 
 def upgrade_channels(all_channels: bool = False, sudo: bool = False) -> None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 2a24eca5baad..84cd254c6c8e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -9,7 +9,7 @@ from collections.abc import Mapping, Sequence
 from dataclasses import dataclass
 from enum import Enum
 from ipaddress import AddressValueError, IPv6Address
-from typing import Final, Literal, NamedTuple, Self, TextIO, TypedDict, Unpack, override
+from typing import Final, Literal, Self, TextIO, TypedDict, Unpack, override
 
 from . import tmpdir
 
@@ -117,18 +117,17 @@ def cleanup_ssh() -> None:
 atexit.register(cleanup_ssh)
 
 
-class _RunParams(NamedTuple):
-    args: Args
-    popen_env: dict[str, str] | None
-    process_input: str | None
-
-
-def _build_run_params(
+def run_wrapper(
     args: Args,
-    env: Mapping[str, EnvValue] | None,
-    remote: Remote | None,
-    sudo: bool,
-) -> _RunParams:
+    *,
+    check: bool = True,
+    env: Mapping[str, EnvValue] | None = None,
+    append_local_env: Mapping[str, str] | None = None,
+    remote: Remote | None = None,
+    sudo: bool = False,
+    **kwargs: Unpack[RunKwargs],
+) -> subprocess.CompletedProcess[str]:
+    "Wrapper around `subprocess.run` that supports extra functionality."
     process_input = None
     run_args: list[Arg] = list(args)
     final_args: list[Arg]
@@ -190,64 +189,9 @@ def _build_run_params(
             final_args = run_args
             popen_env = None if env is None else resolved_env
 
-    return _RunParams(final_args, popen_env, process_input)
-
-
-def run_wrapper_bg(
-    args: Args,
-    env: Mapping[str, EnvValue] | None = None,
-    remote: Remote | None = None,
-    sudo: bool = False,
-) -> subprocess.Popen[str]:
-    "Wrapper around `subprocess.Popen` that supports extra functionality."
-    (final_args, popen_env, process_input) = _build_run_params(args, env, remote, sudo)
-
-    logger.debug(
-        "calling Popen with args=%r",
-        _sanitize_env_run_args(list(final_args)),
-    )
-
-    if process_input:
-        stdin = subprocess.PIPE
-    else:
-        stdin = None
-
-    r = subprocess.Popen(
-        final_args,
-        env=popen_env,
-        stdin=stdin,
-        # Hope nobody is using NixOS with non-UTF8 encodings, but
-        # "surrogateescape" should still work in those systems.
-        text=True,
-        errors="surrogateescape",
-    )
-
-    if r.stdin and process_input:
-        r.stdin.write(process_input)
-        r.stdin.write("\n")
-        r.stdin.close()
-
-    return r
-
-
-def run_wrapper(
-    args: Args,
-    *,
-    check: bool = True,
-    env: Mapping[str, EnvValue] | None = None,
-    append_local_env: Mapping[str, str] | None = None,
-    remote: Remote | None = None,
-    sudo: bool = False,
-    **kwargs: Unpack[RunKwargs],
-) -> subprocess.CompletedProcess[str]:
-    "Wrapper around `subprocess.run` that supports extra functionality."
-    (final_args, popen_env, process_input) = _build_run_params(
-        list(args), env, remote, sudo
-    )
-
     logger.debug(
         "calling run with args=%r, kwargs=%r, env=%r, append_local_env=%r",
-        _sanitize_env_run_args(list(final_args)),
+        _sanitize_env_run_args(remote_run_args if remote else run_args),
         kwargs,
         env,
         append_local_env,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 986f6883a42d..7f51c09d7497 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -166,15 +166,8 @@ def test_parse_args() -> None:
     {"NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM": "1"},
     clear=True,
 )
-@patch("uuid.uuid4")
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_nix_boot(
-    mock_popen: Mock, mock_run: Mock, mock_uuid4: Mock, tmp_path: Path
-) -> None:
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
+def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
     (nixpkgs_path / ".git").mkdir(parents=True)
     config_path = tmp_path / "test"
@@ -245,8 +238,7 @@ def test_execute_nix_boot(
             ),
             call(
                 [
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     config_path / "bin/switch-to-configuration",
                     "boot",
                 ],
@@ -267,8 +259,7 @@ def test_execute_nix_boot(
 # https://github.com/NixOS/nixpkgs/issues/437872
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_nix_build(mock_popen: Mock, mock_run: Mock, tmp_path: Path) -> None:
+def test_execute_nix_build(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -310,8 +301,7 @@ def test_execute_nix_build(mock_popen: Mock, mock_run: Mock, tmp_path: Path) ->
 
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_nix_build_vm(mock_popen: Mock, mock_run: Mock, tmp_path: Path) -> None:
+def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -360,10 +350,7 @@ def test_execute_nix_build_vm(mock_popen: Mock, mock_run: Mock, tmp_path: Path)
 
 @patch.dict(os.environ, {}, clear=True)
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_nix_build_image_flake(
-    mock_popen: Mock, mock_run: Mock, tmp_path: Path
-) -> None:
+def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -445,18 +432,11 @@ def test_execute_nix_build_image_flake(
     {"NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM": "1"},
     clear=True,
 )
-@patch("uuid.uuid4")
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_nix_switch_flake(
-    mock_popen: Mock, mock_run: Mock, mock_uuid4: Mock, tmp_path: Path
-) -> None:
+def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
         if args[0] == "nix":
             return CompletedProcess([], 0, str(config_path))
@@ -526,8 +506,7 @@ def test_execute_nix_switch_flake(
                     "env",
                     "-i",
                     "NIXOS_INSTALL_BOOTLOADER=1",
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     config_path / "bin/switch-to-configuration",
                     "switch",
                 ],
@@ -544,13 +523,11 @@ def test_execute_nix_switch_flake(
     clear=True,
 )
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
 @patch("uuid.uuid4", autospec=True)
 @patch(get_qualified_name(nr.services.cleanup_ssh), autospec=True)
 def test_execute_nix_switch_build_target_host(
     mock_cleanup_ssh: Mock,
     mock_uuid4: Mock,
-    mock_popen: Mock,
     mock_run: Mock,
     tmp_path: Path,
 ) -> None:
@@ -574,8 +551,7 @@ def test_execute_nix_switch_build_target_host(
             return CompletedProcess([], 0)
 
     mock_run.side_effect = run_side_effect
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.side_effect = [uuid.UUID(int=0), uuid.UUID(int=1), test_uuid]
+    mock_uuid4.return_value = uuid.UUID(int=0)
 
     nr.execute(
         [
@@ -668,7 +644,7 @@ def test_execute_nix_switch_build_target_host(
                     "--realise",
                     str(config_path),
                     "--add-root",
-                    "/tmp/tmpdir/00000000000000000000000000000001",
+                    "/tmp/tmpdir/00000000000000000000000000000000",
                 ],
                 check=True,
                 stdout=PIPE,
@@ -772,8 +748,7 @@ def test_execute_nix_switch_build_target_host(
                     "-c",
                     """'exec env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
                     "sh",
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     str(config_path / "bin/switch-to-configuration"),
                     "switch",
                 ],
@@ -789,20 +764,13 @@ def test_execute_nix_switch_build_target_host(
     {"NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM": "1"},
     clear=True,
 )
-@patch("uuid.uuid4")
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
 @patch(get_qualified_name(nr.services.cleanup_ssh), autospec=True)
 def test_execute_nix_switch_flake_target_host(
     mock_cleanup_ssh: Mock,
-    mock_popen: Mock,
     mock_run: Mock,
-    mock_uuid4: Mock,
     tmp_path: Path,
 ) -> None:
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -897,8 +865,7 @@ def test_execute_nix_switch_flake_target_host(
                     "-c",
                     """'exec env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
                     "sh",
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     str(config_path / "bin/switch-to-configuration"),
                     "switch",
                 ],
@@ -914,20 +881,13 @@ def test_execute_nix_switch_flake_target_host(
     {"NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM": "1"},
     clear=True,
 )
-@patch("uuid.uuid4")
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
 @patch(get_qualified_name(nr.services.cleanup_ssh), autospec=True)
 def test_execute_nix_switch_flake_build_host(
     mock_cleanup_ssh: Mock,
-    mock_popen: Mock,
     mock_run: Mock,
-    mock_uuid4: Mock,
     tmp_path: Path,
 ) -> None:
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -1024,8 +984,7 @@ def test_execute_nix_switch_flake_build_host(
             ),
             call(
                 [
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     config_path / "bin/switch-to-configuration",
                     "switch",
                 ],
@@ -1037,10 +996,7 @@ def test_execute_nix_switch_flake_build_host(
 
 
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_switch_rollback(
-    mock_popen: Mock, mock_run: Mock, tmp_path: Path
-) -> None:
+def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
     (nixpkgs_path / ".git").mkdir(parents=True)
 
@@ -1117,8 +1073,7 @@ def test_execute_switch_rollback(
 
 
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_build(mock_popen: Mock, mock_run: Mock, tmp_path: Path) -> None:
+def test_execute_build(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
     mock_run.side_effect = [
@@ -1147,9 +1102,8 @@ def test_execute_build(mock_popen: Mock, mock_run: Mock, tmp_path: Path) -> None
 
 
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
 def test_execute_build_dry_run_build_and_target_remote(
-    mock_popen: Mock, mock_run: Mock, tmp_path: Path
+    mock_run: Mock, tmp_path: Path
 ) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
@@ -1220,8 +1174,7 @@ def test_execute_build_dry_run_build_and_target_remote(
 
 
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_test_flake(mock_popen: Mock, mock_run: Mock, tmp_path: Path) -> None:
+def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test"
     config_path.touch()
 
@@ -1271,13 +1224,11 @@ def test_execute_test_flake(mock_popen: Mock, mock_run: Mock, tmp_path: Path) ->
 
 
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
 @patch("pathlib.Path.exists", autospec=True, return_value=True)
 @patch("pathlib.Path.mkdir", autospec=True)
 def test_execute_test_rollback(
     mock_path_mkdir: Mock,
     mock_path_exists: Mock,
-    mock_popen: Mock,
     mock_run: Mock,
 ) -> None:
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
@@ -1340,15 +1291,8 @@ def test_execute_test_rollback(
     {"NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM": "1"},
     clear=True,
 )
-@patch("uuid.uuid4", autospec=True)
 @patch("subprocess.run", autospec=True)
-@patch("subprocess.Popen")
-def test_execute_switch_store_path(
-    mock_popen: Mock, mock_run: Mock, mock_uuid4: Mock, tmp_path: Path
-) -> None:
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
+def test_execute_switch_store_path(mock_run: Mock, tmp_path: Path) -> None:
     config_path = tmp_path / "test-system"
     config_path.mkdir()
 
@@ -1386,8 +1330,7 @@ def test_execute_switch_store_path(
             ),
             call(
                 [
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     config_path / "bin/switch-to-configuration",
                     "switch",
                 ],
@@ -1406,20 +1349,13 @@ def test_execute_switch_store_path(
 
 
 @patch.dict(os.environ, {}, clear=True)
-@patch("uuid.uuid4")
 @patch("subprocess.run", autospec=True)
 @patch(get_qualified_name(nr.services.cleanup_ssh), autospec=True)
-@patch("subprocess.Popen")
 def test_execute_switch_store_path_target_host(
-    mock_popen: Mock,
     mock_cleanup_ssh: Mock,
     mock_run: Mock,
-    mock_uuid4: Mock,
     tmp_path: Path,
 ) -> None:
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
     config_path = tmp_path / "test-system"
     config_path.mkdir()
 
@@ -1512,8 +1448,7 @@ def test_execute_switch_store_path_target_host(
                     "-c",
                     """'exec env -i PATH="${PATH-}" LOCALE_ARCHIVE="${LOCALE_ARCHIVE-}" NIXOS_NO_CHECK="${NIXOS_NO_CHECK-}" NIXOS_INSTALL_BOOTLOADER=0 "$@"'""",
                     "sh",
-                    *nr.nix.SYSTEMD_RUN_CMD_PREFIX,
-                    f"--unit={nr.nix.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
+                    *nr.nix.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
                     str(config_path / "bin/switch-to-configuration"),
                     "switch",
                 ],
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 2aa7e4f0651b..eef2e54d459d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -2,7 +2,7 @@ import sys
 import textwrap
 import uuid
 from pathlib import Path
-from subprocess import PIPE, CompletedProcess, Popen
+from subprocess import PIPE, CompletedProcess
 from typing import Any
 from unittest.mock import ANY, Mock, call, patch
 
@@ -728,159 +728,139 @@ def test_set_profile(mock_run: Mock) -> None:
 
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
-@patch(get_qualified_name(n.run_wrapper_bg, n), autospec=True)
 def test_switch_to_configuration_without_systemd_run(
-    mock_run_bg: Mock, mock_run: Mock, monkeypatch: MonkeyPatch
+    mock_run: Any, monkeypatch: MonkeyPatch
 ) -> None:
     profile_path = Path("/path/to/profile")
     config_path = Path("/path/to/config")
+    mock_run.return_value = CompletedProcess([], 1)
 
-    proc = Popen(["echo"])
-    try:
-        mock_run_bg.return_value = p
-        mock_run.return_value = CompletedProcess([], 1)
-
-        with monkeypatch.context() as mp:
-            mp.setenv("LOCALE_ARCHIVE", "")
-
-            n.switch_to_configuration(
-                profile_path,
-                m.Action.SWITCH,
-                sudo=False,
-                target_host=None,
-                specialisation=None,
-                install_bootloader=False,
-            )
-        mock_run.assert_called_with(
-            [profile_path / "bin/switch-to-configuration", "switch"],
-            env={
-                "LOCALE_ARCHIVE": p.PRESERVE_ENV,
-                "NIXOS_NO_CHECK": p.PRESERVE_ENV,
-                "NIXOS_INSTALL_BOOTLOADER": "0",
-            },
+    with monkeypatch.context() as mp:
+        mp.setenv("LOCALE_ARCHIVE", "")
+
+        n.switch_to_configuration(
+            profile_path,
+            m.Action.SWITCH,
             sudo=False,
-            remote=None,
+            target_host=None,
+            specialisation=None,
+            install_bootloader=False,
         )
+    mock_run.assert_called_with(
+        [profile_path / "bin/switch-to-configuration", "switch"],
+        env={
+            "LOCALE_ARCHIVE": p.PRESERVE_ENV,
+            "NIXOS_NO_CHECK": p.PRESERVE_ENV,
+            "NIXOS_INSTALL_BOOTLOADER": "0",
+        },
+        sudo=False,
+        remote=None,
+    )
 
-        with pytest.raises(m.NixOSRebuildError) as e:
-            n.switch_to_configuration(
-                config_path,
-                m.Action.BOOT,
-                sudo=False,
-                target_host=None,
-                specialisation="special",
-            )
-        assert (
-            str(e.value)
-            == "error: '--specialisation' can only be used with 'switch' and 'test'"
+    with pytest.raises(m.NixOSRebuildError) as e:
+        n.switch_to_configuration(
+            config_path,
+            m.Action.BOOT,
+            sudo=False,
+            target_host=None,
+            specialisation="special",
         )
+    assert (
+        str(e.value)
+        == "error: '--specialisation' can only be used with 'switch' and 'test'"
+    )
 
-        target_host = m.Remote("user@localhost", [], None)
-        with monkeypatch.context() as mp:
-            mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
-            mp.setenv("PATH", "/path/to/bin")
-            mp.setattr(Path, Path.exists.__name__, lambda self: True)
-
-            n.switch_to_configuration(
-                Path("/path/to/config"),
-                m.Action.TEST,
-                sudo=True,
-                target_host=target_host,
-                install_bootloader=True,
-                specialisation="special",
-            )
-        mock_run.assert_called_with(
-            [
-                config_path / "specialisation/special/bin/switch-to-configuration",
-                "test",
-            ],
-            env={
-                "LOCALE_ARCHIVE": p.PRESERVE_ENV,
-                "NIXOS_NO_CHECK": p.PRESERVE_ENV,
-                "NIXOS_INSTALL_BOOTLOADER": "1",
-            },
+    target_host = m.Remote("user@localhost", [], None)
+    with monkeypatch.context() as mp:
+        mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
+        mp.setenv("PATH", "/path/to/bin")
+        mp.setattr(Path, Path.exists.__name__, lambda self: True)
+
+        n.switch_to_configuration(
+            Path("/path/to/config"),
+            m.Action.TEST,
             sudo=True,
-            remote=target_host,
+            target_host=target_host,
+            install_bootloader=True,
+            specialisation="special",
         )
-    finally:
-        proc.communicate(timeout=1)
+    mock_run.assert_called_with(
+        [
+            config_path / "specialisation/special/bin/switch-to-configuration",
+            "test",
+        ],
+        env={
+            "LOCALE_ARCHIVE": p.PRESERVE_ENV,
+            "NIXOS_NO_CHECK": p.PRESERVE_ENV,
+            "NIXOS_INSTALL_BOOTLOADER": "1",
+        },
+        sudo=True,
+        remote=target_host,
+    )
 
 
-@patch("uuid.uuid4")
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
-@patch(get_qualified_name(n.run_wrapper_bg, n), autospec=True)
 def test_switch_to_configuration_with_systemd_run(
-    mock_run_bg: Mock, mock_run: Mock, mock_uuid4: Mock, monkeypatch: MonkeyPatch
+    mock_run: Mock, monkeypatch: MonkeyPatch
 ) -> None:
-    test_uuid = uuid.UUID("58fe9784-f60a-42bc-aa94-eb8f1a7e5c17")
-    mock_uuid4.return_value = test_uuid
-
     profile_path = Path("/path/to/profile")
     config_path = Path("/path/to/config")
+    mock_run.return_value = CompletedProcess([], 0)
 
-    proc = Popen(["echo"])
-    try:
-        mock_run_bg.return_value = proc
-        mock_run.return_value = CompletedProcess([], 0)
-
-        with monkeypatch.context() as mp:
-            mp.setenv("LOCALE_ARCHIVE", "")
-
-            n.switch_to_configuration(
-                profile_path,
-                m.Action.SWITCH,
-                sudo=False,
-                target_host=None,
-                specialisation=None,
-                install_bootloader=False,
-            )
-        mock_run.assert_called_with(
-            [
-                *n.SYSTEMD_RUN_CMD_PREFIX,
-                f"--unit={n.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
-                profile_path / "bin/switch-to-configuration",
-                "switch",
-            ],
-            env={
-                "LOCALE_ARCHIVE": p.PRESERVE_ENV,
-                "NIXOS_NO_CHECK": p.PRESERVE_ENV,
-                "NIXOS_INSTALL_BOOTLOADER": "0",
-            },
+    with monkeypatch.context() as mp:
+        mp.setenv("LOCALE_ARCHIVE", "")
+
+        n.switch_to_configuration(
+            profile_path,
+            m.Action.SWITCH,
             sudo=False,
-            remote=None,
+            target_host=None,
+            specialisation=None,
+            install_bootloader=False,
         )
+    mock_run.assert_called_with(
+        [
+            *n.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+            profile_path / "bin/switch-to-configuration",
+            "switch",
+        ],
+        env={
+            "LOCALE_ARCHIVE": p.PRESERVE_ENV,
+            "NIXOS_NO_CHECK": p.PRESERVE_ENV,
+            "NIXOS_INSTALL_BOOTLOADER": "0",
+        },
+        sudo=False,
+        remote=None,
+    )
 
-        target_host = m.Remote("user@localhost", [], None)
-        with monkeypatch.context() as mp:
-            mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
-            mp.setenv("PATH", "/path/to/bin")
-            mp.setattr(Path, Path.exists.__name__, lambda self: True)
-
-            n.switch_to_configuration(
-                Path("/path/to/config"),
-                m.Action.TEST,
-                sudo=True,
-                target_host=target_host,
-                install_bootloader=True,
-                specialisation="special",
-            )
-        mock_run.assert_called_with(
-            [
-                *n.SYSTEMD_RUN_CMD_PREFIX,
-                f"--unit={n.SYSTEMD_RUN_UNIT_PREFIX}-{test_uuid.hex[:8]}",
-                config_path / "specialisation/special/bin/switch-to-configuration",
-                "test",
-            ],
-            env={
-                "LOCALE_ARCHIVE": p.PRESERVE_ENV,
-                "NIXOS_NO_CHECK": p.PRESERVE_ENV,
-                "NIXOS_INSTALL_BOOTLOADER": "1",
-            },
+    target_host = m.Remote("user@localhost", [], None)
+    with monkeypatch.context() as mp:
+        mp.setenv("LOCALE_ARCHIVE", "/path/to/locale")
+        mp.setenv("PATH", "/path/to/bin")
+        mp.setattr(Path, Path.exists.__name__, lambda self: True)
+
+        n.switch_to_configuration(
+            Path("/path/to/config"),
+            m.Action.TEST,
             sudo=True,
-            remote=target_host,
+            target_host=target_host,
+            install_bootloader=True,
+            specialisation="special",
         )
-    finally:
-        proc.communicate(timeout=1)
+    mock_run.assert_called_with(
+        [
+            *n.SWITCH_TO_CONFIGURATION_CMD_PREFIX,
+            config_path / "specialisation/special/bin/switch-to-configuration",
+            "test",
+        ],
+        env={
+            "LOCALE_ARCHIVE": p.PRESERVE_ENV,
+            "NIXOS_NO_CHECK": p.PRESERVE_ENV,
+            "NIXOS_INSTALL_BOOTLOADER": "1",
+        },
+        sudo=True,
+        remote=target_host,
+    )
 
 
 @patch(
