From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nixos-vars: Merge generate and regenerate into a single command
Date: Wed, 29 Jul 2026 18:51:34 +0000
Message-ID: <547171.patch.c08f4940da34@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/c08f4940da34c27cc328bff342ebca1ef5e4de07
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py   |  2 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    | 33 +++++++------------
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   |  2 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/gc.py     |  4 ---
 .../ni/nixos-vars/nix_vars/generate.py        | 24 ++++----------
 5 files changed, 21 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index 528a560f6757..ee02ffcfbad5 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -16,7 +16,7 @@ class VarsArgs:
 	command: str  # gotta figure out how to type this properly
 
 	def from_dict(d: Mapping[str, Any]) -> Self:
-		# This one is only in the dict when the "regenerate" command is used.
+		# This one is only in the dict when the "generate" command is used.
 		# I wish we had proper sum types...
 		if "generators" not in d:
 			d["generators"] = None
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index 17c6c3ebac40..f4fd12850746 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -3,7 +3,7 @@ import sys
 from pathlib import Path
 from .error import VarsError
 from .eval import evaluate_config
-from .generate import generate_vars, regenerate_vars
+from .generate import generate_vars
 from .gc import collect_garbage
 from .args import VarsArgs
 
@@ -71,33 +71,26 @@ def main() -> None:
 	)
 
 	common_args(eval_parser)
-	gen_parser = subparsers.add_parser("generate", help="Generate secrets")
-
+	gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
 	common_args(gen_parser)
-	gc_parser = subparsers.add_parser(
-		"collect-garbage", help="Delete stale secrets"
-	)
-
-	common_args(gc_parser)
-	deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
-	common_args(deploy_parser)
-
-	regen_parser = subparsers.add_parser(
-		"regenerate", help="Regenerate secrets"
-	)
-
-	common_args(regen_parser)
-	regen_parser.add_argument(
+	gen_parser.add_argument(
 		"-g",
 		"--generator",
 		dest="generators",
 		type=str,
-		required=True,
 		default=[],
 		action="append",
-		help="The generators to re-run the scripts of.",
+		help="Generator(s) to force the regeneration of.",
+	)
+
+	gc_parser = subparsers.add_parser(
+		"collect-garbage", help="Delete stale secrets"
 	)
 
+	common_args(gc_parser)
+	deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
+	common_args(deploy_parser)
+
 	args = parser.parse_args()
 	args = VarsArgs.from_dict(vars(args))
 
@@ -107,8 +100,6 @@ def main() -> None:
 			print(config)
 		elif args.command == "generate":
 			generate_vars(args, config)
-		elif args.command == "regenerate":
-			regenerate_vars(args, config)
 		elif args.command == "collect-garbage":
 			collect_garbage(args, config)
 		else:
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 9c984224c976..67ee8cdbc649 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -154,7 +154,7 @@ def execution_order(config: VarsConfig) -> List[str]:
 #
 # Optionally accepts a list of generators that must forcefully be included in
 # the returned list.
-def rebuild_order(config: VarsConfig, regenerate: List[str] = []) -> List[str]:
+def rebuild_order(config: VarsConfig, regenerate: List[str]) -> List[str]:
 	order = []
 
 	print("Rebuild order:")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py b/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py
index 7a5ede295014..d94b07737d22 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py
@@ -4,7 +4,6 @@ from .exec import list_secrets, delete_secret
 
 
 def collect_garbage(args: VarsArgs, config: VarsConfig):
-	count = 0
 	for backend in config.generatorBackends.values():
 		if not backend.list or not backend.delete:
 			print(
@@ -24,7 +23,6 @@ def collect_garbage(args: VarsArgs, config: VarsConfig):
 			print(f"Skipping '{backend.name}': nothing to collect")
 			continue
 
-		count += 1
 		print(f"Backend '{backend.name}':")
 		for gen_name, file_name in sorted(unspecified):
 			if args.dry_run:
@@ -32,5 +30,3 @@ def collect_garbage(args: VarsArgs, config: VarsConfig):
 			else:
 				print(f"- Deleting '{gen_name}/{file_name}'")
 				delete_secret(file, backend, gen_name, file_name)
-
-	print(f"Successfully garbage collected {count} backend(s).")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index ace5af2ec3c5..5c18be3f1fb5 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -9,9 +9,13 @@ from .exec import rebuild_order, build_binary, get_secret, set_secret
 from .error import VarsError
 
 
-def generate_vars_from_order(
-	args: VarsArgs, config: VarsConfig, order: List[str]
-):
+def generate_vars(args: VarsArgs, config: VarsConfig):
+	order = rebuild_order(config, args.generators)
+
+	for gen_name in args.generators:
+		if gen_name not in config.generators:
+			raise VarsError(f"Invalid generator '{gen_name}'")
+
 	# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
 	# single temporary directory is not a concern.
 	with tempfile.TemporaryDirectory() as temp:
@@ -62,17 +66,3 @@ def generate_vars_from_order(
 					)
 
 	print(f"Successfully (re)run {len(order)} generator(s).")
-
-
-def generate_vars(args: VarsArgs, config: VarsConfig):
-	order = rebuild_order(config)
-	generate_vars_from_order(args, config, order)
-
-
-def regenerate_vars(args: VarsArgs, config: VarsConfig):
-	for gen_name in args.generators:
-		if gen_name not in config.generators:
-			raise VarsError(f"Invalid generator '{gen_name}'")
-
-	order = rebuild_order(config, args.generators)
-	generate_vars_from_order(args, config, order)
