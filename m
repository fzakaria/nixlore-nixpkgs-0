From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos-vars: Add rudimentary deploy script support nixos-vars: nixos-vars: Still sort of WIP
Date: Wed, 29 Jul 2026 18:51:40 +0000
Message-ID: <547171.patch.0fcf4a20e90b@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/0fcf4a20e90b2eb9ae8ac2e7674153d7246d05cf
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/default.nix        |  2 +-
 pkgs/by-name/ni/nixos-vars/example/config.nix |  3 +-
 pkgs/by-name/ni/nixos-vars/nix-vars.nix       | 12 ++++++-
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py   |  4 +--
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    |  3 ++
 pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py | 17 ++++++++++
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 34 ++++++++++++++++---
 .../ni/nixos-vars/nix_vars/generate.py        |  8 +++--
 .../ni/nixos-vars/nix_vars/nix/module.nix     | 20 ++++++-----
 pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py |  0
 10 files changed, 82 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py

diff --git a/pkgs/by-name/ni/nixos-vars/default.nix b/pkgs/by-name/ni/nixos-vars/default.nix
index 93cfd3eb226e..4b97d5b14dd7 100644
--- a/pkgs/by-name/ni/nixos-vars/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/default.nix
@@ -2,4 +2,4 @@ let
   sources = import ./npins;
   pkgs = import sources.nixpkgs { };
 in
-pkgs.python3Packages.callPackage ./nix-vars.nix { }
+pkgs.python314Packages.callPackage ./nix-vars.nix { }
diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index 72b994648163..c6722eb7e93c 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -23,8 +23,7 @@ in
         echo ""
         echo -n "$text" > "$out"
       elif [[ "$1" == "multiline" ]]; then
-        read -srp "$2: " text
-        echo "$2" > "$out"
+        echo "<$2>" > "$out"
         $EDITOR "$out"
       else
         exit 1
diff --git a/pkgs/by-name/ni/nixos-vars/nix-vars.nix b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
index 001a68e9d6cc..83548f691051 100644
--- a/pkgs/by-name/ni/nixos-vars/nix-vars.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix-vars.nix
@@ -2,12 +2,17 @@
   lib,
   buildPythonApplication,
   setuptools,
+  makeWrapper,
+  bubblewrap,
 }:
 
 buildPythonApplication {
   name = "nix-vars";
   format = "pyproject";
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+    makeWrapper
+  ];
   src = lib.fileset.toSource {
     root = ./.;
     fileset = lib.fileset.unions [
@@ -15,4 +20,9 @@ buildPythonApplication {
       ./pyproject.toml
     ];
   };
+
+  postFixup = ''
+    wrapProgram $out/bin/nix-vars \
+      --prefix PATH : ${bubblewrap}/bin
+  '';
 }
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index 87673a20019b..54becf6cb1a5 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -13,7 +13,7 @@ class VarsArgs:
 	disable_sandbox: bool
 	dry_run: bool
 	yes: bool
-	generators: Optional[List[str]]
+	generators: List[str]
 	command: str  # gotta figure out how to type this properly
 	verbose: str
 
@@ -21,7 +21,7 @@ class VarsArgs:
 		# This one is only in the dict when the "generate" command is used.
 		# I wish we had proper sum types...
 		if "generators" not in d:
-			d["generators"] = None
+			d["generators"] = []
 
 		args = VarsArgs(**d)
 
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index 2d3de78a78a1..7662cf9506a1 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -6,6 +6,7 @@ from .eval import evaluate_config
 from .generate import generate_vars
 from .gc import collect_garbage
 from .args import VarsArgs
+from .deploy import deploy
 
 
 def common_args(parser: argparse.ArgumentParser):
@@ -116,6 +117,8 @@ def main() -> None:
 			generate_vars(args, config)
 		elif args.command == "collect-garbage":
 			collect_garbage(args, config)
+		elif args.command == "deploy":
+			deploy(args, config)
 		else:
 			raise VarsError(f"Command '{args.command}' is not implemented :(")
 	except VarsError as e:
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
new file mode 100644
index 000000000000..ff72aa27a45f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
@@ -0,0 +1,17 @@
+from .args import VarsArgs
+from .config import VarsConfig
+from .generate import generate_vars
+from .exec import deploy_secrets
+
+
+def deploy(args: VarsArgs, config: VarsConfig):
+	generate_vars(args, config)
+
+	print(
+		f"Running deploy scripts for {len(config.generatorBackends)} backends"
+	)
+
+	for backend in config.generatorBackends.values():
+		print(f"- '{backend.name}'")
+		if not args.dry_run:
+			deploy_secrets(args, config, backend)
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 128a7c70ae4e..4c6bd4cc76c9 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -1,3 +1,4 @@
+import os
 import subprocess
 import graphlib
 import functools
@@ -9,7 +10,6 @@ from .config import (
 	VarsGenerator,
 	VarsFile,
 	VarsPrompt,
-	VarsPromptBackend,
 )
 from .error import VarsError
 from .args import VarsArgs
@@ -65,12 +65,14 @@ def get_secret(
 	backend = config.generatorBackends[generator.backend]
 	binary = build_binary(backend.get)
 	try:
+		env = os.environ.copy()
+		env["out"] = out
 		subprocess.run(
 			[binary, generator.name, file.name],
 			capture_output=not args.verbose,
 			text=True,
 			check=True,
-			env={"out": out},
+			env=env,
 		)
 	except subprocess.CalledProcessError as e:
 		raise VarsError(
@@ -88,12 +90,14 @@ def set_secret(
 	backend = config.generatorBackends[generator.backend]
 	binary = build_binary(backend.set)
 	try:
+		env = os.environ.copy()
+		env["in"] = at
 		subprocess.run(
 			[binary, generator.name, file.name],
 			capture_output=not args.verbose,
 			text=True,
 			check=True,
-			env={"in": at},
+			env=env,
 		)
 	except subprocess.CalledProcessError as e:
 		raise VarsError(
@@ -178,16 +182,38 @@ def fixup_secret(
 		)
 
 
+def deploy_secrets(
+	args: VarsArgs,
+	config: VarsConfig,
+	backend: VarsGeneratorBackend,
+):
+	binary = build_binary(backend.deploy)
+	try:
+		subprocess.run(
+			[binary],
+			capture_output=not args.verbose,
+			text=True,
+			check=True,
+		)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error running deploy via the '{backend.name}' backend:\n{e.stderr}"
+		)
+
+
 def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
 	backend = config.promptBackends[prompt.backend]
 	binary = build_binary(backend.script)
 	try:
+		env = os.environ.copy()
+		env["out"] = out
 		subprocess.run(
 			[binary, prompt.type, prompt.description],
-			env={"out": out},
+			env=env,
 			check=True,
 		)
 	except subprocess.CalledProcessError as e:
+		print()
 		raise VarsError(
 			f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
 		)
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index fb6d5c913207..16606f8667db 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -16,7 +16,7 @@ from .error import VarsError
 
 
 def generate_vars(args: VarsArgs, config: VarsConfig):
-	order = rebuild_order(config, config, args.generators)
+	order = rebuild_order(args, config, args.generators)
 
 	for gen_name in args.generators:
 		if gen_name not in config.generators:
@@ -86,10 +86,14 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 						)
 
 			try:
+				env = os.environ.copy()
+				env["in"] = in_dir
+				env["out"] = out_dir
+
 				if args.disable_sandbox:
 					subprocess.run(
 						[binary],
-						env={"in": in_dir, "out": out_dir},
+						env=env,
 						capture_output=not args.verbose,
 						check=True,
 						text=True,
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index ef09843fb40c..8244a4388a09 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -76,18 +76,16 @@ let
         '';
 
         deploy = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script deploys the respective
-          secret to the target machine. Any additional information required by
-          the deploy script can be provided by the user through environment
-          variables.
+          Deploys every available file to the given machine. Any additional
+          information required by the deploy script can be provided by the user
+          through environment variables.
         '';
 
         deployLocal = nullableDelayedPackage ''
-          Given $1=gen_name and $2=file_name, the script deploys the respective
-          secret to the machine with system root mounted at $3=system_root.
-          This is useful for fresh installs from environments live live CDs,
-          where the target system is not yet up and running (even if
-          nixos-install has successfully completed).
+          Deploys every available file to the machine with system root mounted
+          at $1=system_root. This is useful for fresh installs from
+          environments live live CDs, where the target system is not yet up and
+          running (even if nixos-install has successfully completed).
         '';
       };
     }
@@ -110,6 +108,8 @@ let
             Whether the file should be deployed to the target machine. Disable
             this if the generated file is only used as an input to other
             generators.
+
+            This option is not currently used by the CLI.
           '';
           type = lib.types.bool;
           default = true;
@@ -120,6 +120,8 @@ let
             Whether the file should be treated as a secret. Backends might
             treat such files differently (e.g. they might choose not to encrypt
             them).
+
+            This option is not currently used by the CLI.
           '';
           type = lib.types.bool;
           default = true;
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py b/pkgs/by-name/ni/nixos-vars/nix_vars/prompt.py
deleted file mode 100644
index e69de29bb2d1..000000000000
