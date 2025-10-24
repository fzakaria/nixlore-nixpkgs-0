From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos-rebuild-ng: prepare for using `nom build`
Date: Fri, 24 Oct 2025 22:23:54 +0000
Message-ID: <455383.patch.e9be87fef8d3@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/e9be87fef8d3e4e861f665fa1dc18a2f179f538d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nom` doesn't accept `--extra-experimental-features` before `nom build`; since `nix` accepts it anywhere in the command line, put it after the build.

The tests also need to be updated for the `NIX_OR_NOM` constant.
---
 .../nixos-rebuild-ng/0001-replacements.patch  | 11 +++--
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix   |  1 +
 .../src/nixos_rebuild/constants.py            |  2 +
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  9 ++--
 .../nixos-rebuild-ng/src/tests/test_main.py   | 41 ++++++++++---------
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py |  9 ++--
 6 files changed, 41 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
index 3c59e4aac9ca..41f12ae69caa 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
@@ -5,15 +5,15 @@ Subject: [PATCH] nixos-rebuild-ng: patch out actual replacements
 
 Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src HEAD^1`
 ---
- nixos_rebuild/constants.py | 16 ++++++++--------
+ nixos_rebuild/constants.py | 18 +++++++++---------
  pyproject.toml             |  6 +++---
- 2 files changed, 11 insertions(+), 11 deletions(-)
+ 2 files changed, 12 insertions(+), 12 deletions(-)
 
 diff --git a/nixos_rebuild/constants.py b/nixos_rebuild/constants.py
-index ae38b3ef297b..a33be661a17e 100644
+index f79922ea5c87..ee4fc0c49373 100644
 --- a/nixos_rebuild/constants.py
 +++ b/nixos_rebuild/constants.py
-@@ -2,13 +2,13 @@ from typing import Final
+@@ -2,15 +2,15 @@ from typing import Final
  
  # The name of this executable, for purposes of replacing `nixos-rebuild`.
  # The derivation replaces this using a patch file.
@@ -21,7 +21,9 @@ index ae38b3ef297b..a33be661a17e 100644
 +EXECUTABLE: Final[str] = "@executable@"
  
  # These names are replaced with absolute paths to Nix in the store in the derivation.
+ # Some of these names could be either `nix` or `nom`, and are called out as such.
 -NIX: Final[str] = "nix"
+-NIX_OR_NOM: Final[str] = "nix"
 -NIX_BUILD: Final[str] = "nix-build"
 -NIX_CHANNEL: Final[str] = "nix-channel"
 -NIX_COPY_CLOSURE: Final[str] = "nix-copy-closure"
@@ -29,6 +31,7 @@ index ae38b3ef297b..a33be661a17e 100644
 -NIX_INSTANTIATE: Final[str] = "nix-instantiate"
 -NIX_STORE: Final[str] = "nix-store"
 +NIX: Final[str] = "@nix@"
++NIX_OR_NOM: Final[str] = "@nix-or-nom@"
 +NIX_BUILD: Final[str] = "@nix-build@"
 +NIX_CHANNEL: Final[str] = "@nix-channel@"
 +NIX_COPY_CLOSURE: Final[str] = "@nix-copy-closure@"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index c97299ec56a6..9f30205e76d2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -56,6 +56,7 @@ buildPythonApplication {
       # package in her PATH, then we would silently downgrade the whole system to be i686 NixOS on
       # the next reboot.
       nix = lib.getExe' nix "nix";
+      nix-or-nom = lib.getExe' nix "nix";
       nix-build = lib.getExe' nix "nix-build";
       nix-channel = lib.getExe' nix "nix-channel";
       nix-copy-closure = lib.getExe' nix "nix-copy-closure";
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index ae38b3ef297b..f79922ea5c87 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -5,7 +5,9 @@ from typing import Final
 EXECUTABLE: Final[str] = "nixos-rebuild-ng"
 
 # These names are replaced with absolute paths to Nix in the store in the derivation.
+# Some of these names could be either `nix` or `nom`, and are called out as such.
 NIX: Final[str] = "nix"
+NIX_OR_NOM: Final[str] = "nix"
 NIX_BUILD: Final[str] = "nix-build"
 NIX_CHANNEL: Final[str] = "nix-channel"
 NIX_COPY_CLOSURE: Final[str] = "nix-copy-closure"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 1821dc263877..b3972f4b5824 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -20,6 +20,7 @@ from .constants import (
     NIX_COPY_CLOSURE,
     NIX_ENV,
     NIX_INSTANTIATE,
+    NIX_OR_NOM,
     NIX_STORE,
 )
 from .models import (
@@ -86,9 +87,9 @@ def build_flake(
     Returns the built attribute as path.
     """
     run_args = [
-        NIX,
-        *FLAKE_FLAGS,
+        NIX_OR_NOM,
         "build",
+        *FLAKE_FLAGS,
         "--print-out-paths",
         flake.to_attr(attr),
         *dict_to_flags(flake_build_flags),
@@ -174,9 +175,9 @@ def build_remote_flake(
     copy_closure(drv, to_host=build_host, from_host=None, copy_flags=copy_flags)
     r = run_wrapper(
         [
-            NIX,
-            *FLAKE_FLAGS,
+            NIX_OR_NOM,
             "build",
+            *FLAKE_FLAGS,
             f"{drv}^*",
             "--print-out-paths",
             *dict_to_flags(flake_build_flags),
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index fe2da287ba88..487a7ea296f6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -16,6 +16,7 @@ from nixos_rebuild.constants import (
     NIX_COPY_CLOSURE,
     NIX_ENV,
     NIX_INSTANTIATE,
+    NIX_OR_NOM,
     NIX_STORE,
 )
 
@@ -286,16 +287,16 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == NIX and "eval" in args:
+        if args[0] not in (NIX, NIX_OR_NOM):
+            return CompletedProcess([], 0)
+        elif "eval" in args:
             return CompletedProcess(
                 [],
                 0,
                 '"nixos-image-azure-25.05.20250102.6df2492-x86_64-linux.vhd"',
             )
-        elif args[0] == NIX:
-            return CompletedProcess([], 0, str(config_path))
         else:
-            return CompletedProcess([], 0)
+            return CompletedProcess([], 0, str(config_path))
 
     mock_run.side_effect = run_side_effect
 
@@ -328,10 +329,10 @@ def test_execute_nix_build_image_flake(mock_run: Mock, tmp_path: Path) -> None:
             ),
             call(
                 [
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.images.azure',
                 ],
@@ -365,7 +366,7 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == NIX:
+        if args[0] in (NIX, NIX_OR_NOM):
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -394,10 +395,10 @@ def test_execute_nix_switch_flake(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
                     "-v",
@@ -681,7 +682,7 @@ def test_execute_nix_switch_flake_target_host(
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == NIX:
+        if args[0] in (NIX, NIX_OR_NOM):
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -706,10 +707,10 @@ def test_execute_nix_switch_flake_target_host(
         [
             call(
                 [
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     '/path/to/config#nixosConfigurations."hostname".config.system.build.toplevel',
                     "--no-link",
@@ -790,7 +791,7 @@ def test_execute_nix_switch_flake_build_host(
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
         if args[0] == NIX and "eval" in args:
             return CompletedProcess([], 0, str(config_path))
-        elif args[0] == "ssh" and NIX in args:
+        elif args[0] == "ssh" and (NIX in args or NIX_OR_NOM in args):
             return CompletedProcess([], 0, str(config_path))
         else:
             return CompletedProcess([], 0)
@@ -836,10 +837,10 @@ def test_execute_nix_switch_flake_build_host(
                     *nr.process.SSH_DEFAULT_OPTS,
                     "user@localhost",
                     "--",
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "'nix-command flakes'",
-                    "build",
                     f"'{config_path}^*'",
                     "--print-out-paths",
                     "--no-link",
@@ -1045,10 +1046,10 @@ def test_execute_build_dry_run_build_and_target_remote(
                     *nr.process.SSH_DEFAULT_OPTS,
                     "user@build-host",
                     "--",
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "'nix-command flakes'",
-                    "build",
                     f"'{config_path}^*'",
                     "--print-out-paths",
                     "--dry-run",
@@ -1067,7 +1068,7 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == NIX:
+        if args[0] in (NIX, NIX_OR_NOM):
             return CompletedProcess([], 0, str(config_path))
         elif args[0] == "test":
             return CompletedProcess([], 1)
@@ -1085,10 +1086,10 @@ def test_execute_test_flake(mock_run: Mock, tmp_path: Path) -> None:
         [
             call(
                 [
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "--print-out-paths",
                     'github:user/repo#nixosConfigurations."hostname".config.system.build.toplevel',
                     "--no-link",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 4f12e5bb1eb7..071e253ed02c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -18,6 +18,7 @@ from nixos_rebuild.constants import (
     NIX_COPY_CLOSURE,
     NIX_ENV,
     NIX_INSTANTIATE,
+    NIX_OR_NOM,
     NIX_STORE,
 )
 
@@ -72,10 +73,10 @@ def test_build_flake(mock_run: Mock, monkeypatch: MonkeyPatch, tmpdir: Path) ->
     ) == Path("/path/to/file")
     mock_run.assert_called_with(
         [
-            NIX,
+            NIX_OR_NOM,
+            "build",
             "--extra-experimental-features",
             "nix-command flakes",
-            "build",
             "--print-out-paths",
             '/flake.nix#nixosConfigurations."hostname".config.system.build.toplevel',
             "--no-link",
@@ -222,10 +223,10 @@ def test_build_remote_flake(
             ),
             call(
                 [
-                    NIX,
+                    NIX_OR_NOM,
+                    "build",
                     "--extra-experimental-features",
                     "nix-command flakes",
-                    "build",
                     "/path/to/file^*",
                     "--print-out-paths",
                     "--build",
