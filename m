From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nixos-vars: Implement garbage collection
Date: Wed, 29 Jul 2026 18:51:29 +0000
Message-ID: <547171.patch.d7a94e0cf5e0@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/d7a94e0cf5e00148a6de8dd7f0a7255005982f9f
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix | 21 +++++-
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    |  4 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/config.py | 14 ++--
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 67 +++++++++++++++++--
 pkgs/by-name/ni/nixos-vars/nix_vars/gc.py     | 36 ++++++++++
 .../ni/nixos-vars/nix_vars/generate.py        |  8 ++-
 .../ni/nixos-vars/nix_vars/nix/module.nix     |  2 +-
 7 files changed, 132 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/gc.py

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index 51934280c8c8..b067cf931613 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -15,9 +15,11 @@ in
     defaultGeneratorBackend = "example";
     generatorBackends.example = {
       get = mkBackendScript "get" ''
-        cat ${root}/generators/"$1"/files/"$2" > $out
+        out=''${out:?} # Make shellcheck happy
+        cat ${root}/generators/"$1"/files/"$2" > "$out"
       '';
       set = mkBackendScript "set" ''
+        in=''${in:?} # Make shellcheck happy
         mkdir -p ${root}/generators/"$1"/files/
         cat "$in" > ${root}/generators/"$1"/files/"$2"
       '';
@@ -26,6 +28,23 @@ in
           exit 42
         fi
       '';
+
+      delete = mkBackendScript "delete" ''
+        rm -rf ${root}/generators/"$1"/files/"$2"
+      '';
+
+      # This example showcases that scripts can be written in any language
+      list =
+        pkgs:
+        pkgs.writers.writePython3 "list" { } ''
+          from pathlib import Path
+          base = Path("${root}/generators")
+          if base.exists():
+              for generator in base.iterdir():
+                  for file in (generator / "files").iterdir():
+                      print(f"{generator.name} {file.name}")
+        '';
+
       deploy = noop;
       fixup = noop; # This one's optional, but I wanted to make sure that works
     };
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index 708234bf4fd7..17fc73fb3235 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -4,6 +4,7 @@ from pathlib import Path
 from .error import VarsError
 from .eval import evaluate_config
 from .generate import generate_vars
+from .gc import collect_garbage
 from .args import VarsArgs
 
 
@@ -71,7 +72,6 @@ def main() -> None:
 
 	args = parser.parse_args()
 	args = VarsArgs(**vars(args))
-	print(args)
 
 	try:
 		config = evaluate_config(args)
@@ -79,6 +79,8 @@ def main() -> None:
 			print(config)
 		elif args.command == "generate":
 			generate_vars(args, config)
+		elif args.command == "collect-garbage":
+			collect_garbage(args, config)
 		else:
 			raise VarsError(f"Command '{args.command}' is not implemented :(")
 	except VarsError as e:
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
index ebd5efe1ff47..1bf4a7dcbd97 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
@@ -55,10 +55,8 @@ class VarsFile:
 	deploy: bool
 	secret: bool
 
-	def from_jsom(json: Any) -> Self:
-		return VarsFile(
-			name=json["name"], deploy=json["deploy"], secret=json["secret"]
-		)
+	def from_jsom(name: str, json: Any) -> Self:
+		return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
 
 
 @dataclass
@@ -68,7 +66,7 @@ class VarsGenerator:
 	script: str
 	dependencies: List[str]
 	prompts: List[str]
-	files: List[VarsFile]
+	files: Mapping[str, VarsFile]
 
 	def from_jsom(name: str, json: Any) -> Self:
 		result = VarsGenerator(
@@ -77,11 +75,11 @@ class VarsGenerator:
 			script=json["script"],
 			dependencies=json["dependencies"],
 			prompts=json["prompts"],
-			files=[],
+			files={},
 		)
 
-		for file in json["files"].values():
-			result.files.append(VarsFile.from_jsom(file))
+		for k, v in json["files"].items():
+			result.files[k] = VarsFile.from_jsom(k, v)
 
 		return result
 
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index df50917b35df..3bd73b75ae11 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -1,7 +1,7 @@
 import subprocess
 import graphlib
 import functools
-from typing import List
+from typing import List, Set
 from pathlib import Path
 from .config import VarsConfig, VarsGeneratorBackend, VarsGenerator, VarsFile
 from .error import VarsError
@@ -19,7 +19,7 @@ def build_binary(path: Path) -> Path:
 
 		return result.stdout.strip()
 	except subprocess.CalledProcessError as e:
-		raise VarsError(f"Error building {path}:\n{e.stderr}")
+		raise VarsError(f"Error building '{path}':\n{e.stderr}")
 
 
 def file_exists(
@@ -40,7 +40,7 @@ def file_exists(
 		return True
 	except subprocess.CalledProcessError as e:
 		raise VarsError(
-			f"Error running the {backend.name}/exists script for {generator.name}/{file.name} [Exit code: {e.returncode}]:\n{e.stderr}"
+			f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
 		)
 
 
@@ -59,7 +59,7 @@ def get_secret(
 		)
 	except subprocess.CalledProcessError as e:
 		raise VarsError(
-			f"Error getting secret {generator.name}/{file.name} via the {backend.name} backend:\n{e.stderr}"
+			f"Error getting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
 		)
 
 
@@ -78,7 +78,62 @@ def set_secret(
 		)
 	except subprocess.CalledProcessError as e:
 		raise VarsError(
-			f"Error setting secret {generator.name}/{file.name} via the {backend.name} backend:\n{e.stderr}"
+			f"Error setting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+		)
+
+
+# NOTE: we take strings here instead of proper VarsBackend/VarsFile object since
+# the secrets to be deleted might no longer exist in the configuration (e.g.
+# while garbage collecting).
+def delete_secret(
+	config: VarsConfig,
+	backend: VarsGeneratorBackend,
+	gen_name: str,
+	file_name: str,
+):
+	binary = build_binary(backend.delete)
+	try:
+		subprocess.run(
+			[binary, gen_name, file_name],
+			capture_output=True,
+			text=True,
+			check=True,
+		)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error deleting secret '{gen_name}/{file_name}' via the '{backend.name}' backend:\n{e.stderr}"
+		)
+
+
+def list_secrets(
+	config: VarsConfig, backend: VarsGeneratorBackend
+) -> Set[tuple[str, str]]:
+	binary = build_binary(backend.list)
+	try:
+		pairs = set()
+		result = subprocess.run(
+			[binary],
+			capture_output=True,
+			text=True,
+			check=True,
+		)
+
+		for line in result.stdout.strip().split("\n"):
+			if not line:
+				continue
+
+			parts = line.strip().split()
+			if len(parts) == 2:
+				pairs.add((parts[0], parts[1]))
+			else:
+				raise VarsError(
+					f"Malformed output for list script in backend '{backend.name}': {line}"
+				)
+
+		return pairs
+	except subprocess.CalledProcessError as e:
+		raise VarsError(
+			f"Error listing secrets for the '{backend.name}' backend:\n{e.stderr}"
 		)
 
 
@@ -109,7 +164,7 @@ def rebuild_order(config: VarsConfig) -> List[str]:
 				order.append(item)
 				break
 		else:
-			for file in generator.files:
+			for file in generator.files.values():
 				backend = config.generatorBackends[generator.backend]
 				if not file_exists(backend, generator, file):
 					print(f"- '{item}' (file '{file.name}' is missing)")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py b/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py
new file mode 100644
index 000000000000..7a5ede295014
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/gc.py
@@ -0,0 +1,36 @@
+from .args import VarsArgs
+from .config import VarsConfig
+from .exec import list_secrets, delete_secret
+
+
+def collect_garbage(args: VarsArgs, config: VarsConfig):
+	count = 0
+	for backend in config.generatorBackends.values():
+		if not backend.list or not backend.delete:
+			print(
+				f"Skipping '{backend.name}': missing 'list' or 'delete' script"
+			)
+
+			continue
+
+		secrets = list_secrets(config, backend)
+		specified = set()
+		for generator in config.generators.values():
+			for file in generator.files.values():
+				specified.add((generator.name, file.name))
+
+		unspecified = secrets - specified
+		if not unspecified:
+			print(f"Skipping '{backend.name}': nothing to collect")
+			continue
+
+		count += 1
+		print(f"Backend '{backend.name}':")
+		for gen_name, file_name in sorted(unspecified):
+			if args.dry_run:
+				print(f"- Would delete '{gen_name}/{file_name}'")
+			else:
+				print(f"- Deleting '{gen_name}/{file_name}'")
+				delete_secret(file, backend, gen_name, file_name)
+
+	print(f"Successfully garbage collected {count} backend(s).")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index c7327ec1483e..fda25e565f44 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -24,14 +24,14 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 			generator = config.generators[entry]
 			binary = build_binary(generator.script)
 
+			print(f"Generating '{entry}'")
 			if args.dry_run:
-				print(f"Generating '{entry}'")
 				continue
 
 			for dep_name in generator.dependencies:
 				dep = config.generators[dep_name]
 				os.makedirs(in_dir / dep_name)
-				for file in dep.files:
+				for file in dep.files.values():
 					try:
 						get_secret(
 							config, dep, file, in_dir / dep_name / file.name
@@ -52,10 +52,12 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 			except subprocess.CalledProcessError as e:
 				raise VarsError(f"Error generating '{entry}': {e.stderr}")
 
-			for file in generator.files:
+			for file in generator.files.values():
 				try:
 					set_secret(config, generator, file, out_dir / file.name)
 				except subprocess.CalledProcessError as e:
 					raise VarsError(
 						f"Error setting '{entry}/{file.name}': {e.stderr}"
 					)
+
+	print(f"Successfully (re)run {len(order)} generator(s).")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index 03cc2f18acda..989c644a7da2 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -15,7 +15,7 @@ let
     description:
     lib.mkOption {
       inherit description;
-      type = lib.types.nullOr (lib.types.functionTo lib.types.package);
+      type = lib.types.nullOr (lib.types.functionTo lib.types.pathInStore);
       example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
       default = null;
     };
