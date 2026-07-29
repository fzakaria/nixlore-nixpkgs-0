From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] nixos-vars: Make variable casing consistent
Date: Wed, 29 Jul 2026 18:51:21 +0000
Message-ID: <547171.patch.e146655b0466@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/e146655b0466867d1fd6e9e51567cb6f90ccc140
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/config.py   | 24 +++++++++++-----------
 pkgs/by-name/ni/nixos-vars/src/eval.py     |  2 +-
 pkgs/by-name/ni/nixos-vars/src/generate.py |  2 +-
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/config.py b/pkgs/by-name/ni/nixos-vars/src/config.py
index a129a0611796..aef2bcb57812 100644
--- a/pkgs/by-name/ni/nixos-vars/src/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/config.py
@@ -8,7 +8,7 @@ from .error import VarsError
 class VarsPromptBackend:
 	script: str
 
-	def fromJSON(json: Any) -> Self:
+	def from_jsom(json: Any) -> Self:
 		return VarsPromptBackend(json["script"])
 
 
@@ -18,7 +18,7 @@ class VarsPrompt:
 	backend: str
 	type: str  # There's probably a way to type this properly..
 
-	def fromJSON(json: Any) -> Self:
+	def from_jsom(json: Any) -> Self:
 		return VarsPrompt(json["description"], json["backend"], json["type"])
 
 
@@ -32,7 +32,7 @@ class VarsGeneratorBackend:
 	deploy: str
 	deployLocal: str
 
-	def fromJSON(json: Any) -> Self:
+	def from_jsom(json: Any) -> Self:
 		return VarsGeneratorBackend(
 			json["get"],
 			json["set"],
@@ -50,7 +50,7 @@ class VarsFile:
 	deploy: bool
 	secret: bool
 
-	def fromJSON(json: Any) -> Self:
+	def from_jsom(json: Any) -> Self:
 		return VarsFile(json["name"], json["deploy"], json["secret"])
 
 
@@ -62,7 +62,7 @@ class VarsGenerator:
 	prompts: List[str]
 	files: List[VarsFile]
 
-	def fromJSON(json: Any) -> Self:
+	def from_jsom(json: Any) -> Self:
 		result = VarsGenerator(
 			json["backend"],
 			json["script"],
@@ -72,7 +72,7 @@ class VarsGenerator:
 		)
 
 		for file in json["files"].values():
-			result.files.append(VarsFile.fromJSON(file))
+			result.files.append(VarsFile.from_jsom(file))
 
 		return result
 
@@ -85,20 +85,20 @@ class VarsConfig:
 	generators: Mapping[str, VarsGenerator]
 	generatorBackends: Mapping[str, VarsGeneratorBackend]
 
-	def fromJSON(json: Any) -> Self:
+	def from_jsom(json: Any) -> Self:
 		result = VarsConfig({}, {}, {}, {})
 
 		for k, v in json["prompts"].items():
-			result.prompts[k] = VarsPrompt.fromJSON(v)
+			result.prompts[k] = VarsPrompt.from_jsom(v)
 
 		for k, v in json["promptBackends"].items():
-			result.promptBackends[k] = VarsPromptBackend.fromJSON(v)
+			result.promptBackends[k] = VarsPromptBackend.from_jsom(v)
 
 		for k, v in json["generators"].items():
-			result.generators[k] = VarsGenerator.fromJSON(v)
+			result.generators[k] = VarsGenerator.from_jsom(v)
 
 		for k, v in json["generatorBackends"].items():
-			result.generatorBackends[k] = VarsGeneratorBackend.fromJSON(v)
+			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(v)
 
 		missingPrompts: Set[str] = set()
 		promptNames = set(result.prompts.keys())
@@ -124,7 +124,7 @@ class VarsConfig:
 
 		return result
 
-	def executionOrder(self) -> List[str]:
+	def execution_order(self) -> List[str]:
 		ts = TopologicalSorter()
 
 		for name, gen in self.generators.items():
diff --git a/pkgs/by-name/ni/nixos-vars/src/eval.py b/pkgs/by-name/ni/nixos-vars/src/eval.py
index 7d11cce3ccac..d135e7013a78 100644
--- a/pkgs/by-name/ni/nixos-vars/src/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/eval.py
@@ -10,7 +10,7 @@ jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
 
 
 def evaluate_config(args: VarsArgs) -> VarsConfig:
-	return VarsConfig.fromJSON(evaluate_config_raw(args))
+	return VarsConfig.from_jsom(evaluate_config_raw(args))
 
 
 def evaluate_config_raw(args: VarsArgs) -> Any:
diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
index fabf687361e5..1888a521be9c 100644
--- a/pkgs/by-name/ni/nixos-vars/src/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/src/generate.py
@@ -3,4 +3,4 @@ from .config import VarsConfig
 
 
 def generate_vars(args: VarsArgs, config: VarsConfig):
-	print(config.executionOrder())
+	print(config.execution_order())
