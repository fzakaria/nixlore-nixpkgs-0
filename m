From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-rebuild-ng: use typed CLI arguments
Date: Fri, 10 Apr 2026 02:45:14 +0000
Message-ID: <508503.patch.99f6f522647e@nixpkgs.nixlore.dev>
In-Reply-To: <508503@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503/commits/99f6f522647e6ef4106c712dda04e3f926f38d9a
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             | 48 ++++++++++---------
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 10 ++--
 .../src/nixos_rebuild/services.py             | 34 +++++++------
 .../nixos-rebuild-ng/src/tests/test_main.py   |  4 +-
 4 files changed, 52 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index b5d927c51a3c..5bde39a52d1b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -6,8 +6,9 @@ from typing import Final, assert_never
 
 from . import nix, services
 from .constants import EXECUTABLE, WITH_SHELL_FILES
-from .models import Action, BuildAttr, Flake, GroupedNixArgs, Profile
+from .models import Action, BuildAttr, Flake, GroupedNixArgs, NixOSRebuildArgs, Profile
 from .process import Remote
+from .typing import create_type_validator
 from .utils import LogFormatter
 
 logger: Final = logging.getLogger(__name__)
@@ -215,9 +216,12 @@ def get_main_parser() -> argparse.ArgumentParser:
 
 def parse_args(
     argv: list[str],
-) -> tuple[argparse.Namespace, GroupedNixArgs]:
+) -> tuple[NixOSRebuildArgs, GroupedNixArgs]:
     parser, sub_parsers = get_parser()
-    args = parser.parse_args(argv[1:])
+
+    args_validator = create_type_validator(NixOSRebuildArgs)
+    args = args_validator(vars(parser.parse_args(argv[1:])))
+
     grouped_nix_args = GroupedNixArgs.from_parsed_args_groups(
         {
             group: parser.parse_known_args(argv[1:])[0]
@@ -241,8 +245,8 @@ def parse_args(
         logger.setLevel(logging.DEBUG)
 
     # https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L56
-    if args.action == Action.DRY_RUN.value:
-        args.action = Action.DRY_BUILD.value
+    if args.action == Action.DRY_RUN:
+        args.action = Action.DRY_BUILD
 
     if args.ask_sudo_password:
         args.sudo = True
@@ -268,28 +272,28 @@ def parse_args(
     if (
         args.action
         in (
-            Action.DRY_BUILD.value,  # --diff breaks dry-build
-            Action.EDIT.value,
-            Action.LIST_GENERATIONS.value,
-            Action.REPL.value,
+            Action.DRY_BUILD,  # --diff breaks dry-build
+            Action.EDIT,
+            Action.LIST_GENERATIONS,
+            Action.REPL,
         )
         and args.diff
     ):
         parser_warn(f"--diff is a no-op with '{args.action}'")
         args.diff = False
 
-    if args.action == Action.EDIT.value and (args.file or args.attr):
+    if args.action == Action.EDIT and (args.file or args.attr):
         parser.error(f"--file and --attr are not supported with '{args.action}'")
 
     if (args.target_host or args.build_host) and args.action not in (
-        Action.SWITCH.value,
-        Action.BOOT.value,
-        Action.TEST.value,
-        Action.BUILD.value,
-        Action.DRY_BUILD.value,
-        Action.DRY_ACTIVATE.value,
-        Action.BUILD_VM.value,
-        Action.BUILD_VM_WITH_BOOTLOADER.value,
+        Action.SWITCH,
+        Action.BOOT,
+        Action.TEST,
+        Action.BUILD,
+        Action.DRY_BUILD,
+        Action.DRY_ACTIVATE,
+        Action.BUILD_VM,
+        Action.BUILD_VM_WITH_BOOTLOADER,
     ):
         parser.error(
             f"--target-host/--build-host is not supported with '{args.action}'"
@@ -304,10 +308,10 @@ def parse_args(
         if args.flake or args.file or args.attr:
             parser.error("--store-path cannot be used with --flake, --file, or --attr")
         if args.action not in (
-            Action.SWITCH.value,
-            Action.BOOT.value,
-            Action.TEST.value,
-            Action.DRY_ACTIVATE.value,
+            Action.SWITCH,
+            Action.BOOT,
+            Action.TEST,
+            Action.DRY_ACTIVATE,
         ):
             parser.error(f"--store-path cannot be used with '{args.action}'")
         if args.flake is None:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 0e89656ec7aa..40ac7eec5a9a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -280,7 +280,7 @@ def find_file(file: str, nix_flags: Args | None = None) -> Path | None:
 
 def get_build_image_name(
     build_attr: BuildAttr,
-    image_variant: str,
+    attr: str,
     instantiate_flags: Args | None = None,
 ) -> str:
     path = (
@@ -300,7 +300,7 @@ def get_build_image_name(
               value = import {path};
               set = if builtins.isFunction value then value {{}} else value;
             in
-              set.{build_attr.to_attr("config.system.build.images", image_variant, "passthru", "filePath")}
+              set.{build_attr.to_attr(attr, "passthru", "filePath")}
             """),
             *dict_to_flags(instantiate_flags),
         ],
@@ -312,7 +312,7 @@ def get_build_image_name(
 
 def get_build_image_name_flake(
     flake: Flake,
-    image_variant: str,
+    attr: str,
     eval_flags: Args | None = None,
 ) -> str:
     r = run_wrapper(
@@ -321,9 +321,7 @@ def get_build_image_name_flake(
             *FLAKE_FLAGS,
             "eval",
             "--json",
-            flake.to_attr(
-                "config.system.build.images", image_variant, "passthru", "filePath"
-            ),
+            flake.to_attr(attr, "passthru", "filePath"),
             *dict_to_flags(eval_flags),
         ],
         stdout=PIPE,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 8a170a138326..c4c6ab4fc1de 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -1,4 +1,3 @@
-import argparse
 import json
 import logging
 import os
@@ -14,6 +13,7 @@ from .models import (
     Flake,
     GroupedNixArgs,
     ImageVariants,
+    NixOSRebuildArgs,
     NixOSRebuildError,
     Profile,
 )
@@ -28,7 +28,7 @@ logger: Final = logging.getLogger(__name__)
 
 def reexec(
     argv: list[str],
-    args: argparse.Namespace,
+    args: NixOSRebuildArgs,
     grouped_nix_args: GroupedNixArgs,
 ) -> None:
     if os.environ.get(NIXOS_REBUILD_REEXEC_ENV):
@@ -84,17 +84,19 @@ def reexec(
                 os.execve(current, argv, os.environ | {NIXOS_REBUILD_REEXEC_ENV: "1"})
 
 
-def _validate_image_variant(image_variant: str, variants: ImageVariants) -> None:
+def _validate_image_variant(image_variant: str | None, variants: ImageVariants) -> str:
     if image_variant not in variants:
         raise NixOSRebuildError(
             "please specify one of the following supported image variants via "
             "--image-variant:\n" + "\n".join(f"- {v}" for v in variants)
         )
 
+    return image_variant
+
 
 def _get_system_attr(
     action: Action,
-    args: argparse.Namespace,
+    args: NixOSRebuildArgs,
     flake: Flake | None,
     build_attr: BuildAttr,
     grouped_nix_args: GroupedNixArgs,
@@ -105,15 +107,15 @@ def _get_system_attr(
                 flake,
                 eval_flags=grouped_nix_args.flake_eval_flags,
             )
-            _validate_image_variant(args.image_variant, variants)
-            attr = f"config.system.build.images.{args.image_variant}"
+            variant = _validate_image_variant(args.image_variant, variants)
+            attr = f"config.system.build.images.{variant}"
         case Action.BUILD_IMAGE:
             variants = nix.get_build_image_variants(
                 build_attr,
                 instantiate_flags=grouped_nix_args.common_flags,
             )
-            _validate_image_variant(args.image_variant, variants)
-            attr = f"config.system.build.images.{args.image_variant}"
+            variant = _validate_image_variant(args.image_variant, variants)
+            attr = f"config.system.build.images.{variant}"
         case Action.BUILD_VM:
             attr = "config.system.build.vm"
         case Action.BUILD_VM_WITH_BOOTLOADER:
@@ -126,7 +128,7 @@ def _get_system_attr(
 
 def _rollback_system(
     action: Action,
-    args: argparse.Namespace,
+    args: NixOSRebuildArgs,
     target_host: Remote | None,
     profile: Profile,
 ) -> Path:
@@ -143,6 +145,8 @@ def _rollback_system(
                 path_to_config = maybe_path_to_config
             else:
                 raise NixOSRebuildError("could not find previous generation")
+        case _:
+            raise AssertionError("Unexpected action to rollback system", action)
 
     return path_to_config
 
@@ -213,7 +217,8 @@ def _build_system(
 def _activate_system(
     path_to_config: Path,
     action: Action,
-    args: argparse.Namespace,
+    args: NixOSRebuildArgs,
+    attr: str,
     target_host: Remote | None,
     profile: Profile,
     flake: Flake | None,
@@ -262,13 +267,13 @@ def _activate_system(
             if flake:
                 image_name = nix.get_build_image_name_flake(
                     flake,
-                    args.image_variant,
+                    attr,
                     eval_flags=grouped_nix_args.flake_eval_flags,
                 )
             else:
                 image_name = nix.get_build_image_name(
                     build_attr,
-                    args.image_variant,
+                    attr,
                     instantiate_flags=grouped_nix_args.common_flags,
                 )
             disk_path = path_to_config / image_name
@@ -277,7 +282,7 @@ def _activate_system(
 
 def build_and_activate_system(
     action: Action,
-    args: argparse.Namespace,
+    args: NixOSRebuildArgs,
     build_host: Remote | None,
     target_host: Remote | None,
     profile: Profile,
@@ -336,6 +341,7 @@ def build_and_activate_system(
         path_to_config=path_to_config,
         action=action,
         args=args,
+        attr=attr,
         target_host=target_host,
         profile=profile,
         flake=flake,
@@ -355,7 +361,7 @@ def edit(flake: Flake | None, grouped_nix_args: GroupedNixArgs) -> None:
 
 
 def list_generations(
-    args: argparse.Namespace,
+    args: NixOSRebuildArgs,
     profile: Profile,
 ) -> None:
     generations = nix.list_generations(profile)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 3ebba4edc5b6..4b96ee19f48b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -88,7 +88,7 @@ def test_parse_args() -> None:
     assert r1.install_bootloader is True
     assert r1.install_grub is True
     assert r1.profile_name == "system"
-    assert r1.action == "switch"
+    assert r1.action == nr.models.Action.SWITCH
     assert nr.utils.dict_to_flags(g1.common_flags) == [
         "--option",
         "foo1",
@@ -142,7 +142,7 @@ def test_parse_args() -> None:
     assert nr.logger.level == logging.DEBUG
     assert r2.v == 3
     assert r2.flake is False
-    assert r2.action == "dry-build"
+    assert r2.action == nr.models.Action.DRY_BUILD
     assert r2.file == "foo"
     assert r2.attr == "bar"
     assert nr.utils.dict_to_flags(g2.common_flags) == [
