From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-rebuild-ng: optionally use nix-output-monitor
Date: Mon, 27 Jul 2026 18:41:12 +0000
Message-ID: <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382/commits/10ec429b4c1b5fb4378b6332acdc81745eedd562
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `useNom` build-time flag (default false).

When enabled, a pinned nix-output-monitor is added to the wrapper PATH alongside nix.
nixos-rebuild uses `nom`/`nom-build` for local builds whenever stderr is a terminal, falling back to plain Nix otherwise.
This is because `nom` is a terminal application and is not appropriate for unattended usecases.

The NIXOS_REBUILD_USE_NOM environment variable overrides the build-time default at runtime.
Setting it to an empty value or "0" disables nom; any other value enables it, in which case nom is taken from PATH.

Remote builds are unaffected. Re-exec is unaffected.

Suggested-by: Thiago Kenji Okada <thiagokokada@gmail.com>
---
 .../ni/nixos-rebuild-ng/nixos-rebuild.8.scd   |  8 ++
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  | 10 ++-
 .../src/nixos_rebuild/constants.py            |  9 +++
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 22 +++++-
 .../src/nixos_rebuild/services.py             |  8 +-
 .../nixos-rebuild-ng/src/tests/test_main.py   | 10 +--
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 74 ++++++++++++++++++-
 .../src/tests/test_services.py                |  4 +
 8 files changed, 133 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
index 305c39a2c2ac..f06669984b1b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
@@ -391,6 +391,14 @@ NIXOS_REBUILD_NO_SYSTEMD_RUN
 	If set, then *nixos-rebuild* will run without the
 	_systemd-run_ wrapper.
 
+NIXOS_REBUILD_USE_NOM
+	Enables using *nix-output-monitor* (i.e.: *nom*) to display local
+	builds, overriding the build-time default (the _useNom_ package flag).
+	Setting it to an empty value or ‘0’ disables it instead. Even when
+	enabled, *nom* is only used when it is available in PATH and stderr is
+	a terminal; otherwise plain Nix is used. Builds on a *--build-host*
+	are unaffected.
+
 # FILES
 
 /etc/nixos/system.nix
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 8112f3d867f8..3b80ced875de 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -4,11 +4,13 @@
   installShellFiles,
   mkShell,
   nix,
+  nix-output-monitor,
   python3,
   python3Packages,
   runCommand,
   scdoc,
   withShellFiles ? true,
+  useNom ? false,
   # passthru.tests
   nixosTests,
 }:
@@ -41,12 +43,16 @@ python3Packages.buildPythonApplication rec {
     # next reboot.
     # The binary will be included in the wrapper for Python.
     (lib.getBin nix)
-  ];
+  ]
+  # For the same reason, pin nix-output-monitor when its use is enabled at
+  # build time, instead of picking up an ambient one from the PATH.
+  ++ lib.optionals useNom [ (lib.getBin nix-output-monitor) ];
 
   postPatch = ''
     substituteInPlace nixos_rebuild/constants.py \
       --subst-var-by executable ${executable} \
-      --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
+      --subst-var-by withShellFiles ${lib.boolToString withShellFiles} \
+      --subst-var-by useNom ${lib.boolToString useNom}
   '';
 
   postInstall = lib.optionalString withShellFiles ''
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index 88f59111669f..073741486563 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -1,4 +1,5 @@
 # mypy: disable-error-code=comparison-overlap
+import os
 from typing import Final
 
 # Build-time flags
@@ -8,3 +9,11 @@ EXECUTABLE: Final[str] = "@executable@"
 # Use either `== "true"` if the default (e.g.: `python -m nixos_rebuild`) is
 # `False` or `!= "false"` if the default is `True`
 WITH_SHELL_FILES: Final[bool] = "@withShellFiles@" == "true"
+# Whether using nix-output-monitor for builds is enabled: the
+# NIXOS_REBUILD_USE_NOM environment variable if set (empty and "0" meaning
+# false), the build-time flag otherwise
+USE_NOM: Final[bool] = (
+    env not in ("", "0")
+    if (env := os.environ.get("NIXOS_REBUILD_USE_NOM")) is not None
+    else "@useNom@" == "true"
+)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 5a4be4d1a557..bad7a8572d07 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -1,6 +1,7 @@
 import json
 import logging
 import os
+import shutil
 import sys
 import textwrap
 import uuid
@@ -51,17 +52,31 @@ SWITCH_TO_CONFIGURATION_CMD_PREFIX: Final = [
 logger: Final = logging.getLogger(__name__)
 
 
+def use_nix_or_nom(nix_cmd: str, nom_cmd: str, use_nom: bool) -> str:
+    """Select between plain Nix and nix-output-monitor for a build.
+
+    nix-output-monitor is never a dependency of this package; even when its
+    use is enabled, it is only picked up when it is already in PATH, and only
+    when stderr is a terminal (it draws its build tree there).
+    """
+    if use_nom and sys.stderr.isatty() and shutil.which(nom_cmd) is not None:
+        logger.debug("using %s from PATH to monitor the build", nom_cmd)
+        return nom_cmd
+    return nix_cmd
+
+
 def build(
     attr: str,
     build_attr: BuildAttr,
     build_flags: Args | None = None,
+    use_nom: bool = False,
 ) -> Path:
     """Build NixOS attribute using classic Nix.
 
     Returns the built attribute as path.
     """
     run_args = [
-        "nix-build",
+        use_nix_or_nom("nix-build", "nom-build", use_nom),
         build_attr.path,
         "--attr",
         build_attr.to_attr(attr),
@@ -75,15 +90,16 @@ def build_flake(
     attr: str,
     flake: Flake,
     flake_build_flags: Args | None = None,
+    use_nom: bool = False,
 ) -> Path:
     """Build NixOS attribute using Flakes.
 
     Returns the built attribute as path.
     """
     run_args = [
-        "nix",
-        *FLAKE_FLAGS,
+        use_nix_or_nom("nix", "nom", use_nom),
         "build",
+        *FLAKE_FLAGS,
         "--print-out-paths",
         flake.to_attr(attr),
         *dict_to_flags(flake_build_flags),
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 9994941ebb4d..46af4ab49a73 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -7,7 +7,7 @@ from pathlib import Path
 from typing import Final
 
 from . import nix, tmpdir
-from .constants import EXECUTABLE
+from .constants import EXECUTABLE, USE_NOM
 from .models import (
     Action,
     BuildAttr,
@@ -42,6 +42,7 @@ def reexec(
             grouped_nix_args.flake_build_flags
             | grouped_nix_args.flake_eval_flags
             | {"no_link": True},
+            use_nom=USE_NOM,
         )
     else:
         build_attr = BuildAttr.from_arg(args.attr, args.file)
@@ -49,6 +50,7 @@ def reexec(
             NIXOS_REBUILD_ATTR,
             build_attr,
             grouped_nix_args.build_flags | {"no_out_link": True},
+            use_nom=USE_NOM,
         )
 
     if drv:
@@ -151,6 +153,7 @@ def _build_system(
     flake: Flake | None,
     build_attr: BuildAttr,
     grouped_nix_args: GroupedNixArgs,
+    use_nom: bool,
 ) -> Path:
     dry_run = action == Action.DRY_BUILD
     # actions that we will not add a /result symlink in CWD
@@ -175,6 +178,7 @@ def _build_system(
                 flake_build_flags={"no_link": no_link, "dry_run": dry_run}
                 | grouped_nix_args.flake_build_flags
                 | grouped_nix_args.flake_eval_flags,
+                use_nom=use_nom,
             )
         case (Remote(_), None):
             path_to_config = nix.build_remote(
@@ -191,6 +195,7 @@ def _build_system(
                 build_attr,
                 build_flags={"no_out_link": no_link, "dry_run": dry_run}
                 | grouped_nix_args.build_flags,
+                use_nom=use_nom,
             )
 
     # In dry_run mode there is nothing to copy
@@ -318,6 +323,7 @@ def build_and_activate_system(
             flake=flake,
             build_attr=build_attr,
             grouped_nix_args=grouped_nix_args,
+            use_nom=USE_NOM,
         )
 
     if target_host is not None and not args.rollback:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 12bacafba8d5..7a9d356c30ce 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -344,9 +344,9 @@ def test_execute_nix_build(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "nix",
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
                     "--no-link",
@@ -476,9 +476,9 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "nix",
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure',
                 ],
@@ -552,9 +552,9 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "nix",
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
                     "--no-link",
@@ -901,9 +901,9 @@ def test_execute_nix_switch_flake_target_host(
             call(
                 [
                     "nix",
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
                     "--no-link",
@@ -1341,9 +1341,9 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "nix",
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     'github:user/repo#nixosConfigurations."hostname".config.system.build.toplevel',
                     "--no-link",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 848a09bb742b..49ddfafaa62d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -19,6 +19,78 @@ from .helpers import get_qualified_name
 SUDO = e.SudoElevator()
 
 
+@patch("shutil.which", autospec=True)
+def test_use_nix_or_nom(mock_which: Mock, monkeypatch: MonkeyPatch) -> None:
+    mock_stderr = Mock(spec=sys.stderr)
+    monkeypatch.setattr(sys, "stderr", mock_stderr)
+
+    mock_stderr.isatty.return_value = True
+    mock_which.return_value = "/path/to/nom-build"
+    assert n.use_nix_or_nom("nix-build", "nom-build", use_nom=True) == "nom-build"
+    assert n.use_nix_or_nom("nix-build", "nom-build", use_nom=False) == "nix-build"
+
+    # fall back to plain Nix when nom is not in PATH
+    mock_which.return_value = None
+    assert n.use_nix_or_nom("nix-build", "nom-build", use_nom=True) == "nix-build"
+
+    # fall back to plain Nix when stderr is not a terminal
+    mock_stderr.isatty.return_value = False
+    mock_which.return_value = "/path/to/nom-build"
+    assert n.use_nix_or_nom("nix-build", "nom-build", use_nom=True) == "nix-build"
+
+
+@patch("sys.stderr.isatty", return_value=True)
+@patch("shutil.which", autospec=True, return_value="/path/to/nom-build")
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
+)
+def test_build_with_nom(mock_run: Mock, mock_which: Mock, mock_isatty: Mock) -> None:
+    assert n.build(
+        "config.system.build.attr",
+        m.BuildAttr("<nixpkgs/nixos>", None),
+        use_nom=True,
+    ) == Path("/path/to/file")
+    mock_run.assert_called_with(
+        ["nom-build", "<nixpkgs/nixos>", "--attr", "config.system.build.attr"],
+        stdout=PIPE,
+    )
+
+
+@patch("sys.stderr.isatty", return_value=True)
+@patch("shutil.which", autospec=True, return_value="/path/to/nom")
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
+)
+def test_build_flake_with_nom(
+    mock_run: Mock,
+    mock_which: Mock,
+    mock_isatty: Mock,
+    monkeypatch: MonkeyPatch,
+    tmpdir: Path,
+) -> None:
+    monkeypatch.chdir(tmpdir)
+    flake = m.Flake.parse("/flake.nix#hostname")
+
+    assert n.build_flake("config.system.build.toplevel", flake, use_nom=True) == Path(
+        "/path/to/file"
+    )
+    mock_run.assert_called_with(
+        [
+            "nom",
+            "build",
+            "--extra-experimental-features",
+            "nix-command flakes",
+            "--print-out-paths",
+            '/flake.nix#nixosConfigurations."hostname".config.system.build.toplevel',
+        ],
+        stdout=PIPE,
+    )
+
+
 @patch(
     get_qualified_name(n.run_wrapper, n),
     autospec=True,
@@ -68,9 +140,9 @@ def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) ->
     mock_run.assert_called_with(
         [
             "nix",
+            "build",
             "--extra-experimental-features",
             "nix-command flakes",
-            "build",
             "--print-out-paths",
             '/flake.nix#nixosConfigurations."hostname".config.system.build.toplevel',
             "--no-link",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 6bd823b1d48d..f49b88a3caba 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -11,6 +11,7 @@ import nixos_rebuild.services as s
 from .helpers import get_qualified_name
 
 
+@patch.object(s, "USE_NOM", False)
 @patch.dict(os.environ, {}, clear=True)
 @patch("os.execve", autospec=True)
 @patch(get_qualified_name(n.nix.run_wrapper, n.nix), autospec=True)
@@ -39,6 +40,7 @@ def test_reexec(
                 s.NIXOS_REBUILD_ATTR,
                 n.models.BuildAttr(ANY, ANY),
                 {"build": True, "no_out_link": True},
+                use_nom=False,
             )
         ]
     )
@@ -67,6 +69,7 @@ def test_reexec(
     )
 
 
+@patch.object(s, "USE_NOM", False)
 @patch.dict(os.environ, {}, clear=True)
 @patch("os.execve", autospec=True)
 @patch(get_qualified_name(s.nix.build_flake), autospec=True)
@@ -90,6 +93,7 @@ def test_reexec_flake(
         s.NIXOS_REBUILD_ATTR,
         n.models.Flake(ANY, ANY),
         {"flake_build": True, "flake_eval": True, "no_link": True},
+        use_nom=False,
     )
     # do not exec if there is no new version
     mock_execve.assert_not_called()
