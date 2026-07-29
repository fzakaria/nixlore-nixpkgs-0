From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] nixos-vars: Implement prompts
Date: Wed, 29 Jul 2026 18:51:38 +0000
Message-ID: <547171.patch.75f123d95a59@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/75f123d95a5993fe4afcb2bc972f8a1c26b7c5e2
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix | 48 ++++++++----
 pkgs/by-name/ni/nixos-vars/nix_vars/config.py | 13 ++--
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 24 +++++-
 .../ni/nixos-vars/nix_vars/generate.py        | 52 +++++++++++--
 .../ni/nixos-vars/nix_vars/nix/module.nix     | 73 ++++++++++---------
 pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py |  0
 6 files changed, 151 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index c21bdf5e46b1..72b994648163 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -1,7 +1,7 @@
 let
   noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
   root = "/tmp/vars-demo";
-  mkBackendScript =
+  mkScript =
     name: text: pkgs:
     pkgs.lib.getExe (
       pkgs.writeShellApplication {
@@ -12,24 +12,43 @@ let
 in
 {
   vars = {
+    defaultPromptBackend = "example";
+    promptBackends.example.script = mkScript "prompt" ''
+      out=''${out:?} # Make shellcheck happy
+      if [[ "$1" == "line" ]]; then
+        read -rp "$2: " text
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "hidden" ]]; then
+        read -srp "$2: " text
+        echo ""
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "multiline" ]]; then
+        read -srp "$2: " text
+        echo "$2" > "$out"
+        $EDITOR "$out"
+      else
+        exit 1
+      fi
+    '';
+
     defaultGeneratorBackend = "example";
     generatorBackends.example = {
-      get = mkBackendScript "get" ''
+      get = mkScript "get" ''
         out=''${out:?} # Make shellcheck happy
         cat ${root}/generators/"$1"/files/"$2" > "$out"
       '';
-      set = mkBackendScript "set" ''
+      set = mkScript "set" ''
         in=''${in:?} # Make shellcheck happy
         mkdir -p ${root}/generators/"$1"/files/
         cat "$in" > ${root}/generators/"$1"/files/"$2"
       '';
-      exists = mkBackendScript "exists" ''
+      exists = mkScript "exists" ''
         if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
           exit 42
         fi
       '';
 
-      delete = mkBackendScript "delete" ''
+      delete = mkScript "delete" ''
         rm -rf ${root}/generators/"$1"/files/"$2"
       '';
 
@@ -45,20 +64,23 @@ in
                       print(f"{generator.name} {file.name}")
         '';
 
-      fixup = mkBackendScript "fixup" ''
-        echo "Nothing to fix..."
-      '';
+      fixup = mkScript "fixup" "";
 
       deploy = noop;
     };
 
+    prompts.example.description = "Your name";
+    prompts.example.type = "multiline";
+
     generators.example = {
+      prompts = [ "example" ];
       files.example = { };
-      script =
-        pkgs:
-        pkgs.writeShellScript "gen-example" ''
-          echo "Hewwo!" > $out/example
-        '';
+      script = mkScript "gen-example" ''
+        # Make shellcheck happy
+        out=''${out:?}         
+        prompts=''${prompts:?}
+        echo "Hewwo $(cat "$prompts/example")!" > "$out/example"
+      '';
     };
 
     generators.derived = {
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
index 4f8ad73577b4..5bc68810079e 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
@@ -5,20 +5,23 @@ from .error import VarsError
 
 @dataclass
 class VarsPromptBackend:
+	name: str
 	script: str
 
-	def from_jsom(json: Any) -> Self:
-		return VarsPromptBackend(script=json["script"])
+	def from_jsom(name: str, json: Any) -> Self:
+		return VarsPromptBackend(name=name, script=json["script"])
 
 
 @dataclass
 class VarsPrompt:
+	name: str
 	description: str
 	backend: str
 	type: str  # There's probably a way to type this properly..
 
-	def from_jsom(json: Any) -> Self:
+	def from_jsom(name: str, json: Any) -> Self:
 		return VarsPrompt(
+			name=name,
 			description=json["description"],
 			backend=json["backend"],
 			type=json["type"],
@@ -98,10 +101,10 @@ class VarsConfig:
 		result = VarsConfig({}, {}, {}, {})
 
 		for k, v in json["prompts"].items():
-			result.prompts[k] = VarsPrompt.from_jsom(v)
+			result.prompts[k] = VarsPrompt.from_jsom(k, v)
 
 		for k, v in json["promptBackends"].items():
-			result.promptBackends[k] = VarsPromptBackend.from_jsom(v)
+			result.promptBackends[k] = VarsPromptBackend.from_jsom(k, v)
 
 		for k, v in json["generators"].items():
 			result.generators[k] = VarsGenerator.from_jsom(k, v)
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 0ec9a1b0de70..128a7c70ae4e 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -3,7 +3,14 @@ import graphlib
 import functools
 from typing import List, Set
 from pathlib import Path
-from .config import VarsConfig, VarsGeneratorBackend, VarsGenerator, VarsFile
+from .config import (
+	VarsConfig,
+	VarsGeneratorBackend,
+	VarsGenerator,
+	VarsFile,
+	VarsPrompt,
+	VarsPromptBackend,
+)
 from .error import VarsError
 from .args import VarsArgs
 
@@ -171,6 +178,21 @@ def fixup_secret(
 		)
 
 
+def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
+	backend = config.promptBackends[prompt.backend]
+	binary = build_binary(backend.script)
+	try:
+		subprocess.run(
+			[binary, prompt.type, prompt.description],
+			env={"out": out},
+			check=True,
+		)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
+		)
+
+
 def execution_order(config: VarsConfig) -> List[str]:
 	ts = graphlib.TopologicalSorter()
 
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index 885138177965..fb6d5c913207 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -4,7 +4,14 @@ import subprocess
 from pathlib import Path
 from .args import VarsArgs
 from .config import VarsConfig
-from .exec import rebuild_order, build_binary, get_secret, set_secret, fixup_all
+from .exec import (
+	rebuild_order,
+	build_binary,
+	get_secret,
+	set_secret,
+	fixup_all,
+	run_prompt,
+)
 from .error import VarsError
 
 
@@ -19,12 +26,38 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 	# single temporary directory is not a concern.
 	with tempfile.TemporaryDirectory() as temp:
 		temp = Path(temp)
+
+		print("Evaluating prompts")
+
+		prompt_dir = temp / "prompts"
+		os.makedirs(prompt_dir)
+
+		for prompt in config.prompts.values():
+			required_by = []
+			for gen_name in order:
+				generator = config.generators[gen_name]
+				if prompt.name in generator.prompts:
+					required_by.append(gen_name)
+
+			if required_by:
+				requirements = ", ".join(f"'{r}'" for r in required_by)
+				print(f"- '{prompt.name}' (required by {requirements})")
+
+				if not args.dry_run:
+					run_prompt(config, prompt, prompt_dir / prompt.name)
+			else:
+				print(f"- Skipping '{prompt.name}'")
+
 		for entry in order:
-			in_dir = temp / entry / "in"
-			out_dir = temp / entry / "out"
+			in_dir = temp / "generators" / entry / "in"
 			os.makedirs(in_dir)
+
+			out_dir = temp / "generators" / entry / "out"
 			os.makedirs(out_dir)
 
+			prompt_in_dir = temp / "generators" / entry / "prompts"
+			os.makedirs(prompt_in_dir)
+
 			generator = config.generators[entry]
 			binary = build_binary(generator.script)
 
@@ -32,6 +65,9 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 			if args.dry_run:
 				continue
 
+			for name in generator.prompts:
+				(prompt_dir / name).copy(prompt_in_dir / name)
+
 			for dep_name in generator.dependencies:
 				dep = config.generators[dep_name]
 				os.makedirs(in_dir / dep_name)
@@ -64,11 +100,14 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 							"bwrap",
 							"--unshare-all",
 							"--ro-bind",
+							"/nix/store",
+							"/nix/store",
+							"--ro-bind",
 							in_dir,
 							in_dir,
 							"--ro-bind",
-							"/nix/store",
-							"/nix/store",
+							prompt_in_dir,
+							prompt_in_dir,
 							"--bind",
 							out_dir,
 							out_dir,
@@ -79,6 +118,9 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 							"--setenv",
 							"out",
 							out_dir,
+							"--setenv",
+							"prompts",
+							prompt_in_dir,
 							binary,
 						],
 						capture_output=not args.verbose,
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index 067d8ab0bb34..ef09843fb40c 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -211,43 +211,45 @@ let
   promptModule = lib.types.submodule (
     { name, ... }:
     {
-      name = lib.mkOption {
-        description = "The name of the backend.";
-        type = lib.types.str;
-        readOnly = true;
-        default = name;
-      };
+      options = {
+        name = lib.mkOption {
+          description = "The name of the backend.";
+          type = lib.types.str;
+          readOnly = true;
+          default = name;
+        };
 
-      description = lib.mkOption {
-        description = ''
-          The description of the prompted value
-        '';
-        type = lib.types.str;
-        default = name;
-        defaultText = "Name of the prompt";
-        example = "SSH private key";
-      };
+        description = lib.mkOption {
+          description = ''
+            The description of the prompted value
+          '';
+          type = lib.types.str;
+          default = name;
+          defaultText = "Name of the prompt";
+          example = "SSH private key";
+        };
 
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
+        type = lib.mkOption {
+          description = ''
+            The input type of the prompt.
+            The following types are available:
+              - hidden: A hidden text (e.g. password)
+              - line: A single line of text
+              - multiline: A multiline text
+          '';
+          type = lib.types.enum [
+            "hidden"
+            "line"
+            "multiline"
+          ];
+          default = "line";
+        };
 
-      backend = lib.mkOption {
-        type = safeName;
-        description = "The backend responsible for handling this prompt.";
-        default = cfg.defaultPromptBackend;
+        backend = lib.mkOption {
+          type = safeName;
+          description = "The backend responsible for handling this prompt.";
+          default = cfg.defaultPromptBackend;
+        };
       };
     }
   );
@@ -290,7 +292,8 @@ in
 
     prompts = lib.mkOption {
       description = ''
-        TODO
+        A set of prompts the user can use to provide manual input to the
+        generator backends.
       '';
       default = { };
       type = lib.types.attrsOf promptModule;
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py b/pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py
new file mode 100644
index 000000000000..e69de29bb2d1
