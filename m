From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-rebuild-ng: inject nixosVersionSuffix instead of writing .version-suffix
Date: Fri, 30 Oct 2026 12:51:10 +0000
Message-ID: <580966.patch.4a08a4ccf9a3@nixpkgs.nixlore.dev>
In-Reply-To: <580966@nixpkgs.nixlore.dev>
References: <580966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580966/commits/4a08a4ccf9a3b330bab9c97a0dc08786d46d1d67
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  14 +-
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  21 +-
 .../src/nixos_rebuild/services.py             |  46 +++--
 .../nixos-rebuild-ng/src/tests/test_main.py   | 192 +++++++++++-------
 .../src/tests/test_services.py                |   2 +-
 5 files changed, 157 insertions(+), 118 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index ce838d2dd5ba..aeaabd6727ca 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -363,18 +363,13 @@ def execute(argv: list[str]) -> None:
         nix.upgrade_channels(args.upgrade_all, args.elevator)
 
     action = Action(args.action)
-    # Only run shell scripts from the Nixpkgs tree if the action is
-    # "switch", "boot", or "test". With other actions (such as "build"),
-    # the user may reasonably expect that no code from the Nixpkgs tree is
-    # executed, so it's safe to run nixos-rebuild against a potentially
-    # untrusted tree.
-    can_run = (
+
+    can_reexec = (
         action in (Action.SWITCH, Action.BOOT, Action.TEST) and not args.store_path
     )
-
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
-    if can_run and not args.no_reexec:
+    if can_reexec and not args.no_reexec:
         services.reexec(argv, args, grouped_nix_args)
 
     profile = Profile.from_arg(args.profile_name)
@@ -390,9 +385,6 @@ def execute(argv: list[str]) -> None:
     if flake and (args.upgrade or args.upgrade_all):
         logger.warning("'--upgrade(-all)' flag has no effect for flake-based systems")
 
-    if can_run and not flake:
-        services.write_version_suffix(build_attr, grouped_nix_args)
-
     match action:
         case (
             Action.SWITCH
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 13147a099f22..c5e4dc9c7144 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -71,6 +71,7 @@ def build(
         build_attr.to_attr(attr),
         *dict_to_flags(build_flags),
     ]
+
     r = run_wrapper(run_args, stdout=PIPE)
     return Path(r.stdout.strip())
 
@@ -370,23 +371,17 @@ def get_nixpkgs_path_from_build_attr(
     build_attr: BuildAttr,
     instantiate_flags: Args | None = None,
 ) -> Path | None:
-    path = build_attr.resolved_path()
     r = run_wrapper(
         [
             "nix-instantiate",
             "--eval",
             "--strict",
-            "--expr",
-            textwrap.dedent(f"""
-            let
-              value = import {path};
-              set = if builtins.isFunction value then value {{}} else value;
-            in
-              set.{build_attr.to_attr("pkgs.path")}
-            """),
+            build_attr.path,
+            "--attr",
+            build_attr.to_attr("pkgs.path"),
             *dict_to_flags(instantiate_flags),
         ],
-        stdout=PIPE,
+        capture_output=True,
         check=False,
     )
     if r.returncode:
@@ -425,9 +420,7 @@ def get_build_image_attr(specialisation: str | None) -> str:
 
 
 def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
-    """Get Nixpkgs path as a Git revision.
-
-    Can be used to generate `.version-suffix` file."""
+    """Get Nixpkgs path as a Git revision."""
     if not nixpkgs_path:
         return None
 
@@ -456,7 +449,7 @@ def get_nixpkgs_rev(nixpkgs_path: Path | None) -> str | None:
             rev += "M"
         return f".git.{rev}"
     else:
-        return None
+        return "unknown"
 
 
 def get_generations(profile: Profile) -> list[Generation]:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index ba3471af5a4e..b50dd09c0b91 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -18,7 +18,7 @@ from .models import (
     Profile,
 )
 from .process import Remote, cleanup_ssh
-from .utils import tabulate
+from .utils import Args, tabulate
 
 NIXOS_REBUILD_ATTR: Final = "config.system.build.nixos-rebuild"
 NIXOS_REBUILD_REEXEC_ENV: Final = "_NIXOS_REBUILD_REEXEC"
@@ -48,7 +48,7 @@ def reexec(
         drv = nix.build(
             NIXOS_REBUILD_ATTR,
             build_attr,
-            grouped_nix_args.build_flags | {"no_out_link": True},
+            build_flags=grouped_nix_args.build_flags | {"no_out_link": True},
         )
 
     if drv:
@@ -155,6 +155,20 @@ def _rollback_system(
     return path_to_config
 
 
+def _get_version_args(
+    build_attr: BuildAttr,
+    grouped_nix_args: GroupedNixArgs,
+) -> Args:
+    nixpkgs_path = nix.get_nixpkgs_path_from_build_attr(
+        build_attr,
+        instantiate_flags=grouped_nix_args.build_flags,
+    )
+    if nixpkgs_rev := nix.get_nixpkgs_rev(nixpkgs_path):
+        return {"argstr": [["nixosVersionSuffix", nixpkgs_rev]]}
+
+    return {}
+
+
 def _build_system(
     attr: str,
     action: Action,
@@ -167,6 +181,11 @@ def _build_system(
     dry_run = action == Action.DRY_BUILD
     # actions that we will not add a /result symlink in CWD
     no_link = action in (Action.SWITCH, Action.BOOT, Action.TEST, Action.DRY_ACTIVATE)
+    if not flake:
+        version_args = _get_version_args(
+            build_attr=build_attr,
+            grouped_nix_args=grouped_nix_args,
+        )
 
     match (build_host, flake):
         case (Remote(_), Flake(_)):
@@ -194,14 +213,15 @@ def _build_system(
                 build_attr,
                 build_host,
                 realise_flags=grouped_nix_args.common_flags,
-                instantiate_flags=grouped_nix_args.build_flags,
+                instantiate_flags=version_args | grouped_nix_args.build_flags,
                 copy_flags=grouped_nix_args.copy_flags,
             )
         case (None, None):
             path_to_config = nix.build(
                 attr,
                 build_attr,
-                build_flags={"no_out_link": no_link, "dry_run": dry_run}
+                build_flags=version_args
+                | {"no_out_link": no_link, "dry_run": dry_run}
                 | grouped_nix_args.build_flags,
             )
 
@@ -406,21 +426,3 @@ def repl(
         )
     else:
         nix.repl(build_attr, grouped_nix_args.build_flags)
-
-
-def write_version_suffix(
-    build_attr: BuildAttr, grouped_nix_args: GroupedNixArgs
-) -> None:
-    nixpkgs_path = nix.get_nixpkgs_path_from_build_attr(
-        build_attr,
-        instantiate_flags=grouped_nix_args.build_flags,
-    )
-    rev = nix.get_nixpkgs_rev(nixpkgs_path)
-    if nixpkgs_path and rev:
-        try:
-            (nixpkgs_path / ".version-suffix").write_text(rev)
-        except OSError as error:
-            logger.debug(
-                "ignoring error while writing '.version-suffix' to nixpkgs: %s",
-                error,
-            )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 09426af2de49..38e640c02b2b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -249,17 +249,12 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
                 "nix-instantiate",
                 "--eval",
                 "--strict",
-                "--expr",
-                textwrap.dedent("""
-                let
-                  value = import <nixos-system>;
-                  set = if builtins.isFunction value then value {} else value;
-                in
-                  set.pkgs.path
-                """),
+                "<nixos-system>",
+                "--attr",
+                "pkgs.path",
                 "-vvv",
             ],
-            stdout=PIPE,
+            capture_output=True,
             check=False,
             **DEFAULT_RUN_KWARGS,
         ),
@@ -280,6 +275,9 @@ def test_execute_nix_boot(mock_run: Mock, tmp_path: Path) -> None:
                 "<nixos-system>",
                 "--attr",
                 "config.system.build.toplevel",
+                "--argstr",
+                "nixosVersionSuffix",
+                ".git.nixpkgs-rev",
                 "--no-out-link",
                 "-vvv",
             ],
@@ -414,6 +412,23 @@ def test_execute_nix_build_vm(mock_run: Mock, tmp_path: Path) -> None:
             capture_output=True,
             **DEFAULT_RUN_KWARGS,
         ),
+        call(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "pkgs.path",
+                "--include",
+                "nixos-config=./configuration.nix",
+                "--include",
+                "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
+            ],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
         call(
             [
                 "nix-build",
@@ -468,6 +483,19 @@ def test_execute_nix_build_vm_with_bootloader_and_specialisation(
             capture_output=True,
             **DEFAULT_RUN_KWARGS,
         ),
+        call(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "pkgs.path",
+            ],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
         call(
             [
                 "nix-build",
@@ -489,7 +517,7 @@ def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate" and "--eval" in args:
+        if args[0] == "nix-instantiate" and "--expr" in args:
             return CompletedProcess(
                 [],
                 0,
@@ -534,6 +562,19 @@ def test_execute_nix_build_image(mock_run: Mock, tmp_path: Path) -> None:
             stdout=PIPE,
             **DEFAULT_RUN_KWARGS,
         ),
+        call(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "pkgs.path",
+            ],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
         call(
             [
                 "nix-build",
@@ -571,7 +612,7 @@ def test_execute_nix_build_image_and_specialisation(
     config_path.touch()
 
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate" and "--eval" in args:
+        if args[0] == "nix-instantiate" and "--expr" in args:
             return CompletedProcess(
                 [],
                 0,
@@ -618,6 +659,19 @@ def test_execute_nix_build_image_and_specialisation(
             stdout=PIPE,
             **DEFAULT_RUN_KWARGS,
         ),
+        call(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "<nixpkgs/nixos>",
+                "--attr",
+                "pkgs.path",
+            ],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
         call(
             [
                 "nix-build",
@@ -942,7 +996,9 @@ def test_execute_nix_switch_build_target_host_custom_profile(
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
         if args[0] == "nix":
             return CompletedProcess([], 0, str(config_path))
-        elif args[0] == "nix-instantiate" and "--find-file" in args:
+        elif args[0] == "nix-instantiate" and (
+            "--find-file" in args or "--eval" in args
+        ):
             return CompletedProcess([], 1)
         elif args[0] == "nix-instantiate":
             return CompletedProcess([], 0, str(config_path))
@@ -984,8 +1040,8 @@ def test_execute_nix_switch_build_target_host_custom_profile(
     assert mock_run.mock_calls == [
         call(
             ["nix-instantiate", "--find-file", "nixos-system"],
-            check=False,
             capture_output=True,
+            check=False,
             **DEFAULT_RUN_KWARGS,
         ),
         call(
@@ -993,21 +1049,16 @@ def test_execute_nix_switch_build_target_host_custom_profile(
                 "nix-instantiate",
                 "--eval",
                 "--strict",
-                "--expr",
-                textwrap.dedent("""
-                let
-                  value = import <nixpkgs/nixos>;
-                  set = if builtins.isFunction value then value {} else value;
-                in
-                  set.pkgs.path
-                """),
+                "<nixpkgs/nixos>",
+                "--attr",
+                "pkgs.path",
                 "--include",
                 "nixos-config=./configuration.nix",
                 "--include",
                 "nixpkgs=$HOME/.nix-defexpr/channels/pinned_nixpkgs",
             ],
             check=False,
-            stdout=PIPE,
+            capture_output=True,
             **DEFAULT_RUN_KWARGS,
         ),
         call(
@@ -1494,16 +1545,9 @@ def test_execute_nix_switch_flake_build_host(
 
 
 @patch("subprocess.run", autospec=True)
-def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
-    nixpkgs_path = tmp_path / "nixpkgs"
-    (nixpkgs_path / ".git").mkdir(parents=True)
-
+def test_execute_switch_rollback(mock_run: Mock) -> None:
     def run_side_effect(args: list[str], **kwargs: Any) -> CompletedProcess[str]:
-        if args[0] == "nix-instantiate":
-            return CompletedProcess([], 0, str(nixpkgs_path))
-        elif args[0] == "git":
-            return CompletedProcess([], 0, "")
-        elif args[0] == "test":
+        if args[0] == "nix-instantiate" or args[0] == "test":
             return CompletedProcess([], 1)
         else:
             return CompletedProcess([], 0)
@@ -1528,37 +1572,6 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
             check=False,
             **DEFAULT_RUN_KWARGS,
         ),
-        call(
-            [
-                "nix-instantiate",
-                "--eval",
-                "--strict",
-                "--expr",
-                textwrap.dedent("""
-                let
-                  value = import <nixos-system>;
-                  set = if builtins.isFunction value then value {} else value;
-                in
-                  set.pkgs.path
-                """),
-            ],
-            check=False,
-            stdout=PIPE,
-            **DEFAULT_RUN_KWARGS,
-        ),
-        call(
-            [
-                "git",
-                "-C",
-                nixpkgs_path,
-                "rev-parse",
-                "--short",
-                "HEAD",
-            ],
-            check=False,
-            capture_output=True,
-            **DEFAULT_RUN_KWARGS,
-        ),
         call(
             [
                 "nix-env",
@@ -1588,30 +1601,69 @@ def test_execute_switch_rollback(mock_run: Mock, tmp_path: Path) -> None:
 
 @patch("subprocess.run", autospec=True)
 def test_execute_build(mock_run: Mock, tmp_path: Path) -> None:
+    nixpkgs_path = tmp_path / "nixpkgs"
+    (nixpkgs_path / ".git").mkdir(parents=True)
     config_path = tmp_path / "test"
     config_path.touch()
+    system_file = tmp_path / "system.nix"
     mock_run.side_effect = [
-        # nix-instantiate --find-file nixos-system
+        # nix-instantiate --eval ... --attr machine.pkgs.path
+        CompletedProcess([], 0, str(nixpkgs_path)),
+        # git rev-parse --short HEAD
+        CompletedProcess([], 0, "0f7c82403fd6\n"),
+        # git diff --quiet
         CompletedProcess([], 1),
-        # nixos_build_flake
+        # nix-build
         CompletedProcess([], 0, str(config_path)),
     ]
 
-    nr.execute(["nixos-rebuild", "build", "--no-flake", "--no-reexec"])
+    nr.execute(
+        [
+            "nixos-rebuild",
+            "build",
+            "--no-flake",
+            "--no-reexec",
+            "--file",
+            str(system_file),
+            "--attr",
+            "machine",
+        ]
+    )
 
     assert mock_run.mock_calls == [
         call(
-            ["nix-instantiate", "--find-file", "nixos-system"],
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                system_file,
+                "--attr",
+                "machine.pkgs.path",
+            ],
+            check=False,
             capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["git", "-C", nixpkgs_path, "rev-parse", "--short", "HEAD"],
+            check=False,
+            capture_output=True,
+            **DEFAULT_RUN_KWARGS,
+        ),
+        call(
+            ["git", "-C", nixpkgs_path, "diff", "--quiet"],
             check=False,
             **DEFAULT_RUN_KWARGS,
         ),
         call(
             [
                 "nix-build",
-                "<nixpkgs/nixos>",
+                system_file,
                 "--attr",
-                "config.system.build.toplevel",
+                "machine.config.system.build.toplevel",
+                "--argstr",
+                "nixosVersionSuffix",
+                ".git.0f7c82403fd6M",
             ],
             check=True,
             stdout=PIPE,
@@ -1842,7 +1894,7 @@ def test_execute_switch_store_path(mock_run: Mock, tmp_path: Path) -> None:
         ]
     )
 
-    # --store-path skips build and write_version_suffix, so only activation calls
+    # --store-path skips building, so only activation calls
     assert mock_run.mock_calls == [
         call(
             ["nix-instantiate", "--find-file", "nixos-system"],
@@ -1919,7 +1971,7 @@ def test_execute_switch_store_path_target_host(
         ]
     )
 
-    # --store-path skips build and write_version_suffix, so only copy/activation calls
+    # --store-path skips building, so only copy/activation calls
     assert mock_run.mock_calls == [
         call(
             ["nix-instantiate", "--find-file", "nixos-system"],
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index b503bb22f224..d2f26a29754e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -169,7 +169,7 @@ def test_reexec(
         call(
             s.NIXOS_REBUILD_ATTR,
             n.models.BuildAttr(ANY, ANY),
-            {"build": True, "no_out_link": True},
+            build_flags={"build": True, "no_out_link": True},
         )
     ]
     # do not exec if there is no new version
