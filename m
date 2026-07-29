From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] nixos-vars: Implement the "regenerate" command
Date: Wed, 29 Jul 2026 18:51:31 +0000
Message-ID: <547171.patch.5585533e2a74@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5585533e2a7477977dcc2ed3fd74d7fcb1469366
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py   |  8 ++-
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    | 52 +++++++++++++++----
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 10 +++-
 .../ni/nixos-vars/nix_vars/generate.py        | 21 ++++++--
 .../tests/basic-generators/test.nix           | 15 ++++--
 5 files changed, 85 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index 3e01f70863a0..528a560f6757 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -1,6 +1,6 @@
 from dataclasses import dataclass
 from pathlib import Path
-from typing import Optional, Any, Self, Mapping
+from typing import Optional, Any, Self, Mapping, List
 from .error import VarsError
 
 
@@ -12,9 +12,15 @@ class VarsArgs:
 	attr: Optional[str]
 	dry_run: bool
 	yes: bool
+	generators: Optional[List[str]]
 	command: str  # gotta figure out how to type this properly
 
 	def from_dict(d: Mapping[str, Any]) -> Self:
+		# This one is only in the dict when the "regenerate" command is used.
+		# I wish we had proper sum types...
+		if "generators" not in d:
+			d["generators"] = None
+
 		args = VarsArgs(**d)
 
 		configSources = []
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index 17fc73fb3235..17c6c3ebac40 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -3,15 +3,12 @@ import sys
 from pathlib import Path
 from .error import VarsError
 from .eval import evaluate_config
-from .generate import generate_vars
+from .generate import generate_vars, regenerate_vars
 from .gc import collect_garbage
 from .args import VarsArgs
 
 
-def main() -> None:
-	parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
-
-	# Global arguments
+def common_args(parser: argparse.ArgumentParser):
 	parser.add_argument(
 		"-f",
 		"--file",
@@ -60,18 +57,49 @@ def main() -> None:
 		help="Automatically confirm all backend execution prompts (dangerous)",
 	)
 
+
+def main() -> None:
+	parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
+
+	# Global arguments
 	subparsers = parser.add_subparsers(
 		title="commands", dest="command", required=True
 	)
 
-	subparsers.add_parser("evaluate", help="Evaluate configuration")
-	subparsers.add_parser("generate", help="todo")
-	subparsers.add_parser("regenerate", help="todo")
-	subparsers.add_parser("collect-garbage", help="todo")
-	subparsers.add_parser("deploy", help="todo")
+	eval_parser = subparsers.add_parser(
+		"evaluate", help="Evaluate configuration"
+	)
+
+	common_args(eval_parser)
+	gen_parser = subparsers.add_parser("generate", help="Generate secrets")
+
+	common_args(gen_parser)
+	gc_parser = subparsers.add_parser(
+		"collect-garbage", help="Delete stale secrets"
+	)
+
+	common_args(gc_parser)
+	deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
+	common_args(deploy_parser)
+
+	regen_parser = subparsers.add_parser(
+		"regenerate", help="Regenerate secrets"
+	)
+
+	common_args(regen_parser)
+	regen_parser.add_argument(
+		"-g",
+		"--generator",
+		dest="generators",
+		type=str,
+		required=True,
+		default=[],
+		action="append",
+		help="The generators to re-run the scripts of.",
+	)
 
 	args = parser.parse_args()
-	args = VarsArgs(**vars(args))
+	args = VarsArgs.from_dict(vars(args))
 
 	try:
 		config = evaluate_config(args)
@@ -79,6 +107,8 @@ def main() -> None:
 			print(config)
 		elif args.command == "generate":
 			generate_vars(args, config)
+		elif args.command == "regenerate":
+			regenerate_vars(args, config)
 		elif args.command == "collect-garbage":
 			collect_garbage(args, config)
 		else:
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 3bd73b75ae11..9c984224c976 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -151,13 +151,21 @@ def execution_order(config: VarsConfig) -> List[str]:
 
 # Returns a sublist of execution_order which only contains the generators
 # that need to be rebuilt.
-def rebuild_order(config: VarsConfig) -> List[str]:
+#
+# Optionally accepts a list of generators that must forcefully be included in
+# the returned list.
+def rebuild_order(config: VarsConfig, regenerate: List[str] = []) -> List[str]:
 	order = []
 
 	print("Rebuild order:")
 	for item in execution_order(config):
 		generator = config.generators[item]
 
+		if item in regenerate:
+			print(f"- '{item}' (forced)")
+			order.append(item)
+			continue
+
 		for dep in generator.dependencies:
 			if dep in order:
 				print(f"- '{item}' (dependency '{dep}' has changed)")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index fda25e565f44..ace5af2ec3c5 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -2,15 +2,16 @@ import os
 import tempfile
 import subprocess
 from pathlib import Path
+from typing import List
 from .args import VarsArgs
 from .config import VarsConfig
 from .exec import rebuild_order, build_binary, get_secret, set_secret
 from .error import VarsError
 
 
-def generate_vars(args: VarsArgs, config: VarsConfig):
-	order = rebuild_order(config)
-
+def generate_vars_from_order(
+	args: VarsArgs, config: VarsConfig, order: List[str]
+):
 	# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
 	# single temporary directory is not a concern.
 	with tempfile.TemporaryDirectory() as temp:
@@ -61,3 +62,17 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 					)
 
 	print(f"Successfully (re)run {len(order)} generator(s).")
+
+
+def generate_vars(args: VarsArgs, config: VarsConfig):
+	order = rebuild_order(config)
+	generate_vars_from_order(args, config, order)
+
+
+def regenerate_vars(args: VarsArgs, config: VarsConfig):
+	for gen_name in args.generators:
+		if gen_name not in config.generators:
+			raise VarsError(f"Invalid generator '{gen_name}'")
+
+	order = rebuild_order(config, args.generators)
+	generate_vars_from_order(args, config, order)
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index d4862b8cc00e..91d3af78c208 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -20,18 +20,23 @@ pkgs.testers.runNixOSTest {
   testScript = ''
     machine.wait_for_unit("default.target")
     # We ensure this works even if there's nothing there to garbage collect
-    machine.succeed("nix-vars -f /etc/nixos/config1.nix collect-garbage")
-    machine.succeed("nix-vars -f /etc/nixos/config1.nix generate")
+    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config1.nix")
+    machine.succeed("nix-vars generate -f /etc/nixos/config1.nix")
     t.assertEqual("Hewwo!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
     t.assertIn("< Hewwo! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
 
-    machine.succeed("nix-vars -f /etc/nixos/config2.nix collect-garbage")
+    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix")
     machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
 
-    machine.succeed("nix-vars -f /etc/nixos/config2.nix generate")
+    machine.succeed("nix-vars generate -f /etc/nixos/config2.nix")
     t.assertIn("< Hewwo! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
 
     # Should be a no-op
-    machine.succeed("nix-vars -f /etc/nixos/config2.nix collect-garbage")
+    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
+
+    # "derived" depends on "example"
+    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
   '';
 }
