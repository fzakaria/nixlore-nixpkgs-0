From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: refactor argparse
Date: Wed, 21 Oct 2026 14:48:27 +0000
Message-ID: <576875.patch.c74029f8a26a@nixpkgs.nixlore.dev>
In-Reply-To: <576875@nixpkgs.nixlore.dev>
References: <576875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576875/commits/c74029f8a26a8c3d737799a2c79beddd15287e88
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move some manual flag validations back to argparse.
---
 .../src/nixos_rebuild/__init__.py             | 79 +++++++++++--------
 1 file changed, 46 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index a55490e81a1e..891f01b8247c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -1,8 +1,9 @@
 import argparse
 import logging
 import sys
+from collections.abc import Sequence
 from subprocess import CalledProcessError, run
-from typing import Final, assert_never
+from typing import Any, Final, NoReturn, assert_never, override
 
 from . import nix, services
 from .constants import EXECUTABLE, WITH_SHELL_FILES
@@ -15,6 +16,23 @@ logger: Final = logging.getLogger(__name__)
 logger.setLevel(logging.INFO)
 
 
+class ShowHelp(argparse.Action):
+    @override
+    def __call__(
+        self,
+        parser: argparse.ArgumentParser,
+        namespace: argparse.Namespace,
+        values: str | Sequence[Any] | None,
+        option_string: str | None = None,
+    ) -> NoReturn:
+        if WITH_SHELL_FILES:
+            result = run(["man", "8", EXECUTABLE], check=False)
+            parser.exit(result.returncode)
+
+        parser.print_help()
+        parser.exit()
+
+
 def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentParser]]:
     common_flags = argparse.ArgumentParser(add_help=False, allow_abbrev=False)
     common_flags.add_argument(
@@ -91,7 +109,13 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
         add_help=False,
         allow_abbrev=False,
     )
-    main_parser.add_argument("--help", "-h", action="store_true", help="Show manpage")
+    main_parser.add_argument(
+        "--help",
+        "-h",
+        action=ShowHelp,
+        nargs=0,
+        help="Show manpage",
+    )
     main_parser.add_argument(
         "--debug", action="store_true", help="Enable debug logging"
     )
@@ -137,16 +161,6 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
     main_parser.add_argument(
         "--specialisation", "-c", help="Activates given specialisation"
     )
-    main_parser.add_argument(
-        "--rollback",
-        action="store_true",
-        help="Roll back to the previous configuration",
-    )
-    main_parser.add_argument(
-        "--store-path",
-        metavar="PATH",
-        help="Use a pre-built NixOS system store path instead of building",
-    )
     main_parser.add_argument(
         "--upgrade",
         action="store_true",
@@ -218,7 +232,24 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
         help="prints out the diff between the current system "
         "and the newly built one using nix store diff-closures",
     )
-    main_parser.add_argument("action", choices=Action.values(), nargs="?")
+    main_parser.add_argument(
+        "action",
+        metavar="{" + ",".join(Action.values()) + "}",
+        choices=Action.values(),
+        help="Action to perform (one of: %(choices)s)",
+    )
+
+    source_flags = main_parser.add_mutually_exclusive_group()
+    source_flags.add_argument(
+        "--rollback",
+        action="store_true",
+        help="Roll back to the previous configuration",
+    )
+    source_flags.add_argument(
+        "--store-path",
+        metavar="PATH",
+        help="Use a pre-built NixOS system store path instead of building",
+    )
 
     return main_parser, sub_parsers
 
@@ -240,19 +271,6 @@ def parse_args(
         }
     )
 
-    if args.help:
-        if WITH_SHELL_FILES:
-            r = run(["man", "8", EXECUTABLE], check=False)
-            parser.exit(r.returncode)
-        else:
-            parser.print_help()
-            parser.exit()
-
-    if args.action is None:
-        parser.error(
-            f"No valid subcommands. Type {parser.prog} --help for more information"
-        )
-
     def parser_warn(msg: str) -> None:
         print(f"{parser.prog}: warning: {msg}", file=sys.stderr)
 
@@ -333,13 +351,11 @@ def parse_args(
     if args.flake and (args.file or args.attr):
         parser.error("--flake cannot be used with --file or --attr")
 
-    if (args.file or args.attr) and args.flake is None:
-        # Disable flake auto-detection when --file or --attr is used
+    if (args.file or args.attr or args.store_path) and args.flake is None:
+        # Disable flake auto-detection when --file, --attr or --store-path is used
         args.flake = False
 
     if args.store_path:
-        if args.rollback:
-            parser.error("--store-path and --rollback are mutually exclusive")
         if args.flake or args.file or args.attr:
             parser.error("--store-path cannot be used with --flake, --file, or --attr")
         if args.action not in (
@@ -349,9 +365,6 @@ def parse_args(
             Action.DRY_ACTIVATE.value,
         ):
             parser.error(f"--store-path cannot be used with '{args.action}'")
-        if args.flake is None:
-            # Disable flake auto-detection since we're using a pre-built store path
-            args.flake = False
 
     return args, grouped_nix_args
 
