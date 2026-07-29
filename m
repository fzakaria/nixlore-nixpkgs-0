From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos-vars: Attempt to implement the proper logic for evaluating configs from Nix
Date: Wed, 29 Jul 2026 18:51:10 +0000
Message-ID: <547171.patch.3c571ea3a6ef@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/3c571ea3a6effcdeeccefd369963b7b682510aa7
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/nixos.nix  | 12 +++
 pkgs/by-name/ni/nixos-vars/ruff.toml          |  2 +
 pkgs/by-name/ni/nixos-vars/src/__init__.py    |  0
 pkgs/by-name/ni/nixos-vars/src/__main__.py    |  4 +
 pkgs/by-name/ni/nixos-vars/src/args.py        | 14 +++
 pkgs/by-name/ni/nixos-vars/src/cli.py         | 95 +++++++++++++++++++
 pkgs/by-name/ni/nixos-vars/src/error.py       |  4 +
 pkgs/by-name/ni/nixos-vars/src/eval.py        | 52 ++++++++++
 .../by-name/ni/nixos-vars/src/nix/jsonify.nix | 13 ++-
 9 files changed, 195 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/nixos.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/__init__.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/__main__.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/args.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/cli.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/error.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/eval.py

diff --git a/pkgs/by-name/ni/nixos-vars/example/nixos.nix b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
new file mode 100644
index 000000000000..4a568a6decb5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
@@ -0,0 +1,12 @@
+# This is here for when I want to attempt to pass a pre-evaluated NixOS config
+# to the CLI.
+let
+  sources = import ../npins;
+  config = import "${sources.nixpkgs}/nixos/lib/eval-config.nix" {
+    modules = [
+      ../src/nix/module.nix
+      ./config.nix
+    ];
+  };
+in
+config
diff --git a/pkgs/by-name/ni/nixos-vars/ruff.toml b/pkgs/by-name/ni/nixos-vars/ruff.toml
index dcc6926d0eca..749f912420c2 100644
--- a/pkgs/by-name/ni/nixos-vars/ruff.toml
+++ b/pkgs/by-name/ni/nixos-vars/ruff.toml
@@ -1,2 +1,4 @@
+line-length = 80
+
 [format]
 indent-style = "tab"
diff --git a/pkgs/by-name/ni/nixos-vars/src/__init__.py b/pkgs/by-name/ni/nixos-vars/src/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/ni/nixos-vars/src/__main__.py b/pkgs/by-name/ni/nixos-vars/src/__main__.py
new file mode 100644
index 000000000000..c291ee4be01d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/__main__.py
@@ -0,0 +1,4 @@
+from .cli import main
+
+if __name__ == "__main__":
+	main()
diff --git a/pkgs/by-name/ni/nixos-vars/src/args.py b/pkgs/by-name/ni/nixos-vars/src/args.py
new file mode 100644
index 000000000000..4830df317d0f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/args.py
@@ -0,0 +1,14 @@
+from dataclasses import dataclass
+from pathlib import Path
+from typing import Optional
+
+
+@dataclass
+class VarsArgs:
+	file: Optional[Path]
+	flake: Optional[str]
+	nixpkgs: Optional[Path]
+	attr: Optional[str]
+	dry_run: bool
+	yes: bool
+	command: str  # gotta figure out how to type this properly
diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
new file mode 100644
index 000000000000..796ecc6fe570
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/cli.py
@@ -0,0 +1,95 @@
+import argparse
+import os
+import sys
+from pathlib import Path
+from typing import Optional
+from .error import VarsError
+from .eval import evaluate_config
+from .args import VarsArgs
+
+
+def main() -> None:
+	parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
+
+	# Global arguments
+	parser.add_argument(
+		"-f",
+		"--file",
+		type=Path,
+		default=None,
+		metavar="<file>",
+		help="Path to config.nix",
+	)
+
+	parser.add_argument(
+		"-F",
+		"--flake",
+		type=str,
+		default=None,
+		metavar="<flake-uri#name>",
+		help="Flake-based alternative to --file",
+	)
+
+	parser.add_argument(
+		"-A",
+		"--attr",
+		type=str,
+		metavar="<attr-path>",
+		help="Gets the attribute at the given path",
+	)
+
+	parser.add_argument(
+		"--nixpkgs",
+		type=str,
+		required="NIX_PATH" not in os.environ,
+		metavar="<path>",
+		help="Path to nixpkgs tree (default: import from NIX_PATH)",
+	)
+
+	parser.add_argument(
+		"--dry-run",
+		action="store_true",
+		help="Print what would be done without executing",
+	)
+
+	parser.add_argument(
+		"-y",
+		"--yes",
+		action="store_true",
+		help="Automatically confirm all backend execution prompts (dangerous)",
+	)
+
+	subparsers = parser.add_subparsers(
+		title="commands", dest="command", required=True
+	)
+
+	subparsers.add_parser("evaluate", help="Evaluate configuration")
+	subparsers.add_parser("generate", help="todo")
+	subparsers.add_parser("regenerate", help="todo")
+	subparsers.add_parser("collect-garbage", help="todo")
+	subparsers.add_parser("deploy", help="todo")
+
+	args = parser.parse_args()
+	args = VarsArgs(**vars(args))
+	print(args)
+
+	try:
+		if args.command == "evaluate":
+			evaluate_config(args)
+		else:
+			raise VarsError(f"Command '{args.command}' is not implemented :(")
+	except VarsError as e:
+		print(str(e), file=sys.stderr)
+		exit(1)
+	# try:
+	# 	if args.command == "generate":
+	# 		handle_generate(args)
+	# 	elif args.command == "regenerate":
+	# 		handle_regenerate(args)
+	# 	elif args.command == "garbage-collect":
+	# 		handle_garbage_collect(args)
+	# 	elif args.command == "evaluate":
+	# 		handle_evaluate(args)
+	# except VarsError as e:
+	# 	print(str(e))
+	# 	exit(1)
diff --git a/pkgs/by-name/ni/nixos-vars/src/error.py b/pkgs/by-name/ni/nixos-vars/src/error.py
new file mode 100644
index 000000000000..0d112df5067a
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/error.py
@@ -0,0 +1,4 @@
+class VarsError(Exception):
+	"""Base exception for vars-ng errors."""
+
+	pass
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
new file mode 100644
index 000000000000..82aff7b582d9
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/eval.py
@@ -0,0 +1,52 @@
+import json
+import subprocess
+from pathlib import Path
+from typing import Optional, Any
+from .error import VarsError
+from .args import VarsArgs
+
+
+def evaluate_config(args: VarsArgs) -> None:
+	if args.file is None and args.flake is None:
+		raise VarsError("Neither --file nor --flake was specified")
+	if args.flake is not None:
+		raise VarsError("Flake support is not yet implemented")
+	jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
+	expr = f"""
+import {jsonify} {{
+	config = (import {args.file}){"" if args.attr is None else f".{args.attr}"};
+	pkgs = import {"<nixpkgs>" if args.nixpkgs is None else args.nixpkgs} {{}};
+}}
+"""
+
+	print(expr)
+
+	try:
+		result = subprocess.run(
+			["nix-instantiate", "--eval", "--json", "--strict", "-E", expr],
+			capture_output=True,
+			text=True,
+			check=True,
+		)
+		data: Any = json.loads(result.stdout)
+		print(data)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
+	pass
+
+
+#
+# 	gen_to_backend: dict[str, str] = {}
+# 	backend_objects: dict[str, Backend] = {}
+# 	for backend_name, backend_config in data.get("backends", {}).items():
+# 		gen_keys = list(backend_config.get("generators", {}).keys())
+# 		for gen in gen_keys:
+# 			gen_to_backend[gen] = backend_name
+# 		backend_config["generators"] = set(gen_keys)
+# 		backend_objects[backend_name] = Backend(backend_name, backend_config)
+#
+# 	return VarsConfig(
+# 		generators=data.get("generators", {}),
+# 		backends=backend_objects,
+# 		gen_to_backend=gen_to_backend,
+# 	)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
index ee6cde2816fd..8bdcab9e0b0e 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
@@ -10,7 +10,18 @@
 { config, pkgs }:
 let
   inherit (pkgs) lib;
-  cfg = config.vars;
+  cfg =
+    if config._type or null == "configuration" then
+      config.config.vars
+    else
+      # TODO: where can we get the target nixpkgs from????
+      (import <nixpkgs/nixos/lib/eval-config.nix> {
+        modules = [
+          ./module.nix
+          config
+        ];
+      }).config.vars;
+
   evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgs).drvPath;
 in
 {
