From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] nixos-vars: Implement rebuild order computation & checking whether files exist according to the backend
Date: Wed, 29 Jul 2026 18:51:22 +0000
Message-ID: <547171.patch.1f699cf92d80@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/1f699cf92d80ec9f11d33c8309c4025804070105
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix | 18 +++-
 pkgs/by-name/ni/nixos-vars/src/config.py      | 95 +++++++++++--------
 pkgs/by-name/ni/nixos-vars/src/exec.py        | 71 ++++++++++++++
 pkgs/by-name/ni/nixos-vars/src/generate.py    | 12 ++-
 4 files changed, 155 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/exec.py

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index cc5782e83164..2be392f2658d 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -7,9 +7,15 @@ in
     generatorBackends.example = {
       get = noop;
       set = noop;
-      exists = noop;
       deploy = noop;
       fixup = noop; # This one's optional, but I wanted to make sure that works
+      exists =
+        pkgs:
+        pkgs.writeShellScript "exists" ''
+          if [[ ! -f ./generators/$1/files/$2 ]]; then 
+            exit 1
+          fi
+        '';
     };
 
     generators.example = {
@@ -20,5 +26,15 @@ in
           echo "Hewwo!" > $out/example
         '';
     };
+
+    generators.derived = {
+      dependencies = [ "example" ];
+      files.derived = { };
+      script =
+        pkgs:
+        pkgs.writeShellScript "gen-derived" ''
+          cp $in/example $out/derived
+        '';
+    };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/config.py b/pkgs/by-name/ni/nixos-vars/src/config.py
index aef2bcb57812..9c5cd6b22e2e 100644
--- a/pkgs/by-name/ni/nixos-vars/src/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/config.py
@@ -1,6 +1,5 @@
 from dataclasses import dataclass
 from typing import Mapping, List, Any, Set, Self
-from graphlib import TopologicalSorter
 from .error import VarsError
 
 
@@ -9,7 +8,7 @@ class VarsPromptBackend:
 	script: str
 
 	def from_jsom(json: Any) -> Self:
-		return VarsPromptBackend(json["script"])
+		return VarsPromptBackend(script=json["script"])
 
 
 @dataclass
@@ -19,7 +18,11 @@ class VarsPrompt:
 	type: str  # There's probably a way to type this properly..
 
 	def from_jsom(json: Any) -> Self:
-		return VarsPrompt(json["description"], json["backend"], json["type"])
+		return VarsPrompt(
+			description=json["description"],
+			backend=json["backend"],
+			type=json["type"],
+		)
 
 
 @dataclass
@@ -34,13 +37,13 @@ class VarsGeneratorBackend:
 
 	def from_jsom(json: Any) -> Self:
 		return VarsGeneratorBackend(
-			json["get"],
-			json["set"],
-			json["exists"],
-			json["delete"],
-			json["list"],
-			json["deploy"],
-			json["deployLocal"],
+			get=json["get"],
+			set=json["set"],
+			exists=json["exists"],
+			delete=json["delete"],
+			list=json["list"],
+			deploy=json["deploy"],
+			deployLocal=json["deployLocal"],
 		)
 
 
@@ -51,24 +54,28 @@ class VarsFile:
 	secret: bool
 
 	def from_jsom(json: Any) -> Self:
-		return VarsFile(json["name"], json["deploy"], json["secret"])
+		return VarsFile(
+			name=json["name"], deploy=json["deploy"], secret=json["secret"]
+		)
 
 
 @dataclass
 class VarsGenerator:
+	name: str
 	backend: str
 	script: str
 	dependencies: List[str]
 	prompts: List[str]
 	files: List[VarsFile]
 
-	def from_jsom(json: Any) -> Self:
+	def from_jsom(name: str, json: Any) -> Self:
 		result = VarsGenerator(
-			json["backend"],
-			json["script"],
-			json["dependencies"],
-			json["prompts"],
-			[],
+			name=name,
+			backend=json["backend"],
+			script=json["script"],
+			dependencies=json["dependencies"],
+			prompts=json["prompts"],
+			files=[],
 		)
 
 		for file in json["files"].values():
@@ -95,42 +102,52 @@ class VarsConfig:
 			result.promptBackends[k] = VarsPromptBackend.from_jsom(v)
 
 		for k, v in json["generators"].items():
-			result.generators[k] = VarsGenerator.from_jsom(v)
+			result.generators[k] = VarsGenerator.from_jsom(k, v)
 
 		for k, v in json["generatorBackends"].items():
 			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(v)
 
-		missingPrompts: Set[str] = set()
-		promptNames = set(result.prompts.keys())
-
-		missingDependencies: Set[str] = set()
-		dependencyNames = set(result.generators.keys())
+		referencedPrompts: Set[str] = set()
+		referencedGenerators: Set[str] = set()
+		referencedGeneratorBackends: Set[str] = set()
+		referencedPromptBackends: Set[str] = set()
 
 		for name, gen in result.generators.items():
-			missingDependencies.update(set(gen.dependencies) - dependencyNames)
-			missingPrompts.update(set(gen.prompts) - promptNames)
+			referencedGenerators.update(gen.dependencies)
+			referencedPrompts.update(gen.prompts)
+			referencedGeneratorBackends.add(gen.backend)
+
+		for name, prompt in result.prompts.items():
+			referencedPromptBackends.add(prompt.backend)
 
-		if missingPrompts:
+		if missingPromptBackends := referencedPromptBackends - set(
+			result.promptBackends.keys()
+		):
+			missingList = ", ".join(sorted(missingPromptBackends))
+			raise VarsError(
+				f"The following prompt backends are referenced but not defined: {missingList}"
+			)
+
+		if missingPrompts := referencedPrompts - set(result.prompts.keys()):
 			missingList = ", ".join(sorted(missingPrompts))
 			raise VarsError(
 				f"The following prompts are referenced but not defined: {missingList}"
 			)
 
-		if missingDependencies:
-			missingList = ", ".join(sorted(missingDependencies))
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
 			raise VarsError(
 				f"The following generators are referenced but not defined: {missingList}"
 			)
 
 		return result
-
-	def execution_order(self) -> List[str]:
-		ts = TopologicalSorter()
-
-		for name, gen in self.generators.items():
-			ts.add(name, *gen.dependencies)
-
-		try:
-			return list(ts.static_order())
-		except Exception as e:
-			raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/exec.py b/pkgs/by-name/ni/nixos-vars/src/exec.py
new file mode 100644
index 000000000000..c29536cbef76
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/exec.py
@@ -0,0 +1,71 @@
+import subprocess
+import graphlib
+from typing import List
+from pathlib import Path
+from .config import VarsConfig, VarsGeneratorBackend, VarsGenerator, VarsFile
+from .error import VarsError
+
+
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
+				print(f"- '{item}' (dependency '{dep}' changed)")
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
diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
index 1888a521be9c..19fbd7cc8657 100644
--- a/pkgs/by-name/ni/nixos-vars/src/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/src/generate.py
@@ -1,6 +1,16 @@
 from .args import VarsArgs
 from .config import VarsConfig
+from .exec import rebuild_order
 
 
 def generate_vars(args: VarsArgs, config: VarsConfig):
-	print(config.execution_order())
+	ro = rebuild_order(config)
+
+	# print("Rebuild order:")
+	# for name in ro:
+	# 	print(f"- {name}")
+	#
+	# 	# generator = config.generators[name]
+	# 	# if not generator_needs_run(var, backend, rebuilt):
+	# 	# 	print("  -> Skipping (already exists)")
+	# 	# 	continue
