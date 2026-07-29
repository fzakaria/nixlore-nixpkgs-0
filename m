From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] nixos-vars: Compute the evaluation order
Date: Wed, 29 Jul 2026 18:51:20 +0000
Message-ID: <547171.patch.1cfd433c2a95@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/1cfd433c2a950e8eb71e5085458621fd12eadeed
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/args.py     | 25 ++++++++++-
 pkgs/by-name/ni/nixos-vars/src/cli.py      |  6 ++-
 pkgs/by-name/ni/nixos-vars/src/config.py   | 49 ++++++++++++++++++----
 pkgs/by-name/ni/nixos-vars/src/eval.py     | 16 +------
 pkgs/by-name/ni/nixos-vars/src/generate.py |  6 +++
 5 files changed, 77 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/generate.py

diff --git a/pkgs/by-name/ni/nixos-vars/src/args.py b/pkgs/by-name/ni/nixos-vars/src/args.py
index 49a21401748e..3e01f70863a0 100644
--- a/pkgs/by-name/ni/nixos-vars/src/args.py
+++ b/pkgs/by-name/ni/nixos-vars/src/args.py
@@ -1,6 +1,7 @@
 from dataclasses import dataclass
 from pathlib import Path
-from typing import Optional
+from typing import Optional, Any, Self, Mapping
+from .error import VarsError
 
 
 @dataclass
@@ -12,3 +13,25 @@ class VarsArgs:
 	dry_run: bool
 	yes: bool
 	command: str  # gotta figure out how to type this properly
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
diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
index ace358a125ee..708234bf4fd7 100644
--- a/pkgs/by-name/ni/nixos-vars/src/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/src/cli.py
@@ -1,9 +1,9 @@
 import argparse
-import os
 import sys
 from pathlib import Path
 from .error import VarsError
 from .eval import evaluate_config
+from .generate import generate_vars
 from .args import VarsArgs
 
 
@@ -74,9 +74,11 @@ def main() -> None:
 	print(args)
 
 	try:
+		config = evaluate_config(args)
 		if args.command == "evaluate":
-			config = evaluate_config(args)
 			print(config)
+		elif args.command == "generate":
+			generate_vars(args, config)
 		else:
 			raise VarsError(f"Command '{args.command}' is not implemented :(")
 	except VarsError as e:
diff --git a/pkgs/by-name/ni/nixos-vars/src/config.py b/pkgs/by-name/ni/nixos-vars/src/config.py
index c59cc441d708..a129a0611796 100644
--- a/pkgs/by-name/ni/nixos-vars/src/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/config.py
@@ -1,12 +1,14 @@
 from dataclasses import dataclass
-from typing import Mapping, List, Any
+from typing import Mapping, List, Any, Set, Self
+from graphlib import TopologicalSorter
+from .error import VarsError
 
 
 @dataclass
 class VarsPromptBackend:
 	script: str
 
-	def fromJSON(json: Any):
+	def fromJSON(json: Any) -> Self:
 		return VarsPromptBackend(json["script"])
 
 
@@ -16,7 +18,7 @@ class VarsPrompt:
 	backend: str
 	type: str  # There's probably a way to type this properly..
 
-	def fromJSON(json: Any):
+	def fromJSON(json: Any) -> Self:
 		return VarsPrompt(json["description"], json["backend"], json["type"])
 
 
@@ -30,7 +32,7 @@ class VarsGeneratorBackend:
 	deploy: str
 	deployLocal: str
 
-	def fromJSON(json: Any):
+	def fromJSON(json: Any) -> Self:
 		return VarsGeneratorBackend(
 			json["get"],
 			json["set"],
@@ -48,7 +50,7 @@ class VarsFile:
 	deploy: bool
 	secret: bool
 
-	def fromJSON(json: Any):
+	def fromJSON(json: Any) -> Self:
 		return VarsFile(json["name"], json["deploy"], json["secret"])
 
 
@@ -60,7 +62,7 @@ class VarsGenerator:
 	prompts: List[str]
 	files: List[VarsFile]
 
-	def fromJSON(json: Any):
+	def fromJSON(json: Any) -> Self:
 		result = VarsGenerator(
 			json["backend"],
 			json["script"],
@@ -83,7 +85,7 @@ class VarsConfig:
 	generators: Mapping[str, VarsGenerator]
 	generatorBackends: Mapping[str, VarsGeneratorBackend]
 
-	def fromJSON(json: Any):
+	def fromJSON(json: Any) -> Self:
 		result = VarsConfig({}, {}, {}, {})
 
 		for k, v in json["prompts"].items():
@@ -98,4 +100,37 @@ class VarsConfig:
 		for k, v in json["generatorBackends"].items():
 			result.generatorBackends[k] = VarsGeneratorBackend.fromJSON(v)
 
+		missingPrompts: Set[str] = set()
+		promptNames = set(result.prompts.keys())
+
+		missingDependencies: Set[str] = set()
+		dependencyNames = set(result.generators.keys())
+
+		for name, gen in result.generators.items():
+			missingDependencies.update(set(gen.dependencies) - dependencyNames)
+			missingPrompts.update(set(gen.prompts) - promptNames)
+
+		if missingPrompts:
+			missingList = ", ".join(sorted(missingPrompts))
+			raise VarsError(
+				f"The following prompts are referenced but not defined: {missingList}"
+			)
+
+		if missingDependencies:
+			missingList = ", ".join(sorted(missingDependencies))
+			raise VarsError(
+				f"The following generators are referenced but not defined: {missingList}"
+			)
+
 		return result
+
+	def executionOrder(self) -> List[str]:
+		ts = TopologicalSorter()
+
+		for name, gen in self.generators.items():
+			ts.add(name, *gen.dependencies)
+
+		try:
+			return list(ts.static_order())
+		except Exception as e:
+			raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
index b08ad4c2839e..7d11cce3ccac 100644
--- a/pkgs/by-name/ni/nixos-vars/src/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/eval.py
@@ -14,20 +14,6 @@ def evaluate_config(args: VarsArgs) -> VarsConfig:
 
 
 def evaluate_config_raw(args: VarsArgs) -> Any:
-	configSources = []
-
-	if args.file is not None:
-		configSources.append(args.file)
-	if args.flake is not None:
-		configSources.append(args.flake)
-	if args.json is not None:
-		configSources.append(args.json)
-
-	if len(configSources) != 1:
-		raise VarsError(
-			"Precisely one of the --file, --flake, or --json flags must be given"
-		)
-
 	if args.json is not None:
 		try:
 			with open(args.json) as f:
@@ -41,7 +27,7 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
 	elif args.file is not None:
 		expr = f"""
 import {jsonify} {{
-	config = (import {args.file}){"" if args.attr is None else f".{args.attr}"};
+	config = (import ./{args.file}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
 		evalCommand = ["--impure", "-E", expr]
diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
new file mode 100644
index 000000000000..fabf687361e5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/generate.py
@@ -0,0 +1,6 @@
+from .args import VarsArgs
+from .config import VarsConfig
+
+
+def generate_vars(args: VarsArgs, config: VarsConfig):
+	print(config.executionOrder())
