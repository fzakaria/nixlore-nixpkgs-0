From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos-rebuild-ng: refactor code using GroupedNixArgs
Date: Wed, 05 Nov 2025 16:14:12 +0000
Message-ID: <458863.patch.b2bdf0b379e0@nixpkgs.nixlore.dev>
In-Reply-To: <458863@nixpkgs.nixlore.dev>
References: <458863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458863/commits/b2bdf0b379e0de7c96999c197170238ef1796c75
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             | 27 ++----
 .../src/nixos_rebuild/models.py               | 31 +++++++
 .../src/nixos_rebuild/services.py             | 91 +++++++++----------
 .../src/tests/test_services.py                | 37 ++++++--
 4 files changed, 108 insertions(+), 78 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 539816cabeba..f17de4ae96f3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -6,7 +6,7 @@ from typing import Final, assert_never
 
 from . import nix, services
 from .constants import EXECUTABLE, WITH_REEXEC, WITH_SHELL_FILES
-from .models import Action, BuildAttr, Flake, Profile
+from .models import Action, BuildAttr, Flake, GroupedNixArgs, Profile
 from .process import Remote
 from .utils import LogFormatter
 
@@ -268,15 +268,7 @@ def parse_args(
 
 def execute(argv: list[str]) -> None:
     args, args_groups = parse_args(argv)
-
-    common_flags = vars(args_groups["common_flags"])
-    common_build_flags = common_flags | vars(args_groups["common_build_flags"])
-    build_flags = common_build_flags | vars(args_groups["classic_build_flags"])
-    flake_common_flags = common_flags | vars(args_groups["flake_common_flags"])
-    flake_build_flags = common_build_flags | flake_common_flags
-    copy_flags = common_flags | vars(args_groups["copy_flags"])
-    if build_flags.get("no_build_output"):
-        flake_build_flags = flake_build_flags | {"no_link": True}
+    grouped_nix_args = GroupedNixArgs.from_parsed_args_groups(args_groups)
 
     if args.upgrade or args.upgrade_all:
         nix.upgrade_channels(args.upgrade_all, args.sudo)
@@ -292,7 +284,7 @@ def execute(argv: list[str]) -> None:
     # Re-exec to a newer version of the script before building to ensure we get
     # the latest fixes
     if WITH_REEXEC and can_run and not args.no_reexec:
-        services.reexec(argv, args, build_flags, flake_build_flags)
+        services.reexec(argv, args, grouped_nix_args)
 
     profile = Profile.from_arg(args.profile_name)
     target_host = Remote.from_arg(args.target_host, args.ask_sudo_password)
@@ -301,7 +293,7 @@ def execute(argv: list[str]) -> None:
     flake = Flake.from_arg(args.flake, target_host)
 
     if can_run and not flake:
-        services.write_version_suffix(build_flags)
+        services.write_version_suffix(grouped_nix_args)
 
     match action:
         case (
@@ -323,15 +315,11 @@ def execute(argv: list[str]) -> None:
                 profile=profile,
                 flake=flake,
                 build_attr=build_attr,
-                build_flags=build_flags,
-                common_flags=common_flags,
-                copy_flags=copy_flags,
-                flake_build_flags=flake_build_flags,
-                flake_common_flags=flake_common_flags,
+                grouped_nix_args=grouped_nix_args,
             )
 
         case Action.EDIT:
-            services.edit(flake=flake, flake_build_flags=flake_build_flags)
+            services.edit(flake=flake, grouped_nix_args=grouped_nix_args)
 
         case Action.DRY_RUN:
             raise AssertionError("DRY_RUN should be a DRY_BUILD alias")
@@ -343,8 +331,7 @@ def execute(argv: list[str]) -> None:
             services.repl(
                 flake=flake,
                 build_attr=build_attr,
-                flake_build_flags=flake_build_flags,
-                build_flags=build_flags,
+                grouped_nix_args=grouped_nix_args,
             )
 
         case _:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index ef249b9a718a..8cfe53f8e77a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -1,12 +1,14 @@
 import platform
 import re
 import subprocess
+from argparse import Namespace
 from dataclasses import dataclass
 from enum import Enum
 from pathlib import Path
 from typing import Any, ClassVar, Self, TypedDict, override
 
 from .process import Remote, run_wrapper
+from .utils import Args
 
 type ImageVariants = dict[str, str]
 
@@ -143,6 +145,35 @@ class GenerationJson(TypedDict):
     current: bool
 
 
+@dataclass(frozen=True)
+class GroupedNixArgs:
+    build_flags: Args
+    common_flags: Args
+    copy_flags: Args
+    flake_build_flags: Args
+    flake_common_flags: Args
+
+    @classmethod
+    def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
+        common_flags = vars(args_groups["common_flags"])
+        common_build_flags = common_flags | vars(args_groups["common_build_flags"])
+        build_flags = common_build_flags | vars(args_groups["classic_build_flags"])
+        flake_common_flags = common_flags | vars(args_groups["flake_common_flags"])
+        flake_build_flags = common_build_flags | flake_common_flags
+        copy_flags = common_flags | vars(args_groups["copy_flags"])
+        # --no-build-output -> --no-link
+        if build_flags.get("no_build_output"):
+            flake_build_flags["no_link"] = True
+
+        return cls(
+            build_flags=build_flags,
+            common_flags=common_flags,
+            copy_flags=copy_flags,
+            flake_build_flags=flake_build_flags,
+            flake_common_flags=flake_common_flags,
+        )
+
+
 @dataclass(frozen=True)
 class Profile:
     name: str
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 4034c9c8378a..f1902bd30fb8 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -8,9 +8,17 @@ from typing import Final
 
 from . import nix, tmpdir
 from .constants import EXECUTABLE
-from .models import Action, BuildAttr, Flake, ImageVariants, NixOSRebuildError, Profile
+from .models import (
+    Action,
+    BuildAttr,
+    Flake,
+    GroupedNixArgs,
+    ImageVariants,
+    NixOSRebuildError,
+    Profile,
+)
 from .process import Remote, cleanup_ssh
-from .utils import Args, tabulate
+from .utils import tabulate
 
 NIXOS_REBUILD_ATTR: Final = "config.system.build.nixos-rebuild"
 NIXOS_REBUILD_REEXEC_ENV: Final = "_NIXOS_REBUILD_REEXEC"
@@ -21,8 +29,7 @@ logger: Final = logging.getLogger(__name__)
 def reexec(
     argv: list[str],
     args: argparse.Namespace,
-    build_flags: Args,
-    flake_build_flags: Args,
+    grouped_nix_args: GroupedNixArgs,
 ) -> None:
     if os.environ.get(NIXOS_REBUILD_REEXEC_ENV):
         return
@@ -36,14 +43,14 @@ def reexec(
         drv = nix.build_flake(
             NIXOS_REBUILD_ATTR,
             flake,
-            flake_build_flags | {"no_link": True},
+            grouped_nix_args.flake_build_flags | {"no_link": True},
         )
     else:
         build_attr = BuildAttr.from_arg(args.attr, args.file)
         drv = nix.build(
             NIXOS_REBUILD_ATTR,
             build_attr,
-            build_flags | {"no_out_link": True},
+            grouped_nix_args.build_flags | {"no_out_link": True},
         )
 
     if drv:
@@ -88,21 +95,20 @@ def _get_system_attr(
     args: argparse.Namespace,
     flake: Flake | None,
     build_attr: BuildAttr,
-    common_flags: Args,
-    flake_common_flags: Args,
+    grouped_nix_args: GroupedNixArgs,
 ) -> str:
     match action:
         case Action.BUILD_IMAGE if flake:
             variants = nix.get_build_image_variants_flake(
                 flake,
-                eval_flags=flake_common_flags,
+                eval_flags=grouped_nix_args.flake_common_flags,
             )
             _validate_image_variant(args.image_variant, variants)
             attr = f"config.system.build.images.{args.image_variant}"
         case Action.BUILD_IMAGE:
             variants = nix.get_build_image_variants(
                 build_attr,
-                instantiate_flags=common_flags,
+                instantiate_flags=grouped_nix_args.common_flags,
             )
             _validate_image_variant(args.image_variant, variants)
             attr = f"config.system.build.images.{args.image_variant}"
@@ -146,11 +152,7 @@ def _build_system(
     target_host: Remote | None,
     flake: Flake | None,
     build_attr: BuildAttr,
-    build_flags: Args,
-    common_flags: Args,
-    copy_flags: Args,
-    flake_build_flags: Args,
-    flake_common_flags: Args,
+    grouped_nix_args: GroupedNixArgs,
 ) -> Path:
     dry_run = action == Action.DRY_BUILD
     # actions that we will not add a /result symlink in CWD
@@ -162,32 +164,33 @@ def _build_system(
                 attr,
                 flake,
                 build_host,
-                eval_flags=flake_common_flags,
+                eval_flags=grouped_nix_args.flake_common_flags,
                 flake_build_flags={"no_link": no_link, "dry_run": dry_run}
-                | flake_build_flags,
-                copy_flags=copy_flags,
+                | grouped_nix_args.flake_build_flags,
+                copy_flags=grouped_nix_args.copy_flags,
             )
         case (None, Flake(_)):
             path_to_config = nix.build_flake(
                 attr,
                 flake,
                 flake_build_flags={"no_link": no_link, "dry_run": dry_run}
-                | flake_build_flags,
+                | grouped_nix_args.flake_build_flags,
             )
         case (Remote(_), None):
             path_to_config = nix.build_remote(
                 attr,
                 build_attr,
                 build_host,
-                realise_flags=common_flags,
-                instantiate_flags=build_flags,
-                copy_flags=copy_flags,
+                realise_flags=grouped_nix_args.common_flags,
+                instantiate_flags=grouped_nix_args.build_flags,
+                copy_flags=grouped_nix_args.copy_flags,
             )
         case (None, None):
             path_to_config = nix.build(
                 attr,
                 build_attr,
-                build_flags={"no_out_link": no_link, "dry_run": dry_run} | build_flags,
+                build_flags={"no_out_link": no_link, "dry_run": dry_run}
+                | grouped_nix_args.build_flags,
             )
 
     # In dry_run mode there is nothing to copy
@@ -197,7 +200,7 @@ def _build_system(
             path_to_config,
             to_host=target_host,
             from_host=build_host,
-            copy_flags=copy_flags,
+            copy_flags=grouped_nix_args.copy_flags,
         )
 
     return path_to_config
@@ -211,8 +214,7 @@ def _activate_system(
     profile: Profile,
     flake: Flake | None,
     build_attr: BuildAttr,
-    flake_common_flags: Args,
-    common_flags: Args,
+    grouped_nix_args: GroupedNixArgs,
 ) -> None:
     # Print only the result to stdout to make it easier to script
     def print_result(msg: str, result: str | Path) -> None:
@@ -257,13 +259,13 @@ def _activate_system(
                 image_name = nix.get_build_image_name_flake(
                     flake,
                     args.image_variant,
-                    eval_flags=flake_common_flags,
+                    eval_flags=grouped_nix_args.flake_common_flags,
                 )
             else:
                 image_name = nix.get_build_image_name(
                     build_attr,
                     args.image_variant,
-                    instantiate_flags=common_flags,
+                    instantiate_flags=grouped_nix_args.common_flags,
                 )
             disk_path = path_to_config / image_name
             print_result("Done. The disk image can be found in", disk_path)
@@ -277,11 +279,7 @@ def build_and_activate_system(
     profile: Profile,
     flake: Flake | None,
     build_attr: BuildAttr,
-    build_flags: Args,
-    common_flags: Args,
-    copy_flags: Args,
-    flake_build_flags: Args,
-    flake_common_flags: Args,
+    grouped_nix_args: GroupedNixArgs,
 ) -> None:
     logger.info("building the system configuration...")
     attr = _get_system_attr(
@@ -289,8 +287,7 @@ def build_and_activate_system(
         args=args,
         flake=flake,
         build_attr=build_attr,
-        common_flags=common_flags,
-        flake_common_flags=flake_common_flags,
+        grouped_nix_args=grouped_nix_args,
     )
 
     if args.rollback:
@@ -308,11 +305,7 @@ def build_and_activate_system(
             target_host=target_host,
             flake=flake,
             build_attr=build_attr,
-            build_flags=build_flags,
-            common_flags=common_flags,
-            copy_flags=copy_flags,
-            flake_build_flags=flake_build_flags,
-            flake_common_flags=flake_common_flags,
+            grouped_nix_args=grouped_nix_args,
         )
 
     _activate_system(
@@ -323,14 +316,13 @@ def build_and_activate_system(
         profile=profile,
         flake=flake,
         build_attr=build_attr,
-        common_flags=common_flags,
-        flake_common_flags=flake_common_flags,
+        grouped_nix_args=grouped_nix_args,
     )
 
 
-def edit(flake: Flake | None, flake_build_flags: Args | None = None) -> None:
+def edit(flake: Flake | None, grouped_nix_args: GroupedNixArgs) -> None:
     if flake:
-        nix.edit_flake(flake, flake_build_flags)
+        nix.edit_flake(flake, grouped_nix_args.flake_build_flags)
     else:
         nix.edit()
 
@@ -358,17 +350,16 @@ def list_generations(
 def repl(
     flake: Flake | None,
     build_attr: BuildAttr,
-    flake_build_flags: Args,
-    build_flags: Args,
+    grouped_nix_args: GroupedNixArgs,
 ) -> None:
     if flake:
-        nix.repl_flake(flake, flake_build_flags)
+        nix.repl_flake(flake, grouped_nix_args.flake_build_flags)
     else:
-        nix.repl(build_attr, build_flags)
+        nix.repl(build_attr, grouped_nix_args.build_flags)
 
 
-def write_version_suffix(build_flags: Args) -> None:
-    nixpkgs_path = nix.find_file("nixpkgs", build_flags)
+def write_version_suffix(grouped_nix_args: GroupedNixArgs) -> None:
+    nixpkgs_path = nix.find_file("nixpkgs", grouped_nix_args.build_flags)
     rev = nix.get_nixpkgs_rev(nixpkgs_path)
     if nixpkgs_path and rev:
         try:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
index 655c127c2744..7fec0818954e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_services.py
@@ -19,7 +19,14 @@ def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
-    s.reexec(argv, args, {"build": True}, {"flake": True})
+    grouped_nix_args = n.models.GroupedNixArgs(
+        build_flags={"build": True},
+        common_flags={"common": True},
+        copy_flags={"copy": True},
+        flake_build_flags={"flake_build": True},
+        flake_common_flags={"flake_common": True},
+    )
+    s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_has_calls(
         [
             call(
@@ -34,7 +41,7 @@ def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -
 
     mock_build.return_value = Path("/path/new")
 
-    s.reexec(argv, args, {}, {})
+    s.reexec(argv, args, grouped_nix_args)
     # exec in the new version successfully
     mock_execve.assert_called_once_with(
         Path("/path/new/bin/nixos-rebuild-ng"),
@@ -45,7 +52,7 @@ def test_reexec(mock_build: Mock, mock_execve: Mock, monkeypatch: MonkeyPatch) -
     mock_execve.reset_mock()
     mock_execve.side_effect = [OSError("BOOM"), None]
 
-    s.reexec(argv, args, {}, {})
+    s.reexec(argv, args, grouped_nix_args)
     # exec in the previous version if the new version fails
     mock_execve.assert_any_call(
         Path("/path/bin/nixos-rebuild-ng"),
@@ -65,18 +72,25 @@ def test_reexec_flake(
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
-    s.reexec(argv, args, {"build": True}, {"flake": True})
+    grouped_nix_args = n.models.GroupedNixArgs(
+        build_flags={"build": True},
+        common_flags={"common": True},
+        copy_flags={"copy": True},
+        flake_build_flags={"flake_build": True},
+        flake_common_flags={"flake_common": True},
+    )
+    s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_called_once_with(
         s.NIXOS_REBUILD_ATTR,
         n.models.Flake(ANY, ANY),
-        {"flake": True, "no_link": True},
+        {"flake_build": True, "no_link": True},
     )
     # do not exec if there is no new version
     mock_execve.assert_not_called()
 
     mock_build.return_value = Path("/path/new")
 
-    s.reexec(argv, args, {}, {})
+    s.reexec(argv, args, grouped_nix_args)
     # exec in the new version successfully
     mock_execve.assert_called_once_with(
         Path("/path/new/bin/nixos-rebuild-ng"),
@@ -87,7 +101,7 @@ def test_reexec_flake(
     mock_execve.reset_mock()
     mock_execve.side_effect = [OSError("BOOM"), None]
 
-    s.reexec(argv, args, {}, {})
+    s.reexec(argv, args, grouped_nix_args)
     # exec in the previous version if the new version fails
     mock_execve.assert_any_call(
         Path("/path/bin/nixos-rebuild-ng"),
@@ -104,6 +118,13 @@ def test_reexec_skip_if_already_reexec(mock_build: Mock, mock_execve: Mock) -> N
     args, _ = n.parse_args(argv)
     mock_build.return_value = Path("/path")
 
-    s.reexec(argv, args, {"build": True}, {"flake": True})
+    grouped_nix_args = n.models.GroupedNixArgs(
+        build_flags={"build": True},
+        common_flags={"common": True},
+        copy_flags={"copy": True},
+        flake_build_flags={"flake_build": True},
+        flake_common_flags={"flake_common": True},
+    )
+    s.reexec(argv, args, grouped_nix_args)
     mock_build.assert_not_called()
     mock_execve.assert_not_called()
