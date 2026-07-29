From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nixos-vars: Remove --nixpkgs arg
Date: Wed, 29 Jul 2026 18:51:18 +0000
Message-ID: <547171.patch.45a15e53f170@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/45a15e53f1708844bd9162261989ff4ad30555fc
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was confusing, since the name doesn't specify whether the override
applies to the host or target instance. Will add this back once a clear
use-case appears, as that way I know which one it *should* refer to.

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/args.py | 1 -
 pkgs/by-name/ni/nixos-vars/src/cli.py  | 8 --------
 pkgs/by-name/ni/nixos-vars/src/eval.py | 6 ++----
 3 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/args.py b/pkgs/by-name/ni/nixos-vars/src/args.py
index a4da4c06d305..49a21401748e 100644
--- a/pkgs/by-name/ni/nixos-vars/src/args.py
+++ b/pkgs/by-name/ni/nixos-vars/src/args.py
@@ -8,7 +8,6 @@ class VarsArgs:
 	file: Optional[Path]
 	flake: Optional[str]
 	json: Optional[str]
-	nixpkgs: Optional[Path]
 	attr: Optional[str]
 	dry_run: bool
 	yes: bool
diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
index a106d3b07584..ace358a125ee 100644
--- a/pkgs/by-name/ni/nixos-vars/src/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/src/cli.py
@@ -46,14 +46,6 @@ def main() -> None:
 		help="Gets the attribute at the given path",
 	)
 
-	parser.add_argument(
-		"--nixpkgs",
-		type=str,
-		required="NIX_PATH" not in os.environ,
-		metavar="<path>",
-		help="Path to nixpkgs tree (default: import from NIX_PATH)",
-	)
-
 	parser.add_argument(
 		"--dry-run",
 		action="store_true",
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
index e7d7bb894c39..b08ad4c2839e 100644
--- a/pkgs/by-name/ni/nixos-vars/src/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/eval.py
@@ -34,16 +34,14 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
 				return json.loads(f.read())
 		except json.decoder.JSONDecodeError as e:
 			raise VarsError(f"Error parsing JSON: {e}")
-
-	if args.flake is not None:
+	elif args.flake is not None:
 		expr = f"config: import {jsonify} {{ inherit config; }}"
 		# Currently passing --impure since `jsonify` is an absolute path...
 		evalCommand = [args.flake, "--impure", "--apply", expr]
-	else:
+	elif args.file is not None:
 		expr = f"""
 import {jsonify} {{
 	config = (import {args.file}){"" if args.attr is None else f".{args.attr}"};
-	pkgsHost = import {"<nixpkgs>" if args.nixpkgs is None else args.nixpkgs} {{}};
 }}
 """
 		evalCommand = ["--impure", "-E", expr]
