From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nixos-vars: Implement config evaluation, including flake support
Date: Wed, 29 Jul 2026 18:51:16 +0000
Message-ID: <547171.patch.102c75ad27cc@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/102c75ad27cc5e58e63a2b2b5dcd02e4e4e07e3f
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/cli.py    |   1 -
 pkgs/by-name/ni/nixos-vars/src/config.py | 101 +++++++++++++++++++++++
 pkgs/by-name/ni/nixos-vars/src/eval.py   |  21 +++--
 3 files changed, 113 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/config.py

diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
index 35488941d668..936d462c9705 100644
--- a/pkgs/by-name/ni/nixos-vars/src/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/src/cli.py
@@ -2,7 +2,6 @@ import argparse
 import os
 import sys
 from pathlib import Path
-from typing import Optional
 from .error import VarsError
 from .eval import evaluate_config
 from .args import VarsArgs
diff --git a/pkgs/by-name/ni/nixos-vars/src/config.py b/pkgs/by-name/ni/nixos-vars/src/config.py
new file mode 100644
index 000000000000..c59cc441d708
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/config.py
@@ -0,0 +1,101 @@
+from dataclasses import dataclass
+from typing import Mapping, List, Any
+
+
+@dataclass
+class VarsPromptBackend:
+	script: str
+
+	def fromJSON(json: Any):
+		return VarsPromptBackend(json["script"])
+
+
+@dataclass
+class VarsPrompt:
+	description: str
+	backend: str
+	type: str  # There's probably a way to type this properly..
+
+	def fromJSON(json: Any):
+		return VarsPrompt(json["description"], json["backend"], json["type"])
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
+	def fromJSON(json: Any):
+		return VarsGeneratorBackend(
+			json["get"],
+			json["set"],
+			json["exists"],
+			json["delete"],
+			json["list"],
+			json["deploy"],
+			json["deployLocal"],
+		)
+
+
+@dataclass
+class VarsFile:
+	name: str
+	deploy: bool
+	secret: bool
+
+	def fromJSON(json: Any):
+		return VarsFile(json["name"], json["deploy"], json["secret"])
+
+
+@dataclass
+class VarsGenerator:
+	backend: str
+	script: str
+	dependencies: List[str]
+	prompts: List[str]
+	files: List[VarsFile]
+
+	def fromJSON(json: Any):
+		result = VarsGenerator(
+			json["backend"],
+			json["script"],
+			json["dependencies"],
+			json["prompts"],
+			[],
+		)
+
+		for file in json["files"].values():
+			result.files.append(VarsFile.fromJSON(file))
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
+	def fromJSON(json: Any):
+		result = VarsConfig({}, {}, {}, {})
+
+		for k, v in json["prompts"].items():
+			result.prompts[k] = VarsPrompt.fromJSON(v)
+
+		for k, v in json["promptBackends"].items():
+			result.promptBackends[k] = VarsPromptBackend.fromJSON(v)
+
+		for k, v in json["generators"].items():
+			result.generators[k] = VarsGenerator.fromJSON(v)
+
+		for k, v in json["generatorBackends"].items():
+			result.generatorBackends[k] = VarsGeneratorBackend.fromJSON(v)
+
+		return result
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
index 82aff7b582d9..6e7b2be632bd 100644
--- a/pkgs/by-name/ni/nixos-vars/src/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/eval.py
@@ -1,35 +1,38 @@
 import json
 import subprocess
 from pathlib import Path
-from typing import Optional, Any
+from typing import Any
 from .error import VarsError
 from .args import VarsArgs
+from .config import VarsConfig
 
 
 def evaluate_config(args: VarsArgs) -> None:
 	if args.file is None and args.flake is None:
 		raise VarsError("Neither --file nor --flake was specified")
-	if args.flake is not None:
-		raise VarsError("Flake support is not yet implemented")
 	jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
-	expr = f"""
+	if args.flake is not None:
+		expr = f"config: import {jsonify} {{ inherit config; }}"
+		# Currently passing --impure since `jsonify` is an absolute path...
+		evalCommand = [args.flake, "--impure", "--apply", expr]
+	else:
+		expr = f"""
 import {jsonify} {{
 	config = (import {args.file}){"" if args.attr is None else f".{args.attr}"};
-	pkgs = import {"<nixpkgs>" if args.nixpkgs is None else args.nixpkgs} {{}};
+	pkgsHost = import {"<nixpkgs>" if args.nixpkgs is None else args.nixpkgs} {{}};
 }}
 """
-
-	print(expr)
+		evalCommand = ["--impure", "-E", expr]
 
 	try:
 		result = subprocess.run(
-			["nix-instantiate", "--eval", "--json", "--strict", "-E", expr],
+			["nix", "eval", "--json", *evalCommand],
 			capture_output=True,
 			text=True,
 			check=True,
 		)
 		data: Any = json.loads(result.stdout)
-		print(data)
+		print(VarsConfig.fromJSON(data))
 	except subprocess.CalledProcessError as e:
 		raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
 	pass
