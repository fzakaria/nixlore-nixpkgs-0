From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: remove constants.EXECUTABLE
Date: Thu, 10 Dec 2026 20:39:35 +0000
Message-ID: <600490.patch.481b1233af18@nixpkgs.nixlore.dev>
In-Reply-To: <600490@nixpkgs.nixlore.dev>
References: <600490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600490/commits/481b1233af18a5a2f8ac44653612e7f26a216ba2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed anymore since we don't have multiple different executable
names.
---
 pkgs/by-name/ni/nixos-rebuild/package.nix     | 14 ++++-----
 .../src/nixos_rebuild/__init__.py             |  4 +--
 .../src/nixos_rebuild/constants.py            |  1 -
 .../src/nixos_rebuild/services.py             |  3 +-
 .../nixos-rebuild/src/tests/test_services.py  | 29 ++++++++-----------
 5 files changed, 20 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild/package.nix b/pkgs/by-name/ni/nixos-rebuild/package.nix
index 35a94e42e01e..e19e23095427 100644
--- a/pkgs/by-name/ni/nixos-rebuild/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild/package.nix
@@ -12,9 +12,6 @@
   # passthru.tests
   nixosTests,
 }:
-let
-  executable = "nixos-rebuild";
-in
 python3Packages.buildPythonApplication rec {
   pname = "nixos-rebuild";
   version = lib.trivial.release;
@@ -38,15 +35,14 @@ python3Packages.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace nixos_rebuild/constants.py \
-      --subst-var-by executable ${executable} \
       --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
   '';
 
   postInstall = lib.optionalString withShellFiles ''
-    scdoc < ${./nixos-rebuild.8.scd} > ${executable}.8
-    installManPage ${executable}.8
+    scdoc < ${./nixos-rebuild.8.scd} > nixos-rebuild.8
+    installManPage nixos-rebuild.8
 
-    installShellCompletion --cmd ${executable} \
+    installShellCompletion --cmd nixos-rebuild \
       --bash <(shtab --shell bash nixos_rebuild.get_main_parser) \
       --fish <(shtab --shell fish nixos_rebuild.get_main_parser) \
       --zsh <(shtab --shell zsh nixos_rebuild.get_main_parser)
@@ -64,7 +60,7 @@ python3Packages.buildPythonApplication rec {
         ps: with ps; [
           pytest
           # this is to help development (e.g.: better diffs) inside devShell
-          # only, do not use its helpers like `mocker`
+          # only; do not use its helpers like `mocker`
           pytest-mock
           ruff
           ty
@@ -113,6 +109,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.mit;
     maintainers = [ ];
     teams = [ lib.teams.nixos-rebuild ];
-    mainProgram = executable;
+    mainProgram = "nixos-rebuild";
   };
 }
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
index b6771d606672..16921b9964d8 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/__init__.py
@@ -5,7 +5,7 @@ from subprocess import CalledProcessError, run
 from typing import Final, assert_never
 
 from . import nix, services
-from .constants import EXECUTABLE, WITH_SHELL_FILES
+from .constants import WITH_SHELL_FILES
 from .elevate import NO_ELEVATOR, ElevatorKind
 from .models import Action, BuildAttr, Flake, GroupedNixArgs, Profile
 from .process import Remote
@@ -242,7 +242,7 @@ def parse_args(
 
     if args.help:
         if WITH_SHELL_FILES:
-            r = run(["man", "8", EXECUTABLE], check=False)
+            r = run(["man", "8", "nixos-rebuild"], check=False)
             parser.exit(r.returncode)
         else:
             parser.print_help()
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py
index 88f59111669f..52edee43155c 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/constants.py
@@ -4,7 +4,6 @@ from typing import Final
 # Build-time flags
 # Use strings to avoid breaking standalone (e.g.: `python -m nixos_rebuild`)
 # usage
-EXECUTABLE: Final[str] = "@executable@"
 # Use either `== "true"` if the default (e.g.: `python -m nixos_rebuild`) is
 # `False` or `!= "false"` if the default is `True`
 WITH_SHELL_FILES: Final[bool] = "@withShellFiles@" == "true"
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py
index 130cefdd4e86..5cc177058089 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/services.py
@@ -7,7 +7,6 @@ from pathlib import Path
 from typing import Final
 
 from . import nix, tmpdir
-from .constants import EXECUTABLE
 from .models import (
     Action,
     BuildAttr,
@@ -52,7 +51,7 @@ def reexec(
         )
 
     if drv:
-        new = drv / f"bin/{EXECUTABLE}"
+        new = drv / "bin/nixos-rebuild"
         current = Path(argv[0])
         if new != current:
             logger.debug(
diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py
index aa269e7d6646..c6fb444af60c 100644
--- a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py
@@ -151,20 +151,16 @@ def test__get_system_attr__build_image(
 @patch("os.execve", autospec=True)
 @patch(get_qualified_name(n.nix.run_wrapper, n.nix), autospec=True)
 @patch(get_qualified_name(s.nix.build), autospec=True)
-def test_reexec(
-    mock_build: Mock,
-    mock_run: Mock,
-    mock_execve: Mock,
-    monkeypatch: MonkeyPatch,
-) -> None:
+def test_reexec(mock_build: Mock, mock_run: Mock, mock_execve: Mock) -> None:
     mock_run.return_value = CompletedProcess([], 0, stdout="")
 
-    monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild")
     argv = ["/path/bin/nixos-rebuild", "switch", "--no-flake"]
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
+    # do not exec if there is no new version
     s.reexec(argv, args, grouped_nix_args)
+
     assert mock_build.mock_calls == [
         call(
             s.NIXOS_REBUILD_ATTR,
@@ -172,24 +168,25 @@ def test_reexec(
             {"build": True, "no_out_link": True},
         )
     ]
-    # do not exec if there is no new version
     mock_execve.assert_not_called()
 
+    # exec in the new version successfully
     mock_build.return_value = Path("/path/new")
 
     s.reexec(argv, args, grouped_nix_args)
-    # exec in the new version successfully
+
     mock_execve.assert_called_once_with(
         Path("/path/new/bin/nixos-rebuild"),
         ["/path/bin/nixos-rebuild", "switch", "--no-flake"],
         {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
     )
 
+    # exec in the previous version if the new version fails
     mock_execve.reset_mock()
     mock_execve.side_effect = [OSError("BOOM"), None]
 
     s.reexec(argv, args, grouped_nix_args)
-    # exec in the previous version if the new version fails
+
     mock_execve.assert_any_call(
         Path("/path/bin/nixos-rebuild"),
         ["/path/bin/nixos-rebuild", "switch", "--no-flake"],
@@ -200,38 +197,36 @@ def test_reexec(
 @patch.dict(os.environ, {}, clear=True)
 @patch("os.execve", autospec=True)
 @patch(get_qualified_name(s.nix.build_flake), autospec=True)
-def test_reexec_flake(
-    mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch
-) -> None:
-    monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild")
+def test_reexec_flake(mock_build: Mock, mock_execve: Mock) -> None:
     argv = ["/path/bin/nixos-rebuild", "switch", "--flake"]
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
+    # do not exec if there is no new version
     s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_called_once_with(
         s.NIXOS_REBUILD_ATTR,
         n.models.Flake(ANY, ANY),
         {"flake_build": True, "flake_eval": True, "no_link": True},
     )
-    # do not exec if there is no new version
     mock_execve.assert_not_called()
 
+    # exec in the new version successfully
     mock_build.return_value = Path("/path/new")
 
     s.reexec(argv, args, grouped_nix_args)
-    # exec in the new version successfully
+
     mock_execve.assert_called_once_with(
         Path("/path/new/bin/nixos-rebuild"),
         ["/path/bin/nixos-rebuild", "switch", "--flake"],
         {s.NIXOS_REBUILD_REEXEC_ENV: "1"},
     )
 
+    # exec in the previous version if the new version fails
     mock_execve.reset_mock()
     mock_execve.side_effect = [OSError("BOOM"), None]
 
     s.reexec(argv, args, grouped_nix_args)
-    # exec in the previous version if the new version fails
     mock_execve.assert_any_call(
         Path("/path/bin/nixos-rebuild"),
         ["/path/bin/nixos-rebuild", "switch", "--flake"],
