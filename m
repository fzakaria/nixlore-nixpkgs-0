From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] nixos-vars: Implement generation logic for secrets
Date: Wed, 29 Jul 2026 18:51:23 +0000
Message-ID: <547171.patch.1e910dd7c3c7@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/1e910dd7c3c71104f258a59e35771b6e9ebea452
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix | 23 ++++++--
 pkgs/by-name/ni/nixos-vars/src/exec.py        | 30 ++++++++++
 pkgs/by-name/ni/nixos-vars/src/generate.py    | 56 +++++++++++++++----
 3 files changed, 92 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index 2be392f2658d..8a9ead94db7d 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -1,21 +1,31 @@
 let
   noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
+  root = "/tmp/vars-demo";
 in
 {
   vars = {
     defaultGeneratorBackend = "example";
     generatorBackends.example = {
-      get = noop;
-      set = noop;
-      deploy = noop;
-      fixup = noop; # This one's optional, but I wanted to make sure that works
+      get =
+        pkgs:
+        pkgs.writeShellScript "get" ''
+          ${pkgs.coreutils}/bin/cat ${root}/generators/"$1"/files/"$2" > $out
+        '';
+      set =
+        pkgs:
+        pkgs.writeShellScript "set" ''
+          ${pkgs.coreutils}/bin/mkdir -p ${root}/generators/"$1"/files/
+          ${pkgs.coreutils}/bin/cat "$in" > ${root}/generators/"$1"/files/"$2"
+        '';
       exists =
         pkgs:
         pkgs.writeShellScript "exists" ''
-          if [[ ! -f ./generators/$1/files/$2 ]]; then 
+          if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
             exit 1
           fi
         '';
+      deploy = noop;
+      fixup = noop; # This one's optional, but I wanted to make sure that works
     };
 
     generators.example = {
@@ -33,7 +43,8 @@ in
       script =
         pkgs:
         pkgs.writeShellScript "gen-derived" ''
-          cp $in/example $out/derived
+          ${pkgs.coreutils}/bin/cat $in/example/example \
+            | ${pkgs.lib.getExe pkgs.cowsay} > $out/derived
         '';
     };
   };
diff --git a/pkgs/by-name/ni/nixos-vars/src/exec.py b/pkgs/by-name/ni/nixos-vars/src/exec.py
index c29536cbef76..07a44b492cd7 100644
--- a/pkgs/by-name/ni/nixos-vars/src/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/exec.py
@@ -1,11 +1,13 @@
 import subprocess
 import graphlib
+import functools
 from typing import List
 from pathlib import Path
 from .config import VarsConfig, VarsGeneratorBackend, VarsGenerator, VarsFile
 from .error import VarsError
 
 
+@functools.cache
 def build_binary(path: Path) -> Path:
 	try:
 		result = subprocess.run(
@@ -32,6 +34,34 @@ def file_exists(
 	return result.returncode == 0
 
 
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
 def execution_order(config: VarsConfig) -> List[str]:
 	ts = graphlib.TopologicalSorter()
 
diff --git a/pkgs/by-name/ni/nixos-vars/src/generate.py b/pkgs/by-name/ni/nixos-vars/src/generate.py
index 19fbd7cc8657..87d0f8225796 100644
--- a/pkgs/by-name/ni/nixos-vars/src/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/src/generate.py
@@ -1,16 +1,50 @@
+import os
+import tempfile
+import subprocess
+from pathlib import Path
 from .args import VarsArgs
 from .config import VarsConfig
-from .exec import rebuild_order
+from .exec import rebuild_order, build_binary, get_secret, set_secret
+from .error import VarsError
 
 
 def generate_vars(args: VarsArgs, config: VarsConfig):
-	ro = rebuild_order(config)
-
-	# print("Rebuild order:")
-	# for name in ro:
-	# 	print(f"- {name}")
-	#
-	# 	# generator = config.generators[name]
-	# 	# if not generator_needs_run(var, backend, rebuilt):
-	# 	# 	print("  -> Skipping (already exists)")
-	# 	# 	continue
+	order = rebuild_order(config)
+
+	try:
+		# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
+		# single temporary directory is not a concern.
+		with tempfile.TemporaryDirectory() as temp:
+			temp = Path(temp)
+			for entry in order:
+				in_dir = temp / entry / "in"
+				out_dir = temp / entry / "out"
+				os.makedirs(in_dir)
+				os.makedirs(out_dir)
+
+				generator = config.generators[entry]
+				binary = build_binary(generator.script)
+
+				for dep_name in generator.dependencies:
+					dep = config.generators[dep_name]
+					os.makedirs(in_dir / dep_name)
+					for file in dep.files:
+						get_secret(
+							config, dep, file, in_dir / dep_name / file.name
+						)
+
+				print(binary, in_dir, out_dir)
+				result = subprocess.run(
+					[binary],
+					env={"in": in_dir, "out": out_dir},
+					capture_output=True,
+					check=True,
+					text=True,
+				)
+
+				for file in generator.files:
+					set_secret(config, generator, file, out_dir / file.name)
+
+				print(result)
+	except subprocess.CalledProcessError as e:
+		raise VarsError(f"Error building:\n{e.stderr}")
