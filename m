From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos-rebuild-ng: extract constants for every Nix command
Date: Fri, 24 Oct 2025 22:23:51 +0000
Message-ID: <455383.patch.c39ea916a6f1@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/c39ea916a6f137b0f162dabb3d61e4268187946c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides the place to customize the Nix being executed without needing to use `propagatedBuildInputs`.
---
 .../nixos-rebuild-ng/0001-replacements.patch  |  26 ++++-
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix   |  26 ++---
 .../src/nixos_rebuild/constants.py            |   9 ++
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  49 +++++----
 .../nixos-rebuild-ng/src/tests/test_main.py   | 102 ++++++++++--------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py |  73 +++++++------
 6 files changed, 168 insertions(+), 117 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
index deceabacd253..b832cc322d1f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
@@ -5,15 +5,15 @@ Subject: [PATCH] nixos-rebuild-ng: patch out actual replacements
 
 Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src`
 ---
- nixos_rebuild/constants.py | 6 +++---
- pyproject.toml             | 6 +++---
- 2 files changed, 6 insertions(+), 6 deletions(-)
+ nixos_rebuild/constants.py | 20 ++++++++++----------
+ pyproject.toml             |  6 +++---
+ 2 files changed, 13 insertions(+), 13 deletions(-)
 
 diff --git a/nixos_rebuild/constants.py b/nixos_rebuild/constants.py
-index c567796c590b..daa856a11430 100644
+index 16164bbcd60b..e4423988c98a 100644
 --- a/nixos_rebuild/constants.py
 +++ b/nixos_rebuild/constants.py
-@@ -2,6 +2,6 @@ from typing import Final
+@@ -2,15 +2,15 @@ from typing import Final
  
  # These are replaced in a patch for the actual derivation; what's below supports running the tool
  # out of the Nixpkgs repository directly.
@@ -23,6 +23,22 @@ index c567796c590b..daa856a11430 100644
 +EXECUTABLE: Final[str] = "@executable@"
 +WITH_REEXEC: Final[bool] = @withReexec@
 +WITH_SHELL_FILES: Final[bool] = @withShellFiles@
+ 
+ # These names are replaced with absolute paths to Nix in the store.
+-NIX: Final[str] = "nix"
+-NIX_BUILD: Final[str] = "nix-build"
+-NIX_CHANNEL: Final[str] = "nix-channel"
+-NIX_COPY_CLOSURE: Final[str] = "nix-copy-closure"
+-NIX_ENV: Final[str] = "nix-env"
+-NIX_INSTANTIATE: Final[str] = "nix-instantiate"
+-NIX_STORE: Final[str] = "nix-store"
++NIX: Final[str] = "@nix@"
++NIX_BUILD: Final[str] = "@nix-build@"
++NIX_CHANNEL: Final[str] = "@nix-channel@"
++NIX_COPY_CLOSURE: Final[str] = "@nix-copy-closure@"
++NIX_ENV: Final[str] = "@nix-env@"
++NIX_INSTANTIATE: Final[str] = "@nix-instantiate@"
++NIX_STORE: Final[str] = "@nix-store@"
 diff --git a/pyproject.toml b/pyproject.toml
 index 757067db9f06..68dfa825a824 100644
 --- a/pyproject.toml
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index aff7e03be351..95f570b78465 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -45,23 +45,25 @@ buildPythonApplication {
     scdoc
   ];
 
-  propagatedBuildInputs = [
-    # Make sure that we use the Nix package we depend on, not something
-    # else from the PATH for nix-{env,instantiate,build}. This is
-    # important, because NixOS defaults the architecture of the rebuilt
-    # system to the architecture of the nix-* binaries used. So if on an
-    # amd64 system the user has an i686 Nix package in her PATH, then we
-    # would silently downgrade the whole system to be i686 NixOS on the
-    # next reboot.
-    # The binary will be included in the wrapper for Python.
-    (lib.getBin nix)
-  ];
-
   patches = [
     (replaceVars ./0001-replacements.patch {
       inherit executable version;
       withReexec = if withReexec then "True" else "False";
       withShellFiles = if withShellFiles then "True" else "False";
+
+      # Make sure that we use the Nix package we depend on, not the ambient Nix in the PATH.
+      #
+      # This is important, because NixOS defaults the architecture of the rebuilt system to the
+      # architecture of the nix-* binaries used. So if on an amd64 system the user has an i686 Nix
+      # package in her PATH, then we would silently downgrade the whole system to be i686 NixOS on
+      # the next reboot.
+      nix = lib.getExe' nix "nix";
+      nix-build = lib.getExe' nix "nix-build";
+      nix-channel = lib.getExe' nix "nix-channel";
+      nix-copy-closure = lib.getExe' nix "nix-copy-closure";
+      nix-env = lib.getExe' nix "nix-env";
+      nix-instantiate = lib.getExe' nix "nix-instantiate";
+      nix-store = lib.getExe' nix "nix-store";
     })
   ];
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index c567796c590b..16164bbcd60b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -5,3 +5,12 @@ from typing import Final
 EXECUTABLE: Final[str] = "nixos-rebuild-ng"
 WITH_REEXEC: Final[bool] = True
 WITH_SHELL_FILES: Final[bool] = True
+
+# These names are replaced with absolute paths to Nix in the store.
+NIX: Final[str] = "nix"
+NIX_BUILD: Final[str] = "nix-build"
+NIX_CHANNEL: Final[str] = "nix-channel"
+NIX_COPY_CLOSURE: Final[str] = "nix-copy-closure"
+NIX_ENV: Final[str] = "nix-env"
+NIX_INSTANTIATE: Final[str] = "nix-instantiate"
+NIX_STORE: Final[str] = "nix-store"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 9a7062c816eb..1821dc263877 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -13,6 +13,15 @@ from textwrap import dedent
 from typing import Final, Literal
 
 from . import tmpdir
+from .constants import (
+    NIX,
+    NIX_BUILD,
+    NIX_CHANNEL,
+    NIX_COPY_CLOSURE,
+    NIX_ENV,
+    NIX_INSTANTIATE,
+    NIX_STORE,
+)
 from .models import (
     Action,
     BuildAttr,
@@ -57,7 +66,7 @@ def build(
     Returns the built attribute as path.
     """
     run_args = [
-        "nix-build",
+        NIX_BUILD,
         build_attr.path,
         "--attr",
         build_attr.to_attr(attr),
@@ -77,7 +86,7 @@ def build_flake(
     Returns the built attribute as path.
     """
     run_args = [
-        "nix",
+        NIX,
         *FLAKE_FLAGS,
         "build",
         "--print-out-paths",
@@ -101,7 +110,7 @@ def build_remote(
     # > by the garbage collector
     r = run_wrapper(
         [
-            "nix-instantiate",
+            NIX_INSTANTIATE,
             build_attr.path,
             "--attr",
             build_attr.to_attr(attr),
@@ -122,7 +131,7 @@ def build_remote(
     try:
         r = run_wrapper(
             [
-                "nix-store",
+                NIX_STORE,
                 "--realise",
                 drv,
                 "--add-root",
@@ -152,7 +161,7 @@ def build_remote_flake(
 ) -> Path:
     r = run_wrapper(
         [
-            "nix",
+            NIX,
             *FLAKE_FLAGS,
             "eval",
             "--raw",
@@ -165,7 +174,7 @@ def build_remote_flake(
     copy_closure(drv, to_host=build_host, from_host=None, copy_flags=copy_flags)
     r = run_wrapper(
         [
-            "nix",
+            NIX,
             *FLAKE_FLAGS,
             "build",
             f"{drv}^*",
@@ -196,7 +205,7 @@ def copy_closure(
     def nix_copy_closure(host: Remote, to: bool) -> None:
         run_wrapper(
             [
-                "nix-copy-closure",
+                NIX_COPY_CLOSURE,
                 *dict_to_flags(copy_flags),
                 "--to" if to else "--from",
                 host.host,
@@ -208,7 +217,7 @@ def copy_closure(
     def nix_copy(to_host: Remote, from_host: Remote) -> None:
         run_wrapper(
             [
-                "nix",
+                NIX,
                 *FLAKE_FLAGS,
                 "copy",
                 *dict_to_flags(copy_flags),
@@ -248,7 +257,7 @@ def edit_flake(flake: Flake | None, flake_flags: Args | None = None) -> None:
     "Try to find and open NixOS configuration file in editor for Flake config."
     run_wrapper(
         [
-            "nix",
+            NIX,
             *FLAKE_FLAGS,
             "edit",
             *dict_to_flags(flake_flags),
@@ -262,7 +271,7 @@ def edit_flake(flake: Flake | None, flake_flags: Args | None = None) -> None:
 def find_file(file: str, nix_flags: Args | None = None) -> Path | None:
     "Find classic Nix file location."
     r = run_wrapper(
-        ["nix-instantiate", "--find-file", file, *dict_to_flags(nix_flags)],
+        [NIX_INSTANTIATE, "--find-file", file, *dict_to_flags(nix_flags)],
         stdout=PIPE,
         check=False,
     )
@@ -283,7 +292,7 @@ def get_build_image_name(
     )
     r = run_wrapper(
         [
-            "nix-instantiate",
+            NIX_INSTANTIATE,
             "--eval",
             "--strict",
             "--json",
@@ -310,7 +319,7 @@ def get_build_image_name_flake(
 ) -> str:
     r = run_wrapper(
         [
-            "nix",
+            NIX,
             "eval",
             "--json",
             flake.to_attr(
@@ -335,7 +344,7 @@ def get_build_image_variants(
     )
     r = run_wrapper(
         [
-            "nix-instantiate",
+            NIX_INSTANTIATE,
             "--eval",
             "--strict",
             "--json",
@@ -361,7 +370,7 @@ def get_build_image_variants_flake(
 ) -> ImageVariants:
     r = run_wrapper(
         [
-            "nix",
+            NIX,
             "eval",
             "--json",
             flake.to_attr("config.system.build.images"),
@@ -450,7 +459,7 @@ def get_generations_from_nix_env(
 
     # Using `nix-env --list-generations` needs root to lock the profile
     r = run_wrapper(
-        ["nix-env", "-p", profile.path, "--list-generations"],
+        [NIX_ENV, "-p", profile.path, "--list-generations"],
         stdout=PIPE,
         remote=target_host,
         sudo=sudo,
@@ -534,7 +543,7 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
 
 
 def repl(build_attr: BuildAttr, nix_flags: Args | None = None) -> None:
-    run_args = ["nix", "repl", "--file", build_attr.path]
+    run_args = [NIX, "repl", "--file", build_attr.path]
     if build_attr.attr:
         run_args.append(build_attr.attr)
     run_wrapper([*run_args, *dict_to_flags(nix_flags)])
@@ -554,7 +563,7 @@ def repl_flake(flake: Flake, flake_flags: Args | None = None) -> None:
     )
     run_wrapper(
         [
-            "nix",
+            NIX,
             *FLAKE_FLAGS,
             "repl",
             "--impure",
@@ -568,7 +577,7 @@ def repl_flake(flake: Flake, flake_flags: Args | None = None) -> None:
 def rollback(profile: Profile, target_host: Remote | None, sudo: bool) -> Path:
     "Rollback Nix profile, like one created by `nixos-rebuild switch`."
     run_wrapper(
-        ["nix-env", "--rollback", "-p", profile.path],
+        [NIX_ENV, "--rollback", "-p", profile.path],
         remote=target_host,
         sudo=sudo,
     )
@@ -631,7 +640,7 @@ def set_profile(
             raise NixOSRebuildError(msg)
 
     run_wrapper(
-        ["nix-env", "-p", profile.path, "--set", path_to_config],
+        [NIX_ENV, "-p", profile.path, "--set", path_to_config],
         remote=target_host,
         sudo=sudo,
     )
@@ -700,7 +709,7 @@ def upgrade_channels(all_channels: bool = False, sudo: bool = False) -> None:
             or (channel_path / ".update-on-nixos-rebuild").exists()
         ):
             run_wrapper(
-                ["nix-channel", "--update", channel_path.name],
+                [NIX_CHANNEL, "--update", channel_path.name],
                 check=False,
                 sudo=sudo,
             )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index cdd4e65b17e6..fe2da287ba88 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -10,6 +10,14 @@ from unittest.mock import ANY, Mock, call, patch
 import pytest
 
 import nixos_rebuild as nr
+from nixos_rebuild.constants import (
+    NIX,
+    NIX_BUILD,
+    NIX_COPY_CLOSURE,
+    NIX_ENV,
+    NIX_INSTANTIATE,
+    NIX_STORE,
+)
 
 from .helpers import get_qualified_name
 
@@ -139,11 +147,11 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate":
+        if args[0] == NIX_INSTANTIATE:
             return CompletedProcess([], 0, str(nixpkgs_path))
         elif args[0] == "git" and "rev-parse" in args:
             return CompletedProcess([], 0, "nixpkgs-rev")
-        elif args[0] == "nix-build":
+        elif args[0] == NIX_BUILD:
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -156,7 +164,7 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
     mock_run.assert_has_calls(
         [
             call(
-                ["nix-instantiate", "--find-file", "nixpkgs", "-vvv"],
+                [NIX_INSTANTIATE, "--find-file", "nixpkgs", "-vvv"],
                 stdout=PIPE,
                 check=False,
                 **DEFAULT_RUN_KWARGS,
@@ -174,7 +182,7 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
             ),
             call(
                 [
-                    "nix-build",
+                    NIX_BUILD,
                     "<nixpkgs/nixos>",
                     "--attr",
                     "config.system.build.toplevel",
@@ -187,7 +195,7 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
             ),
             call(
                 [
-                    "nix-env",
+                    NIX_ENV,
                     "-p",
                     Path("/nix/var/nix/profiles/system"),
                     "--set",
@@ -229,7 +237,7 @@ def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-build":
+        if args[0] == NIX_BUILD:
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -254,7 +262,7 @@ def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    "nix-build",
+                    NIX_BUILD,
                     "<nixpkgs/nixos>",
                     "--attr",
                     "config.system.build.vm",
@@ -278,13 +286,13 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix" and "eval" in args:
+        if args[0] == NIX and "eval" in args:
             return CompletedProcess(
                 [],
                 0,
                 '"nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd"',
             )
-        elif args[0] == "nix":
+        elif args[0] == NIX:
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -307,7 +315,7 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "eval",
                     "--json",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.images',
@@ -320,7 +328,7 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
             ),
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "build",
@@ -333,7 +341,7 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
             ),
             call(
                 [
-                    "nix",
+                    NIX,
                     "eval",
                     "--json",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure.passthru.filePath',
@@ -357,7 +365,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix":
+        if args[0] == NIX:
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -386,7 +394,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "build",
@@ -405,7 +413,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
             call(
                 [
                     "sudo",
-                    "nix-env",
+                    NIX_ENV,
                     "-p",
                     Path("/nix/var/nix/profiles/system"),
                     "--set",
@@ -459,13 +467,13 @@ def test_execute_nix_switch_build_target_host(
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix":
+        if args[0] == NIX:
             return CompletedProcess([], 0, str(config_path))
-        elif args[0] == "nix-instantiate" and "--find-file" in args:
+        elif args[0] == NIX_INSTANTIATE and "--find-file" in args:
             return CompletedProcess([], 1)
-        elif args[0] == "nix-instantiate":
+        elif args[0] == NIX_INSTANTIATE:
             return CompletedProcess([], 0, str(config_path))
-        elif args[0] == "ssh" and "nix-store" in args:
+        elif args[0] == "ssh" and NIX_STORE in args:
             return CompletedProcess([], 0, "/tmp/tmpdir/config")
         elif args[0] == "ssh" and "mktemp" in args:
             return CompletedProcess([], 0, "/tmp/tmpdir")
@@ -501,7 +509,7 @@ def test_execute_nix_switch_build_target_host(
         [
             call(
                 [
-                    "nix-instantiate",
+                    NIX_INSTANTIATE,
                     "--find-file",
                     "nixpkgs",
                     "--include",
@@ -515,7 +523,7 @@ def test_execute_nix_switch_build_target_host(
             ),
             call(
                 [
-                    "nix-instantiate",
+                    NIX_INSTANTIATE,
                     "<nixpkgs/nixos>",
                     "--attr",
                     "config.system.build.toplevel",
@@ -531,7 +539,7 @@ def test_execute_nix_switch_build_target_host(
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
-                ["nix-copy-closure", "--to", "user@build-host", config_path],
+                [NIX_COPY_CLOSURE, "--to", "user@build-host", config_path],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
             ),
@@ -556,7 +564,7 @@ def test_execute_nix_switch_build_target_host(
                     *nr.process.SSH_DEFAULT_OPTS,
                     "user@build-host",
                     "--",
-                    "nix-store",
+                    NIX_STORE,
                     "--realise",
                     str(config_path),
                     "--add-root",
@@ -595,7 +603,7 @@ def test_execute_nix_switch_build_target_host(
             ),
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "copy",
@@ -615,7 +623,7 @@ def test_execute_nix_switch_build_target_host(
                     "user@target-host",
                     "--",
                     "sudo",
-                    "nix-env",
+                    NIX_ENV,
                     "-p",
                     "/nix/var/nix/profiles/system",
                     "--set",
@@ -673,7 +681,7 @@ def test_execute_nix_switch_flake_target_host(
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix":
+        if args[0] == NIX:
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -698,7 +706,7 @@ def test_execute_nix_switch_flake_target_host(
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "build",
@@ -711,7 +719,7 @@ def test_execute_nix_switch_flake_target_host(
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
-                ["nix-copy-closure", "--to", "user@localhost", config_path],
+                [NIX_COPY_CLOSURE, "--to", "user@localhost", config_path],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
             ),
@@ -722,7 +730,7 @@ def test_execute_nix_switch_flake_target_host(
                     "user@localhost",
                     "--",
                     "sudo",
-                    "nix-env",
+                    NIX_ENV,
                     "-p",
                     "/nix/var/nix/profiles/system",
                     "--set",
@@ -780,9 +788,9 @@ def test_execute_nix_switch_flake_build_host(
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix" and "eval" in args:
+        if args[0] == NIX and "eval" in args:
             return CompletedProcess([], 0, str(config_path))
-        elif args[0] == "ssh" and "nix" in args:
+        elif args[0] == "ssh" and NIX in args:
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -806,7 +814,7 @@ def test_execute_nix_switch_flake_build_host(
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "eval",
@@ -818,7 +826,7 @@ def test_execute_nix_switch_flake_build_host(
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
-                ["nix-copy-closure", "--to", "user@localhost", config_path],
+                [NIX_COPY_CLOSURE, "--to", "user@localhost", config_path],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
             ),
@@ -828,7 +836,7 @@ def test_execute_nix_switch_flake_build_host(
                     *nr.process.SSH_DEFAULT_OPTS,
                     "user@localhost",
                     "--",
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "'nix-command flakes'",
                     "build",
@@ -842,7 +850,7 @@ def test_execute_nix_switch_flake_build_host(
             ),
             call(
                 [
-                    "nix-copy-closure",
+                    NIX_COPY_CLOSURE,
                     "--from",
                     "user@localhost",
                     config_path,
@@ -852,7 +860,7 @@ def test_execute_nix_switch_flake_build_host(
             ),
             call(
                 [
-                    "nix-env",
+                    NIX_ENV,
                     "-p",
                     Path("/nix/var/nix/profiles/system"),
                     "--set",
@@ -885,7 +893,7 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     nixpkgs_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate":
+        if args[0] == NIX_INSTANTIATE:
             return CompletedProcess([], 0, str(nixpkgs_path))
         elif args[0] == "git":
             return CompletedProcess([], 0, "")
@@ -911,7 +919,7 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
     mock_run.assert_has_calls(
         [
             call(
-                ["nix-instantiate", "--find-file", "nixpkgs"],
+                [NIX_INSTANTIATE, "--find-file", "nixpkgs"],
                 check=False,
                 stdout=PIPE,
                 **DEFAULT_RUN_KWARGS,
@@ -931,7 +939,7 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
             ),
             call(
                 [
-                    "nix-env",
+                    NIX_ENV,
                     "--rollback",
                     "-p",
                     Path("/nix/var/nix/profiles/system"),
@@ -972,7 +980,7 @@ def test_execute_build(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    "nix-build",
+                    NIX_BUILD,
                     "<nixpkgs/nixos>",
                     "--attr",
                     "config.system.build.toplevel",
@@ -1015,7 +1023,7 @@ def test_execute_build_dry_run_build_and_target_remote(
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "eval",
@@ -1027,7 +1035,7 @@ def test_execute_build_dry_run_build_and_target_remote(
                 **DEFAULT_RUN_KWARGS,
             ),
             call(
-                ["nix-copy-closure", "--to", "user@build-host", config_path],
+                [NIX_COPY_CLOSURE, "--to", "user@build-host", config_path],
                 check=True,
                 **DEFAULT_RUN_KWARGS,
             ),
@@ -1037,7 +1045,7 @@ def test_execute_build_dry_run_build_and_target_remote(
                     *nr.process.SSH_DEFAULT_OPTS,
                     "user@build-host",
                     "--",
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "'nix-command flakes'",
                     "build",
@@ -1059,7 +1067,7 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix":
+        if args[0] == NIX:
             return CompletedProcess([], 0, str(config_path))
         elif args[0] == "test":
             return CompletedProcess([], 1)
@@ -1077,7 +1085,7 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "build",
@@ -1112,7 +1120,7 @@ def test_execute_test_rollback(
     mock_run: Mock,
 ) -> None:
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-env":
+        if args[0] == NIX_ENV:
             return CompletedProcess(
                 [],
                 0,
@@ -1138,7 +1146,7 @@ def test_execute_test_rollback(
         [
             call(
                 [
-                    "nix-env",
+                    NIX_ENV,
                     "-p",
                     Path("/nix/var/nix/profiles/system-profiles/foo"),
                     "--list-generations",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 6cc525410fe4..4f12e5bb1eb7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -11,6 +11,15 @@ from pytest import MonkeyPatch
 import nixos_rebuild.models as m
 import nixos_rebuild.nix as n
 import nixos_rebuild.process as p
+from nixos_rebuild.constants import (
+    NIX,
+    NIX_BUILD,
+    NIX_CHANNEL,
+    NIX_COPY_CLOSURE,
+    NIX_ENV,
+    NIX_INSTANTIATE,
+    NIX_STORE,
+)
 
 from .helpers import get_qualified_name
 
@@ -28,7 +37,7 @@ def test_build(mock_run: Mock) -> None:
     ) == Path("/path/to/file")
     mock_run.assert_called_with(
         [
-            "nix-build",
+            NIX_BUILD,
             "<nixpkgs/nixos>",
             "--attr",
             "config.system.build.attr",
@@ -42,7 +51,7 @@ def test_build(mock_run: Mock) -> None:
         "config.system.build.attr", m.BuildAttr(Path("file"), "preAttr")
     ) == Path("/path/to/file")
     mock_run.assert_called_with(
-        ["nix-build", Path("file"), "--attr", "preAttr.config.system.build.attr"],
+        [NIX_BUILD, Path("file"), "--attr", "preAttr.config.system.build.attr"],
         stdout=PIPE,
     )
 
@@ -63,7 +72,7 @@ def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) ->
     ) == Path("/path/to/file")
     mock_run.assert_called_with(
         [
-            "nix",
+            NIX,
             "--extra-experimental-features",
             "nix-command flakes",
             "build",
@@ -88,11 +97,11 @@ def test_build_remote(
     def run_wrapper_side_effect(
         args: list[str], **kwargs: Any
     ) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate":
+        if args[0] == NIX_INSTANTIATE:
             return CompletedProcess([], 0, stdout=" \n/path/to/file\n ")
         elif args[0] == "mktemp":
             return CompletedProcess([], 0, stdout=" \n/tmp/tmpdir\n ")
-        elif args[0] == "nix-store":
+        elif args[0] == NIX_STORE:
             return CompletedProcess([], 0, stdout=" \n/tmp/tmpdir/config\n ")
         elif args[0] == "readlink":
             return CompletedProcess([], 0, stdout=" \n/path/to/config\n ")
@@ -115,7 +124,7 @@ def test_build_remote(
         [
             call(
                 [
-                    "nix-instantiate",
+                    NIX_INSTANTIATE,
                     "<nixpkgs/nixos>",
                     "--attr",
                     "preAttr.config.system.build.toplevel",
@@ -127,7 +136,7 @@ def test_build_remote(
             ),
             call(
                 [
-                    "nix-copy-closure",
+                    NIX_COPY_CLOSURE,
                     "--copy",
                     "--to",
                     "user@host",
@@ -144,7 +153,7 @@ def test_build_remote(
             ),
             call(
                 [
-                    "nix-store",
+                    NIX_STORE,
                     "--realise",
                     Path("/path/to/file"),
                     "--add-root",
@@ -189,7 +198,7 @@ def test_build_remote_flake(
         [
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "eval",
@@ -201,7 +210,7 @@ def test_build_remote_flake(
             ),
             call(
                 [
-                    "nix-copy-closure",
+                    NIX_COPY_CLOSURE,
                     "--copy",
                     "--to",
                     "user@host",
@@ -213,7 +222,7 @@ def test_build_remote_flake(
             ),
             call(
                 [
-                    "nix",
+                    NIX,
                     "--extra-experimental-features",
                     "nix-command flakes",
                     "build",
@@ -239,7 +248,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
     with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
         n.copy_closure(closure, target_host)
         mock_run.assert_called_with(
-            ["nix-copy-closure", "--to", "user@target.host", closure],
+            [NIX_COPY_CLOSURE, "--to", "user@target.host", closure],
             extra_env={"NIX_SSHOPTS": " ".join(p.SSH_DEFAULT_OPTS)},
         )
 
@@ -247,7 +256,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
     with patch(get_qualified_name(n.run_wrapper, n), autospec=True) as mock_run:
         n.copy_closure(closure, None, build_host, {"copy_flag": True})
         mock_run.assert_called_with(
-            ["nix-copy-closure", "--copy-flag", "--from", "user@build.host", closure],
+            [NIX_COPY_CLOSURE, "--copy-flag", "--from", "user@build.host", closure],
             extra_env={
                 "NIX_SSHOPTS": " ".join([*p.SSH_DEFAULT_OPTS, "--ssh build-opt"])
             },
@@ -261,7 +270,7 @@ def test_copy_closure(monkeypatch: MonkeyPatch) -> None:
         n.copy_closure(closure, target_host, build_host, {"copy_flag": True})
         mock_run.assert_called_with(
             [
-                "nix",
+                NIX,
                 "--extra-experimental-features",
                 "nix-command flakes",
                 "copy",
@@ -295,7 +304,7 @@ def test_edit_flake(mock_run: Mock) -> None:
     n.edit_flake(flake, {"commit_lock_file": True})
     mock_run.assert_called_with(
         [
-            "nix",
+            NIX,
             "--extra-experimental-features",
             "nix-command flakes",
             "edit",
@@ -329,7 +338,7 @@ def test_get_build_image_variants(mock_run: Mock, tmp_path: Path) -> None:
     }
     mock_run.assert_called_with(
         [
-            "nix-instantiate",
+            NIX_INSTANTIATE,
             "--eval",
             "--strict",
             "--json",
@@ -352,7 +361,7 @@ def test_get_build_image_variants(mock_run: Mock, tmp_path: Path) -> None:
     }
     mock_run.assert_called_with(
         [
-            "nix-instantiate",
+            NIX_INSTANTIATE,
             "--eval",
             "--strict",
             "--json",
@@ -392,7 +401,7 @@ def test_get_build_image_variants_flake(mock_run: Mock) -> None:
     }
     mock_run.assert_called_with(
         [
-            "nix",
+            NIX,
             "eval",
             "--json",
             "/flake.nix#myAttr.config.system.build.images",
@@ -495,7 +504,7 @@ def test_get_generations_from_nix_env(tmp_path: Path) -> None:
             m.Generation(id=2084, current=True, timestamp="2024-11-07 23:54:17"),
         ]
         mock_run.assert_called_with(
-            ["nix-env", "-p", path, "--list-generations"],
+            [NIX_ENV, "-p", path, "--list-generations"],
             stdout=PIPE,
             remote=None,
             sudo=False,
@@ -513,7 +522,7 @@ def test_get_generations_from_nix_env(tmp_path: Path) -> None:
             m.Generation(id=2084, current=True, timestamp="2024-11-07 23:54:17"),
         ]
         mock_run.assert_called_with(
-            ["nix-env", "-p", path, "--list-generations"],
+            [NIX_ENV, "-p", path, "--list-generations"],
             stdout=PIPE,
             remote=remote,
             sudo=True,
@@ -565,11 +574,11 @@ def test_list_generations(mock_get_generations: Mock, tmp_path: Path) -> None:
 def test_repl(mock_run: Mock) -> None:
     n.repl(m.BuildAttr("<nixpkgs/nixos>", None), {"nix_flag": True})
     mock_run.assert_called_with(
-        ["nix", "repl", "--file", "<nixpkgs/nixos>", "--nix-flag"]
+        [NIX, "repl", "--file", "<nixpkgs/nixos>", "--nix-flag"]
     )
 
     n.repl(m.BuildAttr(Path("file.nix"), "myAttr"))
-    mock_run.assert_called_with(["nix", "repl", "--file", Path("file.nix"), "myAttr"])
+    mock_run.assert_called_with([NIX, "repl", "--file", Path("file.nix"), "myAttr"])
 
 
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
@@ -589,7 +598,7 @@ def test_rollback(mock_run: Mock, tmp_path: Path) -> None:
 
     assert n.rollback(profile, None, False) == profile.path
     mock_run.assert_called_with(
-        ["nix-env", "--rollback", "-p", path],
+        [NIX_ENV, "--rollback", "-p", path],
         remote=None,
         sudo=False,
     )
@@ -597,7 +606,7 @@ def test_rollback(mock_run: Mock, tmp_path: Path) -> None:
     target_host = m.Remote("user@localhost", [], None)
     assert n.rollback(profile, target_host, True) == profile.path
     mock_run.assert_called_with(
-        ["nix-env", "--rollback", "-p", path],
+        [NIX_ENV, "--rollback", "-p", path],
         remote=target_host,
         sudo=True,
     )
@@ -624,7 +633,7 @@ def test_rollback_temporary_profile(tmp_path: Path) -> None:
         )
         mock_run.assert_called_with(
             [
-                "nix-env",
+                NIX_ENV,
                 "-p",
                 path,
                 "--list-generations",
@@ -641,7 +650,7 @@ def test_rollback_temporary_profile(tmp_path: Path) -> None:
         )
         mock_run.assert_called_with(
             [
-                "nix-env",
+                NIX_ENV,
                 "-p",
                 path,
                 "--list-generations",
@@ -670,7 +679,7 @@ def test_set_profile(mock_run: Mock) -> None:
     )
 
     mock_run.assert_called_with(
-        ["nix-env", "-p", profile_path, "--set", config_path],
+        [NIX_ENV, "-p", profile_path, "--set", config_path],
         remote=None,
         sudo=False,
     )
@@ -836,17 +845,15 @@ def test_upgrade_channels(
 
     n.upgrade_channels(all_channels=False, sudo=True)
     mock_run.assert_called_once_with(
-        ["nix-channel", "--update", "nixos"], check=False, sudo=True
+        [NIX_CHANNEL, "--update", "nixos"], check=False, sudo=True
     )
 
     mock_geteuid.return_value = 0
     n.upgrade_channels(all_channels=True, sudo=False)
     mock_run.assert_has_calls(
         [
-            call(["nix-channel", "--update", "nixos"], check=False, sudo=False),
-            call(
-                ["nix-channel", "--update", "nixos-hardware"], check=False, sudo=False
-            ),
-            call(["nix-channel", "--update", "home-manager"], check=False, sudo=False),
+            call([NIX_CHANNEL, "--update", "nixos"], check=False, sudo=False),
+            call([NIX_CHANNEL, "--update", "nixos-hardware"], check=False, sudo=False),
+            call([NIX_CHANNEL, "--update", "home-manager"], check=False, sudo=False),
         ]
     )
