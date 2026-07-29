From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] nixos-vars: Add support for direct JSON input
Date: Wed, 29 Jul 2026 18:51:17 +0000
Message-ID: <547171.patch.58b788feb3cf@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/58b788feb3cfc80d22920d51a521dc611163b41d
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../by-name/ni/nixos-vars/example/config.json | 31 +++++++++++
 pkgs/by-name/ni/nixos-vars/src/args.py        |  1 +
 pkgs/by-name/ni/nixos-vars/src/cli.py         | 12 ++++-
 pkgs/by-name/ni/nixos-vars/src/eval.py        | 54 ++++++++++---------
 4 files changed, 73 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config.json

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.json b/pkgs/by-name/ni/nixos-vars/example/config.json
new file mode 100644
index 000000000000..4d94b569dbcc
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config.json
@@ -0,0 +1,31 @@
+{
+	"_type": "vars-configuration",
+	"generatorBackends": {
+		"example": {
+			"delete": null,
+			"deploy": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv",
+			"deployLocal": null,
+			"exists": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv",
+			"get": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv",
+			"list": null,
+			"set": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv"
+		}
+	},
+	"generators": {
+		"example": {
+			"backend": "example",
+			"dependencies": [],
+			"files": {
+				"example": {
+					"deploy": true,
+					"name": "example",
+					"secret": true
+				}
+			},
+			"prompts": [],
+			"script": "/nix/store/lp9nw1kw5nqkmc8nlvf1fx0hin3f48kb-gen-example.drv"
+		}
+	},
+	"promptBackends": {},
+	"prompts": {}
+}
diff --git a/pkgs/by-name/ni/nixos-vars/src/args.py b/pkgs/by-name/ni/nixos-vars/src/args.py
index 4830df317d0f..a4da4c06d305 100644
--- a/pkgs/by-name/ni/nixos-vars/src/args.py
+++ b/pkgs/by-name/ni/nixos-vars/src/args.py
@@ -7,6 +7,7 @@ from typing import Optional
 class VarsArgs:
 	file: Optional[Path]
 	flake: Optional[str]
+	json: Optional[str]
 	nixpkgs: Optional[Path]
 	attr: Optional[str]
 	dry_run: bool
diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
index 936d462c9705..a106d3b07584 100644
--- a/pkgs/by-name/ni/nixos-vars/src/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/src/cli.py
@@ -29,6 +29,15 @@ def main() -> None:
 		help="Flake-based alternative to --file",
 	)
 
+	parser.add_argument(
+		"-j",
+		"--json",
+		type=str,
+		default=None,
+		metavar="<file>",
+		help="Parse the vars configuration from the given JSON file",
+	)
+
 	parser.add_argument(
 		"-A",
 		"--attr",
@@ -74,7 +83,8 @@ def main() -> None:
 
 	try:
 		if args.command == "evaluate":
-			evaluate_config(args)
+			config = evaluate_config(args)
+			print(config)
 		else:
 			raise VarsError(f"Command '{args.command}' is not implemented :(")
 	except VarsError as e:
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
index 6e7b2be632bd..e7d7bb894c39 100644
--- a/pkgs/by-name/ni/nixos-vars/src/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/eval.py
@@ -6,11 +6,35 @@ from .error import VarsError
 from .args import VarsArgs
 from .config import VarsConfig
 
+jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
+
+
+def evaluate_config(args: VarsArgs) -> VarsConfig:
+	return VarsConfig.fromJSON(evaluate_config_raw(args))
+
+
+def evaluate_config_raw(args: VarsArgs) -> Any:
+	configSources = []
+
+	if args.file is not None:
+		configSources.append(args.file)
+	if args.flake is not None:
+		configSources.append(args.flake)
+	if args.json is not None:
+		configSources.append(args.json)
+
+	if len(configSources) != 1:
+		raise VarsError(
+			"Precisely one of the --file, --flake, or --json flags must be given"
+		)
+
+	if args.json is not None:
+		try:
+			with open(args.json) as f:
+				return json.loads(f.read())
+		except json.decoder.JSONDecodeError as e:
+			raise VarsError(f"Error parsing JSON: {e}")
 
-def evaluate_config(args: VarsArgs) -> None:
-	if args.file is None and args.flake is None:
-		raise VarsError("Neither --file nor --flake was specified")
-	jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
 	if args.flake is not None:
 		expr = f"config: import {jsonify} {{ inherit config; }}"
 		# Currently passing --impure since `jsonify` is an absolute path...
@@ -31,25 +55,7 @@ import {jsonify} {{
 			text=True,
 			check=True,
 		)
-		data: Any = json.loads(result.stdout)
-		print(VarsConfig.fromJSON(data))
+
+		return json.loads(result.stdout)
 	except subprocess.CalledProcessError as e:
 		raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
-	pass
-
-
-#
-# 	gen_to_backend: dict[str, str] = {}
-# 	backend_objects: dict[str, Backend] = {}
-# 	for backend_name, backend_config in data.get("backends", {}).items():
-# 		gen_keys = list(backend_config.get("generators", {}).keys())
-# 		for gen in gen_keys:
-# 			gen_to_backend[gen] = backend_name
-# 		backend_config["generators"] = set(gen_keys)
-# 		backend_objects[backend_name] = Backend(backend_name, backend_config)
-#
-# 	return VarsConfig(
-# 		generators=data.get("generators", {}),
-# 		backends=backend_objects,
-# 		gen_to_backend=gen_to_backend,
-# 	)
