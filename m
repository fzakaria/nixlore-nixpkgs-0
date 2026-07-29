From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nivos-vars: write a scuffed demo deploy script for the age backend
Date: Wed, 29 Jul 2026 18:51:55 +0000
Message-ID: <547171.patch.dbe25c8be3ca@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/dbe25c8be3cab9ce442aa612ba0b11118e394720
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-vars/example/config/backend-age.nix | 50 +++++++++++++++----
 .../nixos-vars/example/config/backend-age.py  | 40 +++++++++++----
 .../ni/nixos-vars/example/config/default.nix  | 11 ++--
 pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py | 18 ++++++-
 pkgs/by-name/ni/nixos-vars/nix_vars/eval.py   |  5 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   |  9 ++--
 6 files changed, 101 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index 9e3d6c5bf723..1dcf7a0a1338 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -48,13 +48,13 @@ let
       }
     );
 
-  unimplemented =
-    pkgs:
-    pkgs.writeScript "deploy" ''
-      #!/bin/sh
-      echo "Not implemented :(" 1>&2 
-      exit 1
-    '';
+  # unimplemented =
+  #   pkgs:
+  #   pkgs.writeScript "unimplemented" ''
+  #     #!/bin/sh
+  #     echo "Not implemented :(" 1>&2
+  #     exit 1
+  #   '';
 in
 {
   options.vars.age = {
@@ -109,6 +109,23 @@ in
         Path to the age private key file for decryption on the host machine
       '';
     };
+
+    ssh.identity = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        The private key to use when deploying over SSH.
+      '';
+    };
+
+    ssh.target = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "eve@example.com";
+      description = ''
+        The target to deploy files over SSH to.
+      '';
+    };
   };
 
   options.vars.generators = lib.mkOption {
@@ -117,7 +134,8 @@ in
         options.age = {
           publicKeys = lib.mkOption {
             type = lib.types.listOf lib.types.str;
-            # TODO: this will merge the lists, which is not what we want 🤔
+            # TODO: this will merge the lists, which is not what we want,
+            # right? 🤔
             default = cfg.publicKeys;
             description = "Age public keys to encrypt to";
           };
@@ -161,8 +179,20 @@ in
     delete = pkgs: ageScript pkgs "delete";
     fixup = pkgs: ageScript pkgs "fixup";
     deployLocal = pkgs: ageScript pkgs "deploy-local";
-
-    deploy = unimplemented;
+    deploy = lib.mkIf (cfg.ssh.target != null) (
+      pkgs:
+      pkgs.writeScript "deploy" ''
+        #!/bin/sh
+        set -euo pipefail
+        ${ageScript pkgs "deploy"} | ssh "${cfg.ssh.target}" -i "${cfg.ssh.identity}" '
+          # set -euo pipefail # <- Can't do this because it might not be bash :(
+          # Not atomic hhhhh. A better implementation would not do it like this!
+          rm -rf "${cfg.targetDirectory}"
+          mkdir -p "${cfg.targetDirectory}"
+          tar xf - -C "${cfg.targetDirectory}"
+        '
+      ''
+    );
 
     fileModule =
       { generator, name, ... }:
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
index 1c445ddac01a..fd303a4be034 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
@@ -4,6 +4,7 @@ import os
 import subprocess
 import argparse
 import json
+import tarfile
 from pathlib import Path
 
 parser = argparse.ArgumentParser(description="vars-age-backend")
@@ -38,6 +39,8 @@ fixup_parser.add_argument("filename")
 deploy_local_parser = subparsers.add_parser("deploy-local")
 deploy_local_parser.add_argument("system_root", type=Path)
 
+deploy_parser = subparsers.add_parser("deploy")
+
 args = vars(parser.parse_args())
 
 with open(args["config"]) as f:
@@ -51,9 +54,8 @@ def hostSecretPath(generator, filename):
 	return hostDirectory / "generators" / generator / "files" / filename
 
 
-def targetSecretPath(systemRoot, generator, filename):
-	# TODO: is there a better way to do this?
-	return Path(f"{systemRoot}{targetDirectory / generator / filename}")
+def targetSecretPath(generator, filename):
+	return targetDirectory / generator / filename
 
 
 def listHostSecrets():
@@ -119,14 +121,34 @@ elif args["command"] == "deploy-local":
 	for line in sys.stdin:
 		if not line:
 			continue
+
 		parts = line.strip().split()
-		if len(parts) == 2:
+		if len(parts) != 2:
+			raise f"Malformed input for deployLocal command: {line}"
+
+		[generator, filename] = parts
+		inPath = hostSecretPath(generator, filename)
+		if not inPath.exists():
+			raise f"Missing secret file '{generator}/{filename}'"
+
+		outPath = targetSecretPath(generator, filename)
+		# TODO: is there a better way to do this?
+		outPath = Path(f"{systemRoot}{outPath}")
+		outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+		inPath.copy(outPath)
+elif args["command"] == "deploy":
+	with tarfile.open("sample.tar.gz", "w|", fileobj=sys.stdout.buffer) as tar:
+		for line in sys.stdin:
+			if not line:
+				continue
+
+			parts = line.strip().split()
+			if len(parts) != 2:
+				raise f"Malformed input for deployLocal command: {line}"
+
 			[generator, filename] = parts
 			inPath = hostSecretPath(generator, filename)
 			if not inPath.exists():
 				raise f"Missing secret file '{generator}/{filename}'"
-			outPath = targetSecretPath(systemRoot, generator, filename)
-			outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
-			inPath.copy(outPath)
-		else:
-			raise f"Malformed input for deployLocal command: {line}"
+
+			tar.add(inPath, arcname=f"{generator}/{filename}")
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index c9634a983df6..b978ee22376f 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -16,12 +16,15 @@
     age.identity.host = ./key-host.txt;
     age.identity.target = ./key-target.txt;
 
+    age.ssh.target = "root@lapetus.overlay.moonythm.dev";
+    age.ssh.identity = "/home/moon/.ssh/id_ed25519";
+
     prompts.example.description = "Your name";
     prompts.example.type = "multiline";
 
     generators.example = {
       prompts = [ "example" ];
-      files.example = { };
+      files.example.deploy = false;
       script =
         pkgs:
         pkgs.writeScript "gen-example" ''
@@ -33,7 +36,7 @@
 
     generators.derived = {
       dependencies = [ "example" ];
-      files.derived = { };
+      files.derived.deploy = false;
       script =
         pkgs:
         pkgs.writeScript "gen-derived" ''
@@ -51,7 +54,7 @@
     generators.derived2 = {
       backend = "age";
       dependencies = [ "example" ];
-      files.derived = { };
+      files.derived.deploy = true;
       script =
         pkgs:
         pkgs.writeScript "gen-derived" ''
@@ -68,7 +71,7 @@
 
     generators.derived3 = {
       dependencies = [ "derived2" ];
-      files.derived = { };
+      files.derived.deploy = false;
       script =
         pkgs:
         pkgs.writeScript "gen-derived" ''
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
index 50ec23a4e180..b054a37e15b2 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/deploy.py
@@ -12,6 +12,20 @@ def deploy(args: VarsArgs, config: VarsConfig):
 	)
 
 	for backend in config.generatorBackends.values():
-		print(f"- '{backend.name}'")
+		files = []
+
+		for generator in config.generators.values():
+			if generator.backend != backend.name:
+				continue
+
+			for file in generator.files.values():
+				if file.deploy:
+					files.append((generator.name, file.name))
+
+		if not files:
+			print(f"- Skipping '{backend.name}' (no files to deploy)")
+			continue
+
+		print(f"- '{backend.name}' ({len(files)} file(s))")
 		if not args.dry_run:
-			deploy_secrets(args, config, backend)
+			deploy_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
index 6bf27bbd6bed..783aef9faa60 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
@@ -30,9 +30,12 @@ import {jsonify} {{
 	config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
-		evalCommand = ["--impure", "--show-trace", "--expr", expr]
+		evalCommand = ["--impure", "--expr", expr]
 
 	try:
+		if args.verbose:
+			evalCommand.append("--show-trace")
+
 		result = subprocess.run(
 			["nix", "eval", "--json", *evalCommand],
 			capture_output=True,
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 94029170354c..236d7bb02ff0 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -186,14 +186,11 @@ def deploy_secrets(
 	args: VarsArgs,
 	config: VarsConfig,
 	backend: VarsGeneratorBackend,
+	files: List[tuple[str, str]],
 ):
 	inputLines = []
-	for generator in config.generators.values():
-		if generator.backend != backend.name:
-			continue
-		for file in generator.files.values():
-			if file.deploy:
-				inputLines.append(f"{generator.name} {file.name}")
+	for generator, filename in files:
+		inputLines.append(f"{generator} {filename}")
 
 	local = args.local is not None and backend.deployLocal is not None
 	script = backend.deployLocal if local else backend.deploy
