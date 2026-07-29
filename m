From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] nixos-vars: Package the CLI using Nix
Date: Wed, 29 Jul 2026 18:51:26 +0000
Message-ID: <547171.patch.63f122ce9fb7@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/63f122ce9fb7b910e9d6908616e4be59cc8f0923
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/default.nix        |   5 +
 .../by-name/ni/nixos-vars/example/default.nix |   4 +-
 .../ni/nixos-vars/example/flake/flake.nix     |   4 +-
 pkgs/by-name/ni/nixos-vars/example/nixos.nix  |   2 +-
 pkgs/by-name/ni/nixos-vars/nix-vars.nix       |  22 ++
 .../ni/nixos-vars/nix_vars/__init__.py        |   0
 .../ni/nixos-vars/nix_vars/__main__.py        |   4 +
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py   |  37 +++
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    |  86 +++++
 pkgs/by-name/ni/nixos-vars/nix_vars/config.py | 153 +++++++++
 pkgs/by-name/ni/nixos-vars/nix_vars/error.py  |   4 +
 pkgs/by-name/ni/nixos-vars/nix_vars/eval.py   |  45 +++
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 101 ++++++
 .../ni/nixos-vars/nix_vars/generate.py        |  61 ++++
 .../ni/nixos-vars/nix_vars/nix/jsonify.nix    |  76 +++++
 .../ni/nixos-vars/nix_vars/nix/module.nix     | 295 ++++++++++++++++++
 pkgs/by-name/ni/nixos-vars/pyproject.toml     |   6 +
 pkgs/by-name/ni/nixos-vars/src/__init__.py    |   0
 pkgs/by-name/ni/nixos-vars/src/__main__.py    |   4 -
 pkgs/by-name/ni/nixos-vars/src/args.py        |  37 ---
 pkgs/by-name/ni/nixos-vars/src/cli.py         |  86 -----
 pkgs/by-name/ni/nixos-vars/src/config.py      | 153 ---------
 pkgs/by-name/ni/nixos-vars/src/error.py       |   4 -
 pkgs/by-name/ni/nixos-vars/src/eval.py        |  45 ---
 pkgs/by-name/ni/nixos-vars/src/exec.py        | 101 ------
 pkgs/by-name/ni/nixos-vars/src/generate.py    |  61 ----
 .../by-name/ni/nixos-vars/src/nix/jsonify.nix |  76 -----
 pkgs/by-name/ni/nixos-vars/src/nix/module.nix | 295 ------------------
 28 files changed, 900 insertions(+), 867 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/default.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix-vars.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/__init__.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/__main__.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/args.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/config.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/error.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/pyproject.toml
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/__init__.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/__main__.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/args.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/cli.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/config.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/error.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/eval.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/exec.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/generate.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix/module.nix

diff --git a/pkgs/by-name/ni/nixos-vars/default.nix b/pkgs/by-name/ni/nixos-vars/default.nix
new file mode 100644
index 000000000000..93cfd3eb226e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/default.nix
@@ -0,0 +1,5 @@
+let
+  sources = import ./npins;
+  pkgs = import sources.nixpkgs { };
+in
+pkgs.python3Packages.callPackage ./nix-vars.nix { }
diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
index 7b27ef8fbe6b..15987fc3b95c 100644
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/default.nix
@@ -7,12 +7,12 @@ let
   pkgs = import sources.nixpkgs { };
   config = import "${sources.nixpkgs}/nixos/lib/eval-config.nix" {
     modules = [
-      ../src/nix/module.nix
+      ../nix_vars/nix/module.nix
       ./config.nix
     ];
   };
 in
-import ../src/nix/jsonify.nix {
+import ../nix_vars/nix/jsonify.nix {
   inherit config;
   pkgsHost = pkgs;
 }
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index 265a3f226130..10b6e6534eb2 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -6,12 +6,12 @@
       system = "aarch64-linux";
 
       modules = [
-        ../../src/nix/module.nix
+        ../../nix_vars/nix/module.nix
         ../config.nix
       ];
     };
 
-    varsConfigurations.differentArch = import ../../src/nix/jsonify.nix {
+    varsConfigurations.differentArch = import ../../nix_vars/nix/jsonify.nix {
       config = inputs.self.nixosConfigurations.example;
       pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
     };
diff --git a/pkgs/by-name/ni/nixos-vars/example/nixos.nix b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
index 4a568a6decb5..f79e4166a356 100644
--- a/pkgs/by-name/ni/nixos-vars/example/nixos.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
@@ -4,7 +4,7 @@ let
   sources = import ../npins;
   config = import "${sources.nixpkgs}/nixos/lib/eval-config.nix" {
     modules = [
-      ../src/nix/module.nix
+      ../nix_vars/nix/module.nix
       ./config.nix
     ];
   };
diff --git a/pkgs/by-name/ni/nixos-vars/nix-vars.nix b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
new file mode 100644
index 000000000000..3efac3f1074f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  buildPythonApplication,
+  setuptools,
+}:
+
+buildPythonApplication {
+  name = "nix-vars";
+  format = "pyproject";
+  nativeBuildInputs = [ setuptools ];
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.unions [
+      ./nix_vars
+      ./pyproject.toml
+    ];
+  };
+
+  postInstall = ''
+    cp -r nix_vars/nix $out/lib/python3.13/site-packages/nix_vars
+  '';
+}
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/__init__.py b/pkgs/by-name/ni/nixos-vars/nix_vars/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/__main__.py b/pkgs/by-name/ni/nixos-vars/nix_vars/__main__.py
new file mode 100644
index 000000000000..c291ee4be01d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/__main__.py
@@ -0,0 +1,4 @@
+from .cli import main
+
+if __name__ == "__main__":
+	main()
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
new file mode 100644
index 000000000000..3e01f70863a0
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -0,0 +1,37 @@
+from dataclasses import dataclass
+from pathlib import Path
+from typing import Optional, Any, Self, Mapping
+from .error import VarsError
+
+
+@dataclass
+class VarsArgs:
+	file: Optional[Path]
+	flake: Optional[str]
+	json: Optional[str]
+	attr: Optional[str]
+	dry_run: bool
+	yes: bool
+	command: str  # gotta figure out how to type this properly
+
+	def from_dict(d: Mapping[str, Any]) -> Self:
+		args = VarsArgs(**d)
+
+		configSources = []
+
+		if args.file is not None:
+			configSources.append(args.file)
+		if args.flake is not None:
+			configSources.append(args.flake)
+		if args.json is not None:
+			configSources.append(args.json)
+
+		if len(configSources) != 1:
+			raise VarsError(
+				"Precisely one of the --file, --flake, or --json flags must be provided"
+			)
+
+		if args.attr and not args.file:
+			raise VarsError("--attr is only supported for --file")
+
+		return args
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
new file mode 100644
index 000000000000..708234bf4fd7
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -0,0 +1,86 @@
+import argparse
+import sys
+from pathlib import Path
+from .error import VarsError
+from .eval import evaluate_config
+from .generate import generate_vars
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
+		"-j",
+		"--json",
+		type=str,
+		default=None,
+		metavar="<file>",
+		help="Parse the vars configuration from the given JSON file",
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
+		config = evaluate_config(args)
+		if args.command == "evaluate":
+			print(config)
+		elif args.command == "generate":
+			generate_vars(args, config)
+		else:
+			raise VarsError(f"Command '{args.command}' is not implemented :(")
+	except VarsError as e:
+		print(str(e), file=sys.stderr)
+		exit(1)
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
new file mode 100644
index 000000000000..9c5cd6b22e2e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
@@ -0,0 +1,153 @@
+from dataclasses import dataclass
+from typing import Mapping, List, Any, Set, Self
+from .error import VarsError
+
+
+@dataclass
+class VarsPromptBackend:
+	script: str
+
+	def from_jsom(json: Any) -> Self:
+		return VarsPromptBackend(script=json["script"])
+
+
+@dataclass
+class VarsPrompt:
+	description: str
+	backend: str
+	type: str  # There's probably a way to type this properly..
+
+	def from_jsom(json: Any) -> Self:
+		return VarsPrompt(
+			description=json["description"],
+			backend=json["backend"],
+			type=json["type"],
+		)
+
+
+@dataclass
+class VarsGeneratorBackend:
+	get: str
+	set: str
+	exists: str
+	delete: str
+	list: str
+	deploy: str
+	deployLocal: str
+
+	def from_jsom(json: Any) -> Self:
+		return VarsGeneratorBackend(
+			get=json["get"],
+			set=json["set"],
+			exists=json["exists"],
+			delete=json["delete"],
+			list=json["list"],
+			deploy=json["deploy"],
+			deployLocal=json["deployLocal"],
+		)
+
+
+@dataclass
+class VarsFile:
+	name: str
+	deploy: bool
+	secret: bool
+
+	def from_jsom(json: Any) -> Self:
+		return VarsFile(
+			name=json["name"], deploy=json["deploy"], secret=json["secret"]
+		)
+
+
+@dataclass
+class VarsGenerator:
+	name: str
+	backend: str
+	script: str
+	dependencies: List[str]
+	prompts: List[str]
+	files: List[VarsFile]
+
+	def from_jsom(name: str, json: Any) -> Self:
+		result = VarsGenerator(
+			name=name,
+			backend=json["backend"],
+			script=json["script"],
+			dependencies=json["dependencies"],
+			prompts=json["prompts"],
+			files=[],
+		)
+
+		for file in json["files"].values():
+			result.files.append(VarsFile.from_jsom(file))
+
+		return result
+
+
+@dataclass
+class VarsConfig:
+	prompts: Mapping[str, VarsPrompt]
+	promptBackends: Mapping[str, VarsPromptBackend]
+
+	generators: Mapping[str, VarsGenerator]
+	generatorBackends: Mapping[str, VarsGeneratorBackend]
+
+	def from_jsom(json: Any) -> Self:
+		result = VarsConfig({}, {}, {}, {})
+
+		for k, v in json["prompts"].items():
+			result.prompts[k] = VarsPrompt.from_jsom(v)
+
+		for k, v in json["promptBackends"].items():
+			result.promptBackends[k] = VarsPromptBackend.from_jsom(v)
+
+		for k, v in json["generators"].items():
+			result.generators[k] = VarsGenerator.from_jsom(k, v)
+
+		for k, v in json["generatorBackends"].items():
+			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(v)
+
+		referencedPrompts: Set[str] = set()
+		referencedGenerators: Set[str] = set()
+		referencedGeneratorBackends: Set[str] = set()
+		referencedPromptBackends: Set[str] = set()
+
+		for name, gen in result.generators.items():
+			referencedGenerators.update(gen.dependencies)
+			referencedPrompts.update(gen.prompts)
+			referencedGeneratorBackends.add(gen.backend)
+
+		for name, prompt in result.prompts.items():
+			referencedPromptBackends.add(prompt.backend)
+
+		if missingPromptBackends := referencedPromptBackends - set(
+			result.promptBackends.keys()
+		):
+			missingList = ", ".join(sorted(missingPromptBackends))
+			raise VarsError(
+				f"The following prompt backends are referenced but not defined: {missingList}"
+			)
+
+		if missingPrompts := referencedPrompts - set(result.prompts.keys()):
+			missingList = ", ".join(sorted(missingPrompts))
+			raise VarsError(
+				f"The following prompts are referenced but not defined: {missingList}"
+			)
+
+		if missingGeneratorBackends := referencedGeneratorBackends - set(
+			result.generators.keys()
+		):
+			missingList = ", ".join(sorted(missingGeneratorBackends))
+			raise VarsError(
+				f"The following generator backends are referenced but not defined: {missingList}"
+			)
+
+		if missingGenerators := referencedGenerators - set(
+			result.generators.keys()
+		):
+			missingList = ", ".join(sorted(missingGenerators))
+			raise VarsError(
+				f"The following generators are referenced but not defined: {missingList}"
+			)
+
+		return result
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/error.py b/pkgs/by-name/ni/nixos-vars/nix_vars/error.py
new file mode 100644
index 000000000000..0d112df5067a
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/error.py
@@ -0,0 +1,4 @@
+class VarsError(Exception):
+	"""Base exception for vars-ng errors."""
+
+	pass
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
new file mode 100644
index 000000000000..d135e7013a78
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
@@ -0,0 +1,45 @@
+import json
+import subprocess
+from pathlib import Path
+from typing import Any
+from .error import VarsError
+from .args import VarsArgs
+from .config import VarsConfig
+
+jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
+
+
+def evaluate_config(args: VarsArgs) -> VarsConfig:
+	return VarsConfig.from_jsom(evaluate_config_raw(args))
+
+
+def evaluate_config_raw(args: VarsArgs) -> Any:
+	if args.json is not None:
+		try:
+			with open(args.json) as f:
+				return json.loads(f.read())
+		except json.decoder.JSONDecodeError as e:
+			raise VarsError(f"Error parsing JSON: {e}")
+	elif args.flake is not None:
+		expr = f"config: import {jsonify} {{ inherit config; }}"
+		# Currently passing --impure since `jsonify` is an absolute path...
+		evalCommand = [args.flake, "--impure", "--apply", expr]
+	elif args.file is not None:
+		expr = f"""
+import {jsonify} {{
+	config = (import ./{args.file}){"" if args.attr is None else f".{args.attr}"};
+}}
+"""
+		evalCommand = ["--impure", "-E", expr]
+
+	try:
+		result = subprocess.run(
+			["nix", "eval", "--json", *evalCommand],
+			capture_output=True,
+			text=True,
+			check=True,
+		)
+
+		return json.loads(result.stdout)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
new file mode 100644
index 000000000000..039a99f02f76
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -0,0 +1,101 @@
+import subprocess
+import graphlib
+import functools
+from typing import List
+from pathlib import Path
+from .config import VarsConfig, VarsGeneratorBackend, VarsGenerator, VarsFile
+from .error import VarsError
+
+
+@functools.cache
+def build_binary(path: Path) -> Path:
+	try:
+		result = subprocess.run(
+			["nix-store", "--realise", path],
+			capture_output=True,
+			text=True,
+			check=True,
+		)
+
+		return result.stdout.strip()
+	except subprocess.CalledProcessError as e:
+		raise VarsError(f"Error building {path}:\n{e.stderr}")
+
+
+def file_exists(
+	backend: VarsGeneratorBackend, generator: VarsGenerator, file: VarsFile
+) -> bool:
+	binary = build_binary(backend.exists)
+	result = subprocess.run(
+		[binary, generator.name, file.name],
+		capture_output=True,
+		text=True,
+	)
+	return result.returncode == 0
+
+
+def get_secret(
+	config: VarsConfig, generator: VarsGenerator, file: VarsFile, out: Path
+):
+	backend = config.generatorBackends[generator.backend]
+	binary = build_binary(backend.get)
+	subprocess.run(
+		[binary, generator.name, file.name],
+		capture_output=True,
+		text=True,
+		check=True,
+		env={"out": out},
+	)
+
+
+def set_secret(
+	config: VarsConfig, generator: VarsGenerator, file: VarsFile, at: Path
+):
+	backend = config.generatorBackends[generator.backend]
+	binary = build_binary(backend.set)
+	subprocess.run(
+		[binary, generator.name, file.name],
+		capture_output=True,
+		text=True,
+		check=True,
+		env={"in": at},
+	)
+
+
+def execution_order(config: VarsConfig) -> List[str]:
+	ts = graphlib.TopologicalSorter()
+
+	for name, gen in config.generators.items():
+		ts.add(name, *gen.dependencies)
+
+	try:
+		return list(ts.static_order())
+	except Exception as e:
+		raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
+
+
+# Returns a sublist of execution_order which only contains the generators
+# that need to be rebuilt.
+def rebuild_order(config: VarsConfig) -> List[str]:
+	order = []
+
+	print("Rebuild order:")
+	for item in execution_order(config):
+		generator = config.generators[item]
+
+		for dep in generator.dependencies:
+			if dep in order:
+				print(f"- '{item}' (dependency '{dep}' has changed)")
+				order.append(item)
+				break
+		else:
+			for file in generator.files:
+				backend = config.generatorBackends[generator.backend]
+				if not file_exists(backend, generator, file):
+					print(f"- '{item}' (file '{file.name}' is missing)")
+					order.append(item)
+					break
+			else:
+				print(f"- Skipping '{item}'")
+
+	return order
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
new file mode 100644
index 000000000000..c7327ec1483e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -0,0 +1,61 @@
+import os
+import tempfile
+import subprocess
+from pathlib import Path
+from .args import VarsArgs
+from .config import VarsConfig
+from .exec import rebuild_order, build_binary, get_secret, set_secret
+from .error import VarsError
+
+
+def generate_vars(args: VarsArgs, config: VarsConfig):
+	order = rebuild_order(config)
+
+	# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
+	# single temporary directory is not a concern.
+	with tempfile.TemporaryDirectory() as temp:
+		temp = Path(temp)
+		for entry in order:
+			in_dir = temp / entry / "in"
+			out_dir = temp / entry / "out"
+			os.makedirs(in_dir)
+			os.makedirs(out_dir)
+
+			generator = config.generators[entry]
+			binary = build_binary(generator.script)
+
+			if args.dry_run:
+				print(f"Generating '{entry}'")
+				continue
+
+			for dep_name in generator.dependencies:
+				dep = config.generators[dep_name]
+				os.makedirs(in_dir / dep_name)
+				for file in dep.files:
+					try:
+						get_secret(
+							config, dep, file, in_dir / dep_name / file.name
+						)
+					except subprocess.CalledProcessError as e:
+						raise VarsError(
+							f"Error getting '{entry}/{file.name}': {e.stderr}"
+						)
+
+			try:
+				subprocess.run(
+					[binary],
+					env={"in": in_dir, "out": out_dir},
+					capture_output=True,
+					check=True,
+					text=True,
+				)
+			except subprocess.CalledProcessError as e:
+				raise VarsError(f"Error generating '{entry}': {e.stderr}")
+
+			for file in generator.files:
+				try:
+					set_secret(config, generator, file, out_dir / file.name)
+				except subprocess.CalledProcessError as e:
+					raise VarsError(
+						f"Error setting '{entry}/{file.name}': {e.stderr}"
+					)
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
new file mode 100644
index 000000000000..f3de2729c40a
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
@@ -0,0 +1,76 @@
+# Takes a configuration and prepares it to be consumed by the Python side.
+# There's three kinds of supported configurations:
+# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
+#   instance
+# - evaluated NixOS configurations (the options will be extracted from the
+#   respective NixOS module)
+# - evaluated vars configurations (the script will then be a NOOP)
+#
+# Note that this is *not* a NixOS module! This will be evaluated by the vars
+# CLI.
+{
+  config,
+  pkgsHost ? null,
+  pkgsTarget ? null,
+}:
+let
+  pkgsTarget' =
+    if pkgsTarget != null then
+      pkgsTarget
+    else if config._type or null == "configuration" then
+      config.pkgs
+    else
+      import <nixpkgs> { };
+
+  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
+
+  inherit (pkgsHost') lib;
+
+  # If the configuration has been evaluated already, simply keep it that way.
+  # Otherwise, evaluate it.
+  cfg =
+    if config._type or null == "configuration" then
+      config.config.vars
+    else
+      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
+        modules = [
+          ./module.nix
+          config
+        ];
+      }).config.vars;
+
+  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgsHost').drvPath;
+in
+# Make this call idempotent
+if config._type or null == "vars-configuration" then
+  config
+else
+  {
+    _type = "vars-configuration";
+
+    promptBackends = lib.mapAttrs (_: backend: {
+      script = evalDeferredPackage backend.script;
+    }) cfg.promptBackends;
+
+    prompts = lib.mapAttrs (_: prompt: {
+      inherit (prompt) description type backend;
+    }) cfg.prompts;
+
+    generatorBackends = lib.mapAttrs (_: backend: {
+      get = evalDeferredPackage backend.get;
+      set = evalDeferredPackage backend.set;
+      exists = evalDeferredPackage backend.exists;
+      delete = evalDeferredPackage backend.delete;
+      list = evalDeferredPackage backend.list;
+      deploy = evalDeferredPackage backend.deploy;
+      deployLocal = evalDeferredPackage backend.deployLocal;
+    }) cfg.generatorBackends;
+
+    generators = lib.mapAttrs (_: generator: {
+      inherit (generator) prompts dependencies backend;
+      script = evalDeferredPackage generator.script;
+      files = lib.mapAttrs (_: file: {
+        inherit (file) name deploy secret;
+      }) generator.files;
+    }) cfg.generators;
+  }
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
new file mode 100644
index 000000000000..44174d274bbe
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -0,0 +1,295 @@
+{ lib, config, ... }:
+let
+  safeName = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
+  cfg = config.vars;
+
+  delayedPackage =
+    description:
+    lib.mkOption {
+      inherit description;
+      type = lib.types.functionTo lib.types.package;
+      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
+    };
+
+  nullableDelayedPackage =
+    description:
+    lib.mkOption {
+      inherit description;
+      type = lib.types.nullOr (lib.types.functionTo lib.types.package);
+      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
+      default = null;
+    };
+
+  generatorBackendModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = "The name of the backend.";
+          type = lib.types.str;
+          readOnly = true;
+          default = name;
+        };
+
+        get = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script retrieves the
+          respective secret to $out.
+        '';
+
+        set = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script retrieves the
+          respective secret from $in and stores it in the appropriate location.
+        '';
+
+        exists = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script exists with status
+          code 0 if the secret exists, and with status code 1 otherwise.
+        '';
+
+        delete = nullableDelayedPackage ''
+          Given $1=gen_name and $2=file_name, the script deletes the respective
+          secret if it does exist.
+        '';
+
+        list = nullableDelayedPackage ''
+          A script that lists all files managed by this backend. Should output
+          space-separated or newline-separated pairs of: generator_name
+          file_name.
+        '';
+
+        deploy = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script deploys the respective
+          secret to the target machine. Any additional information required by
+          the deploy script can be provided by the user through environment
+          variables.
+        '';
+
+        deployLocal = nullableDelayedPackage ''
+          Given $1=gen_name and $2=file_name, the script deploys the respective
+          secret to the machine with system root mounted at $3=system_root.
+          This is useful for fresh installs from environments live live CDs,
+          where the target system is not yet up and running (even if
+          nixos-install has successfully completed).
+        '';
+
+        fixup = nullableDelayedPackage ''
+          This script will be run on every invocation of the CLI's generator
+          command. Given $1=gen_name and $2=file_name, the script performs any
+          necessary updates to the secrets' files (e.g. rekeying encrypted
+          secrets).
+        '';
+      };
+    }
+  );
+
+  fileModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = "name of the generated file ";
+          type = safeName;
+          readOnly = true;
+          default = name;
+          defaultText = "Name of the file";
+        };
+
+        deploy = lib.mkOption {
+          description = ''
+            Whether the file should be deployed to the target machine. Disable
+            this if the generated file is only used as an input to other
+            generators.
+          '';
+          type = lib.types.bool;
+          default = true;
+        };
+
+        secret = lib.mkOption {
+          description = ''
+            Whether the file should be treated as a secret. Backends might
+            treat such files differently (e.g. they might choose not to encrypt
+            them).
+          '';
+          type = lib.types.bool;
+          default = true;
+        };
+      };
+    }
+  );
+
+  generatorModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = ''
+            The name of the generator.
+            This name will be used to refer to the generator in other generators.
+          '';
+          type = safeName;
+          readOnly = true;
+          default = name;
+          defaultText = "Name of the generator";
+        };
+
+        prompts = lib.mkOption {
+          description = ''
+            A list of prompts this generator will have at its disposal.
+          '';
+          type = lib.types.listOf safeName;
+          default = [ ];
+        };
+
+        dependencies = lib.mkOption {
+          description = ''
+            A list of other generators this generator should be able to read the
+            output(s) of.
+          '';
+          type = lib.types.listOf safeName;
+          default = [ ];
+        };
+
+        files = lib.mkOption {
+          description = ''
+            A set of files to generate. The generator 'script' is expected to
+            produce exactly these files under $out.
+          '';
+          type = lib.types.attrsOf fileModule;
+          default = { };
+        };
+
+        script = delayedPackage ''
+          The script to run to generate the files. The script will be run with
+          the following environment variables:
+            - $in: The directory containing the output values of all declared
+              dependencies
+            - $out: The output directory to put the generated files
+            - $prompts: The directory containing the prompted values as files
+          The script should produce the files specified in the 'files' attribute
+          under $out.
+        '';
+
+        backend = lib.mkOption {
+          type = safeName;
+          description = "The backend responsible for handling this secret.";
+          default = cfg.defaultGeneratorBackend;
+        };
+      };
+    }
+  );
+
+  promptBackendModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = "The name of the backend.";
+          type = lib.types.str;
+          readOnly = true;
+          default = name;
+        };
+
+        script = delayedPackage ''
+          Given $1=prompt_type and $2=prompt_text, the script runs the prompt
+          by the user, then saves respective value to $out.
+        '';
+      };
+    }
+  );
+
+  promptModule = lib.types.submodule (
+    { name, ... }:
+    {
+      name = lib.mkOption {
+        description = "The name of the backend.";
+        type = lib.types.str;
+        readOnly = true;
+        default = name;
+      };
+
+      description = lib.mkOption {
+        description = ''
+          The description of the prompted value
+        '';
+        type = lib.types.str;
+        default = name;
+        defaultText = "Name of the prompt";
+        example = "SSH private key";
+      };
+
+      type = lib.mkOption {
+        description = ''
+          The input type of the prompt.
+          The following types are available:
+            - hidden: A hidden text (e.g. password)
+            - line: A single line of text
+            - multiline: A multiline text
+        '';
+        type = lib.types.enum [
+          "hidden"
+          "line"
+          "multiline"
+        ];
+        default = "line";
+      };
+
+      backend = lib.mkOption {
+        type = safeName;
+        description = "The backend responsible for handling this prompt.";
+        default = cfg.defaultPromptBackend;
+      };
+    }
+  );
+in
+{
+  options.vars = {
+    generatorBackends = lib.mkOption {
+      description = ''
+        A set of backends that handle storing and retrieving generated files.
+      '';
+      default = { };
+      type = lib.types.attrsOf generatorBackendModule;
+    };
+
+    generators = lib.mkOption {
+      description = ''
+        A set of generators that can be used to generate files. Generators are
+        scripts that produce files based on the values of other generators and
+        user input. Each generator is expected to produce a set of files under
+        a directory.
+      '';
+      default = { };
+      type = lib.types.attrsOf generatorModule;
+    };
+
+    defaultGeneratorBackend = lib.mkOption {
+      description = ''
+        The default backend to use for generators that do not specify one.
+      '';
+      type = safeName;
+    };
+
+    promptBackends = lib.mkOption {
+      description = ''
+        A set of backends that handle retrieving user inputs.
+      '';
+      default = { };
+      type = lib.types.attrsOf promptBackendModule;
+    };
+
+    prompts = lib.mkOption {
+      description = ''
+        TODO
+      '';
+      default = { };
+      type = lib.types.attrsOf promptModule;
+    };
+
+    defaultPromptBackend = lib.mkOption {
+      description = ''
+        The default backend to use for prompts that do not specify one.
+      '';
+      type = safeName;
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/pyproject.toml b/pkgs/by-name/ni/nixos-vars/pyproject.toml
new file mode 100644
index 000000000000..96cfd5d31b7e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/pyproject.toml
@@ -0,0 +1,6 @@
+[project]
+name = "nix-vars"
+version = "0.1.0"
+
+[project.scripts]
+nix-vars = "nix_vars.cli:main"
diff --git a/pkgs/by-name/ni/nixos-vars/src/__init__.py b/pkgs/by-name/ni/nixos-vars/src/__init__.py
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/ni/nixos-vars/src/__main__.py b/pkgs/by-name/ni/nixos-vars/src/__main__.py
deleted file mode 100644
index c291ee4be01d..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/__main__.py
+++ /dev/null
@@ -1,4 +0,0 @@
-from .cli import main
-
-if __name__ == "__main__":
-	main()
diff --git a/pkgs/by-name/ni/nixos-vars/src/args.py b/pkgs/by-name/ni/nixos-vars/src/args.py
deleted file mode 100644
index 3e01f70863a0..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/args.py
+++ /dev/null
@@ -1,37 +0,0 @@
-from dataclasses import dataclass
-from pathlib import Path
-from typing import Optional, Any, Self, Mapping
-from .error import VarsError
-
-
-@dataclass
-class VarsArgs:
-	file: Optional[Path]
-	flake: Optional[str]
-	json: Optional[str]
-	attr: Optional[str]
-	dry_run: bool
-	yes: bool
-	command: str  # gotta figure out how to type this properly
-
-	def from_dict(d: Mapping[str, Any]) -> Self:
-		args = VarsArgs(**d)
-
-		configSources = []
-
-		if args.file is not None:
-			configSources.append(args.file)
-		if args.flake is not None:
-			configSources.append(args.flake)
-		if args.json is not None:
-			configSources.append(args.json)
-
-		if len(configSources) != 1:
-			raise VarsError(
-				"Precisely one of the --file, --flake, or --json flags must be provided"
-			)
-
-		if args.attr and not args.file:
-			raise VarsError("--attr is only supported for --file")
-
-		return args
diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
deleted file mode 100644
index 708234bf4fd7..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/cli.py
+++ /dev/null
@@ -1,86 +0,0 @@
-import argparse
-import sys
-from pathlib import Path
-from .error import VarsError
-from .eval import evaluate_config
-from .generate import generate_vars
-from .args import VarsArgs
-
-
-def main() -> None:
-	parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
-
-	# Global arguments
-	parser.add_argument(
-		"-f",
-		"--file",
-		type=Path,
-		default=None,
-		metavar="<file>",
-		help="Path to config.nix",
-	)
-
-	parser.add_argument(
-		"-F",
-		"--flake",
-		type=str,
-		default=None,
-		metavar="<flake-uri#name>",
-		help="Flake-based alternative to --file",
-	)
-
-	parser.add_argument(
-		"-j",
-		"--json",
-		type=str,
-		default=None,
-		metavar="<file>",
-		help="Parse the vars configuration from the given JSON file",
-	)
-
-	parser.add_argument(
-		"-A",
-		"--attr",
-		type=str,
-		metavar="<attr-path>",
-		help="Gets the attribute at the given path",
-	)
-
-	parser.add_argument(
-		"--dry-run",
-		action="store_true",
-		help="Print what would be done without executing",
-	)
-
-	parser.add_argument(
-		"-y",
-		"--yes",
-		action="store_true",
-		help="Automatically confirm all backend execution prompts (dangerous)",
-	)
-
-	subparsers = parser.add_subparsers(
-		title="commands", dest="command", required=True
-	)
-
-	subparsers.add_parser("evaluate", help="Evaluate configuration")
-	subparsers.add_parser("generate", help="todo")
-	subparsers.add_parser("regenerate", help="todo")
-	subparsers.add_parser("collect-garbage", help="todo")
-	subparsers.add_parser("deploy", help="todo")
-
-	args = parser.parse_args()
-	args = VarsArgs(**vars(args))
-	print(args)
-
-	try:
-		config = evaluate_config(args)
-		if args.command == "evaluate":
-			print(config)
-		elif args.command == "generate":
-			generate_vars(args, config)
-		else:
-			raise VarsError(f"Command '{args.command}' is not implemented :(")
-	except VarsError as e:
-		print(str(e), file=sys.stderr)
-		exit(1)
diff --git a/pkgs/by-name/ni/nixos-vars/src/config.py b/pkgs/by-name/ni/nixos-vars/src/config.py
deleted file mode 100644
index 9c5cd6b22e2e..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/config.py
+++ /dev/null
@@ -1,153 +0,0 @@
-from dataclasses import dataclass
-from typing import Mapping, List, Any, Set, Self
-from .error import VarsError
-
-
-@dataclass
-class VarsPromptBackend:
-	script: str
-
-	def from_jsom(json: Any) -> Self:
-		return VarsPromptBackend(script=json["script"])
-
-
-@dataclass
-class VarsPrompt:
-	description: str
-	backend: str
-	type: str  # There's probably a way to type this properly..
-
-	def from_jsom(json: Any) -> Self:
-		return VarsPrompt(
-			description=json["description"],
-			backend=json["backend"],
-			type=json["type"],
-		)
-
-
-@dataclass
-class VarsGeneratorBackend:
-	get: str
-	set: str
-	exists: str
-	delete: str
-	list: str
-	deploy: str
-	deployLocal: str
-
-	def from_jsom(json: Any) -> Self:
-		return VarsGeneratorBackend(
-			get=json["get"],
-			set=json["set"],
-			exists=json["exists"],
-			delete=json["delete"],
-			list=json["list"],
-			deploy=json["deploy"],
-			deployLocal=json["deployLocal"],
-		)
-
-
-@dataclass
-class VarsFile:
-	name: str
-	deploy: bool
-	secret: bool
-
-	def from_jsom(json: Any) -> Self:
-		return VarsFile(
-			name=json["name"], deploy=json["deploy"], secret=json["secret"]
-		)
-
-
-@dataclass
-class VarsGenerator:
-	name: str
-	backend: str
-	script: str
-	dependencies: List[str]
-	prompts: List[str]
-	files: List[VarsFile]
-
-	def from_jsom(name: str, json: Any) -> Self:
-		result = VarsGenerator(
-			name=name,
-			backend=json["backend"],
-			script=json["script"],
-			dependencies=json["dependencies"],
-			prompts=json["prompts"],
-			files=[],
-		)
-
-		for file in json["files"].values():
-			result.files.append(VarsFile.from_jsom(file))
-
-		return result
-
-
-@dataclass
-class VarsConfig:
-	prompts: Mapping[str, VarsPrompt]
-	promptBackends: Mapping[str, VarsPromptBackend]
-
-	generators: Mapping[str, VarsGenerator]
-	generatorBackends: Mapping[str, VarsGeneratorBackend]
-
-	def from_jsom(json: Any) -> Self:
-		result = VarsConfig({}, {}, {}, {})
-
-		for k, v in json["prompts"].items():
-			result.prompts[k] = VarsPrompt.from_jsom(v)
-
-		for k, v in json["promptBackends"].items():
-			result.promptBackends[k] = VarsPromptBackend.from_jsom(v)
-
-		for k, v in json["generators"].items():
-			result.generators[k] = VarsGenerator.from_jsom(k, v)
-
-		for k, v in json["generatorBackends"].items():
-			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(v)
-
-		referencedPrompts: Set[str] = set()
-		referencedGenerators: Set[str] = set()
-		referencedGeneratorBackends: Set[str] = set()
-		referencedPromptBackends: Set[str] = set()
-
-		for name, gen in result.generators.items():
-			referencedGenerators.update(gen.dependencies)
-			referencedPrompts.update(gen.prompts)
-			referencedGeneratorBackends.add(gen.backend)
-
-		for name, prompt in result.prompts.items():
-			referencedPromptBackends.add(prompt.backend)
-
-		if missingPromptBackends := referencedPromptBackends - set(
-			result.promptBackends.keys()
-		):
-			missingList = ", ".join(sorted(missingPromptBackends))
-			raise VarsError(
-				f"The following prompt backends are referenced but not defined: {missingList}"
-			)
-
-		if missingPrompts := referencedPrompts - set(result.prompts.keys()):
-			missingList = ", ".join(sorted(missingPrompts))
-			raise VarsError(
-				f"The following prompts are referenced but not defined: {missingList}"
-			)
-
-		if missingGeneratorBackends := referencedGeneratorBackends - set(
-			result.generators.keys()
-		):
-			missingList = ", ".join(sorted(missingGeneratorBackends))
-			raise VarsError(
-				f"The following generator backends are referenced but not defined: {missingList}"
-			)
-
-		if missingGenerators := referencedGenerators - set(
-			result.generators.keys()
-		):
-			missingList = ", ".join(sorted(missingGenerators))
-			raise VarsError(
-				f"The following generators are referenced but not defined: {missingList}"
-			)
-
-		return result
diff --git a/pkgs/by-name/ni/nixos-vars/src/error.py b/pkgs/by-name/ni/nixos-vars/src/error.py
deleted file mode 100644
index 0d112df5067a..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/error.py
+++ /dev/null
@@ -1,4 +0,0 @@
-class VarsError(Exception):
-	"""Base exception for vars-ng errors."""
-
-	pass
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
deleted file mode 100644
index d135e7013a78..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/eval.py
+++ /dev/null
@@ -1,45 +0,0 @@
-import json
-import subprocess
-from pathlib import Path
-from typing import Any
-from .error import VarsError
-from .args import VarsArgs
-from .config import VarsConfig
-
-jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
-
-
-def evaluate_config(args: VarsArgs) -> VarsConfig:
-	return VarsConfig.from_jsom(evaluate_config_raw(args))
-
-
-def evaluate_config_raw(args: VarsArgs) -> Any:
-	if args.json is not None:
-		try:
-			with open(args.json) as f:
-				return json.loads(f.read())
-		except json.decoder.JSONDecodeError as e:
-			raise VarsError(f"Error parsing JSON: {e}")
-	elif args.flake is not None:
-		expr = f"config: import {jsonify} {{ inherit config; }}"
-		# Currently passing --impure since `jsonify` is an absolute path...
-		evalCommand = [args.flake, "--impure", "--apply", expr]
-	elif args.file is not None:
-		expr = f"""
-import {jsonify} {{
-	config = (import ./{args.file}){"" if args.attr is None else f".{args.attr}"};
-}}
-"""
-		evalCommand = ["--impure", "-E", expr]
-
-	try:
-		result = subprocess.run(
-			["nix", "eval", "--json", *evalCommand],
-			capture_output=True,
-			text=True,
-			check=True,
-		)
-
-		return json.loads(result.stdout)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/exec.py b/pkgs/by-name/ni/nixos-vars/src/exec.py
deleted file mode 100644
index 039a99f02f76..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/exec.py
+++ /dev/null
@@ -1,101 +0,0 @@
-import subprocess
-import graphlib
-import functools
-from typing import List
-from pathlib import Path
-from .config import VarsConfig, VarsGeneratorBackend, VarsGenerator, VarsFile
-from .error import VarsError
-
-
-@functools.cache
-def build_binary(path: Path) -> Path:
-	try:
-		result = subprocess.run(
-			["nix-store", "--realise", path],
-			capture_output=True,
-			text=True,
-			check=True,
-		)
-
-		return result.stdout.strip()
-	except subprocess.CalledProcessError as e:
-		raise VarsError(f"Error building {path}:\n{e.stderr}")
-
-
-def file_exists(
-	backend: VarsGeneratorBackend, generator: VarsGenerator, file: VarsFile
-) -> bool:
-	binary = build_binary(backend.exists)
-	result = subprocess.run(
-		[binary, generator.name, file.name],
-		capture_output=True,
-		text=True,
-	)
-	return result.returncode == 0
-
-
-def get_secret(
-	config: VarsConfig, generator: VarsGenerator, file: VarsFile, out: Path
-):
-	backend = config.generatorBackends[generator.backend]
-	binary = build_binary(backend.get)
-	subprocess.run(
-		[binary, generator.name, file.name],
-		capture_output=True,
-		text=True,
-		check=True,
-		env={"out": out},
-	)
-
-
-def set_secret(
-	config: VarsConfig, generator: VarsGenerator, file: VarsFile, at: Path
-):
-	backend = config.generatorBackends[generator.backend]
-	binary = build_binary(backend.set)
-	subprocess.run(
-		[binary, generator.name, file.name],
-		capture_output=True,
-		text=True,
-		check=True,
-		env={"in": at},
-	)
-
-
-def execution_order(config: VarsConfig) -> List[str]:
-	ts = graphlib.TopologicalSorter()
-
-	for name, gen in config.generators.items():
-		ts.add(name, *gen.dependencies)
-
-	try:
-		return list(ts.static_order())
-	except Exception as e:
-		raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
-
-
-# Returns a sublist of execution_order which only contains the generators
-# that need to be rebuilt.
-def rebuild_order(config: VarsConfig) -> List[str]:
-	order = []
-
-	print("Rebuild order:")
-	for item in execution_order(config):
-		generator = config.generators[item]
-
-		for dep in generator.dependencies:
-			if dep in order:
-				print(f"- '{item}' (dependency '{dep}' has changed)")
-				order.append(item)
-				break
-		else:
-			for file in generator.files:
-				backend = config.generatorBackends[generator.backend]
-				if not file_exists(backend, generator, file):
-					print(f"- '{item}' (file '{file.name}' is missing)")
-					order.append(item)
-					break
-			else:
-				print(f"- Skipping '{item}'")
-
-	return order
diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
deleted file mode 100644
index c7327ec1483e..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/generate.py
+++ /dev/null
@@ -1,61 +0,0 @@
-import os
-import tempfile
-import subprocess
-from pathlib import Path
-from .args import VarsArgs
-from .config import VarsConfig
-from .exec import rebuild_order, build_binary, get_secret, set_secret
-from .error import VarsError
-
-
-def generate_vars(args: VarsArgs, config: VarsConfig):
-	order = rebuild_order(config)
-
-	# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
-	# single temporary directory is not a concern.
-	with tempfile.TemporaryDirectory() as temp:
-		temp = Path(temp)
-		for entry in order:
-			in_dir = temp / entry / "in"
-			out_dir = temp / entry / "out"
-			os.makedirs(in_dir)
-			os.makedirs(out_dir)
-
-			generator = config.generators[entry]
-			binary = build_binary(generator.script)
-
-			if args.dry_run:
-				print(f"Generating '{entry}'")
-				continue
-
-			for dep_name in generator.dependencies:
-				dep = config.generators[dep_name]
-				os.makedirs(in_dir / dep_name)
-				for file in dep.files:
-					try:
-						get_secret(
-							config, dep, file, in_dir / dep_name / file.name
-						)
-					except subprocess.CalledProcessError as e:
-						raise VarsError(
-							f"Error getting '{entry}/{file.name}': {e.stderr}"
-						)
-
-			try:
-				subprocess.run(
-					[binary],
-					env={"in": in_dir, "out": out_dir},
-					capture_output=True,
-					check=True,
-					text=True,
-				)
-			except subprocess.CalledProcessError as e:
-				raise VarsError(f"Error generating '{entry}': {e.stderr}")
-
-			for file in generator.files:
-				try:
-					set_secret(config, generator, file, out_dir / file.name)
-				except subprocess.CalledProcessError as e:
-					raise VarsError(
-						f"Error setting '{entry}/{file.name}': {e.stderr}"
-					)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
deleted file mode 100644
index f3de2729c40a..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-# Takes a configuration and prepares it to be consumed by the Python side.
-# There's three kinds of supported configurations:
-# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
-#   instance
-# - evaluated NixOS configurations (the options will be extracted from the
-#   respective NixOS module)
-# - evaluated vars configurations (the script will then be a NOOP)
-#
-# Note that this is *not* a NixOS module! This will be evaluated by the vars
-# CLI.
-{
-  config,
-  pkgsHost ? null,
-  pkgsTarget ? null,
-}:
-let
-  pkgsTarget' =
-    if pkgsTarget != null then
-      pkgsTarget
-    else if config._type or null == "configuration" then
-      config.pkgs
-    else
-      import <nixpkgs> { };
-
-  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
-
-  inherit (pkgsHost') lib;
-
-  # If the configuration has been evaluated already, simply keep it that way.
-  # Otherwise, evaluate it.
-  cfg =
-    if config._type or null == "configuration" then
-      config.config.vars
-    else
-      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
-        modules = [
-          ./module.nix
-          config
-        ];
-      }).config.vars;
-
-  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgsHost').drvPath;
-in
-# Make this call idempotent
-if config._type or null == "vars-configuration" then
-  config
-else
-  {
-    _type = "vars-configuration";
-
-    promptBackends = lib.mapAttrs (_: backend: {
-      script = evalDeferredPackage backend.script;
-    }) cfg.promptBackends;
-
-    prompts = lib.mapAttrs (_: prompt: {
-      inherit (prompt) description type backend;
-    }) cfg.prompts;
-
-    generatorBackends = lib.mapAttrs (_: backend: {
-      get = evalDeferredPackage backend.get;
-      set = evalDeferredPackage backend.set;
-      exists = evalDeferredPackage backend.exists;
-      delete = evalDeferredPackage backend.delete;
-      list = evalDeferredPackage backend.list;
-      deploy = evalDeferredPackage backend.deploy;
-      deployLocal = evalDeferredPackage backend.deployLocal;
-    }) cfg.generatorBackends;
-
-    generators = lib.mapAttrs (_: generator: {
-      inherit (generator) prompts dependencies backend;
-      script = evalDeferredPackage generator.script;
-      files = lib.mapAttrs (_: file: {
-        inherit (file) name deploy secret;
-      }) generator.files;
-    }) cfg.generators;
-  }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/module.nix b/pkgs/by-name/ni/nixos-vars/src/nix/module.nix
deleted file mode 100644
index 44174d274bbe..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix/module.nix
+++ /dev/null
@@ -1,295 +0,0 @@
-{ lib, config, ... }:
-let
-  safeName = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
-  cfg = config.vars;
-
-  delayedPackage =
-    description:
-    lib.mkOption {
-      inherit description;
-      type = lib.types.functionTo lib.types.package;
-      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
-    };
-
-  nullableDelayedPackage =
-    description:
-    lib.mkOption {
-      inherit description;
-      type = lib.types.nullOr (lib.types.functionTo lib.types.package);
-      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
-      default = null;
-    };
-
-  generatorBackendModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = "The name of the backend.";
-          type = lib.types.str;
-          readOnly = true;
-          default = name;
-        };
-
-        get = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script retrieves the
-          respective secret to $out.
-        '';
-
-        set = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script retrieves the
-          respective secret from $in and stores it in the appropriate location.
-        '';
-
-        exists = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script exists with status
-          code 0 if the secret exists, and with status code 1 otherwise.
-        '';
-
-        delete = nullableDelayedPackage ''
-          Given $1=gen_name and $2=file_name, the script deletes the respective
-          secret if it does exist.
-        '';
-
-        list = nullableDelayedPackage ''
-          A script that lists all files managed by this backend. Should output
-          space-separated or newline-separated pairs of: generator_name
-          file_name.
-        '';
-
-        deploy = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script deploys the respective
-          secret to the target machine. Any additional information required by
-          the deploy script can be provided by the user through environment
-          variables.
-        '';
-
-        deployLocal = nullableDelayedPackage ''
-          Given $1=gen_name and $2=file_name, the script deploys the respective
-          secret to the machine with system root mounted at $3=system_root.
-          This is useful for fresh installs from environments live live CDs,
-          where the target system is not yet up and running (even if
-          nixos-install has successfully completed).
-        '';
-
-        fixup = nullableDelayedPackage ''
-          This script will be run on every invocation of the CLI's generator
-          command. Given $1=gen_name and $2=file_name, the script performs any
-          necessary updates to the secrets' files (e.g. rekeying encrypted
-          secrets).
-        '';
-      };
-    }
-  );
-
-  fileModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = "name of the generated file ";
-          type = safeName;
-          readOnly = true;
-          default = name;
-          defaultText = "Name of the file";
-        };
-
-        deploy = lib.mkOption {
-          description = ''
-            Whether the file should be deployed to the target machine. Disable
-            this if the generated file is only used as an input to other
-            generators.
-          '';
-          type = lib.types.bool;
-          default = true;
-        };
-
-        secret = lib.mkOption {
-          description = ''
-            Whether the file should be treated as a secret. Backends might
-            treat such files differently (e.g. they might choose not to encrypt
-            them).
-          '';
-          type = lib.types.bool;
-          default = true;
-        };
-      };
-    }
-  );
-
-  generatorModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = ''
-            The name of the generator.
-            This name will be used to refer to the generator in other generators.
-          '';
-          type = safeName;
-          readOnly = true;
-          default = name;
-          defaultText = "Name of the generator";
-        };
-
-        prompts = lib.mkOption {
-          description = ''
-            A list of prompts this generator will have at its disposal.
-          '';
-          type = lib.types.listOf safeName;
-          default = [ ];
-        };
-
-        dependencies = lib.mkOption {
-          description = ''
-            A list of other generators this generator should be able to read the
-            output(s) of.
-          '';
-          type = lib.types.listOf safeName;
-          default = [ ];
-        };
-
-        files = lib.mkOption {
-          description = ''
-            A set of files to generate. The generator 'script' is expected to
-            produce exactly these files under $out.
-          '';
-          type = lib.types.attrsOf fileModule;
-          default = { };
-        };
-
-        script = delayedPackage ''
-          The script to run to generate the files. The script will be run with
-          the following environment variables:
-            - $in: The directory containing the output values of all declared
-              dependencies
-            - $out: The output directory to put the generated files
-            - $prompts: The directory containing the prompted values as files
-          The script should produce the files specified in the 'files' attribute
-          under $out.
-        '';
-
-        backend = lib.mkOption {
-          type = safeName;
-          description = "The backend responsible for handling this secret.";
-          default = cfg.defaultGeneratorBackend;
-        };
-      };
-    }
-  );
-
-  promptBackendModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = "The name of the backend.";
-          type = lib.types.str;
-          readOnly = true;
-          default = name;
-        };
-
-        script = delayedPackage ''
-          Given $1=prompt_type and $2=prompt_text, the script runs the prompt
-          by the user, then saves respective value to $out.
-        '';
-      };
-    }
-  );
-
-  promptModule = lib.types.submodule (
-    { name, ... }:
-    {
-      name = lib.mkOption {
-        description = "The name of the backend.";
-        type = lib.types.str;
-        readOnly = true;
-        default = name;
-      };
-
-      description = lib.mkOption {
-        description = ''
-          The description of the prompted value
-        '';
-        type = lib.types.str;
-        default = name;
-        defaultText = "Name of the prompt";
-        example = "SSH private key";
-      };
-
-      type = lib.mkOption {
-        description = ''
-          The input type of the prompt.
-          The following types are available:
-            - hidden: A hidden text (e.g. password)
-            - line: A single line of text
-            - multiline: A multiline text
-        '';
-        type = lib.types.enum [
-          "hidden"
-          "line"
-          "multiline"
-        ];
-        default = "line";
-      };
-
-      backend = lib.mkOption {
-        type = safeName;
-        description = "The backend responsible for handling this prompt.";
-        default = cfg.defaultPromptBackend;
-      };
-    }
-  );
-in
-{
-  options.vars = {
-    generatorBackends = lib.mkOption {
-      description = ''
-        A set of backends that handle storing and retrieving generated files.
-      '';
-      default = { };
-      type = lib.types.attrsOf generatorBackendModule;
-    };
-
-    generators = lib.mkOption {
-      description = ''
-        A set of generators that can be used to generate files. Generators are
-        scripts that produce files based on the values of other generators and
-        user input. Each generator is expected to produce a set of files under
-        a directory.
-      '';
-      default = { };
-      type = lib.types.attrsOf generatorModule;
-    };
-
-    defaultGeneratorBackend = lib.mkOption {
-      description = ''
-        The default backend to use for generators that do not specify one.
-      '';
-      type = safeName;
-    };
-
-    promptBackends = lib.mkOption {
-      description = ''
-        A set of backends that handle retrieving user inputs.
-      '';
-      default = { };
-      type = lib.types.attrsOf promptBackendModule;
-    };
-
-    prompts = lib.mkOption {
-      description = ''
-        TODO
-      '';
-      default = { };
-      type = lib.types.attrsOf promptModule;
-    };
-
-    defaultPromptBackend = lib.mkOption {
-      description = ''
-        The default backend to use for prompts that do not specify one.
-      '';
-      type = safeName;
-    };
-  };
-}
