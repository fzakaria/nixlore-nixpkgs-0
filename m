From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nixos-vars: Implement a simple age backend
Date: Wed, 29 Jul 2026 18:51:50 +0000
Message-ID: <547171.patch.2b4f76602b6a@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/2b4f76602b6aa618254d621832a9c2d2ba429c8e
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-vars/example/config/backend-age.nix | 171 ++++++++++++++++++
 .../nixos-vars/example/config/backend-age.py  | 106 +++++++++++
 .../example/config/backend-plain.nix          |  83 +++++++++
 .../example/config/backend-prompt.nix         |  31 ++++
 .../ni/nixos-vars/example/config/backend.nix  | 101 -----------
 .../ni/nixos-vars/example/config/default.nix  |  44 ++++-
 .../ni/nixos-vars/example/config/key-host.txt |   3 +
 .../nixos-vars/example/config/key-target.txt  |   3 +
 pkgs/by-name/ni/nixos-vars/nix_vars/config.py |   2 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/eval.py   |   2 +-
 .../ni/nixos-vars/nix_vars/nix/module.nix     |  32 +++-
 pkgs/by-name/ni/nixos-vars/shell.nix          |   1 +
 12 files changed, 466 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/key-host.txt
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/key-target.txt

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
new file mode 100644
index 000000000000..6a26a63f3c36
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -0,0 +1,171 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.vars.age;
+
+  # This data will get encoded as JSON, and passed to every invocation of the
+  # backend's CLI.
+  ageNixConfig = {
+    generators = lib.pipe config.vars.generators [
+      (lib.filterAttrs (_: generator: generator.backend == "age"))
+      (lib.mapAttrs (
+        _: generator: {
+          inherit (generator.age) publicKeys;
+          identity = { inherit (generator.age.identity) target host; };
+        }
+      ))
+    ];
+
+    inherit (cfg) hostDirectory;
+  };
+
+  # We bake the configuration and required command into the script that calls
+  # the CLI. I'm not sure if doing it this way is better than overriding the
+  # Python writer directly. I guess this method shared the original Python
+  # script derivation, but that might not be meaningful for such a small script.
+  ageScript =
+    pkgs: command:
+    let
+      ageJSONConfig = pkgs.writeText "age.json" (builtins.toJSON ageNixConfig);
+      scriptSource = builtins.readFile ./backend-age.py;
+      raw = pkgs.writers.writePython3Bin "vars-age-backend" {
+        flakeIgnore = [ "W191" ];
+      } scriptSource;
+    in
+    lib.getExe (
+      pkgs.symlinkJoin {
+        name = "vars-age-backend";
+        paths = [ raw ];
+        buildInputs = [ pkgs.makeWrapper ];
+        postBuild = ''
+          wrapProgram $out/bin/vars-age-backend \
+            --set PATH ${cfg.package pkgs}/bin \
+            --add-flags "${ageJSONConfig} ${command}"
+        '';
+      }
+    );
+
+  unimplemented =
+    pkgs:
+    pkgs.writeScript "deploy" ''
+      #!/bin/sh
+      echo "Not implemented :(" 1>&2 
+      exit 1
+    '';
+in
+{
+  options.vars.age = {
+    package = lib.mkOption {
+      type = lib.types.functionTo lib.types.pathInStore;
+      default = pkgs: pkgs.age;
+      description = "The package to use for the 'age' CLI";
+    };
+
+    hostDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/vars-ng-ng-age/host/${config.networking.hostName}";
+      description = ''
+        The directory where the age backend will store encrypted variables on the
+        host machine.
+      '';
+    };
+
+    targetDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/vars-ng-ng-age/target";
+      description = ''
+        The directory where the age backend will store encrypted variables on the
+        target machine.
+      '';
+    };
+
+    publicKeys = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "Age public keys to encrypt to";
+    };
+
+    identity.target = lib.mkOption {
+      type = lib.types.oneOf [
+        lib.types.str
+        lib.types.path
+      ];
+
+      description = ''
+        Path to the age private key file for decryption on the target machine
+      '';
+    };
+
+    identity.host = lib.mkOption {
+      type = lib.types.oneOf [
+        lib.types.str
+        lib.types.path
+      ];
+
+      description = ''
+        Path to the age private key file for decryption on the host machine
+      '';
+    };
+  };
+
+  config.vars.generatorBackends.age = {
+    get = pkgs: ageScript pkgs "get";
+    set = pkgs: ageScript pkgs "set";
+    exists = pkgs: ageScript pkgs "exists";
+    list = pkgs: ageScript pkgs "list";
+    delete = pkgs: ageScript pkgs "delete";
+    fixup = pkgs: ageScript pkgs "fixup";
+
+    deploy = unimplemented;
+    deployLocal = unimplemented;
+
+    generatorModule = {
+      options.age = {
+        publicKeys = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          # TODO: this will merge the lists, which is not what we want 🤔
+          default = cfg.publicKeys;
+          description = "Age public keys to encrypt to";
+        };
+
+        identity.target = lib.mkOption {
+          default = cfg.identity.target;
+
+          type = lib.types.oneOf [
+            lib.types.str
+            lib.types.path
+          ];
+
+          description = ''
+            Path to the age private key file for decryption on the target
+            machine
+          '';
+        };
+
+        identity.host = lib.mkOption {
+          default = cfg.identity.host;
+
+          type = lib.types.oneOf [
+            lib.types.str
+            lib.types.path
+          ];
+
+          description = ''
+            Path to the age private key file for decryption on the host machine
+          '';
+        };
+      };
+    };
+
+    fileModule =
+      { generator, name, ... }:
+      {
+        path = "${cfg.targetDirectory}/${generator.name}/${name}";
+      };
+  };
+
+  # TODO: write a service that decrypts the files at runtime! (or something...)
+}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
new file mode 100644
index 000000000000..7b7fadc391af
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
@@ -0,0 +1,106 @@
+import tempfile
+import sys
+import os
+import subprocess
+import argparse
+import json
+from pathlib import Path
+
+parser = argparse.ArgumentParser(description="vars-age-backend")
+parser.add_argument("config")
+
+subparsers = parser.add_subparsers(
+	title="commands", dest="command", required=True
+)
+
+get_parser = subparsers.add_parser("get")
+get_parser.add_argument("generator")
+get_parser.add_argument("filename")
+
+set_parser = subparsers.add_parser("set")
+set_parser.add_argument("generator")
+set_parser.add_argument("filename")
+
+exists_parser = subparsers.add_parser("exists")
+exists_parser.add_argument("generator")
+exists_parser.add_argument("filename")
+
+list_parser = subparsers.add_parser("list")
+
+delete_parser = subparsers.add_parser("delete")
+delete_parser.add_argument("generator")
+delete_parser.add_argument("filename")
+
+fixup_parser = subparsers.add_parser("fixup")
+fixup_parser.add_argument("generator")
+fixup_parser.add_argument("filename")
+
+args = vars(parser.parse_args())
+
+with open(args["config"]) as f:
+	config = json.loads(f.read())
+
+hostDirectory = Path(config["hostDirectory"])
+
+
+def hostSecretPath(generator=args["generator"], filename=args["filename"]):
+	return hostDirectory / "generators" / generator / "files" / filename
+
+
+def listHostSecrets():
+	out = []
+	base = hostDirectory
+	if base.exists():
+		for generator in base.iterdir():
+			for file in (generator / "files").iterdir():
+				out.append((generator.name, file.name))
+	return out
+
+
+def getSecret(generator, file, outPath):
+	identity = config["generators"][generator]["identity"]["host"]
+	command = [
+		"age",
+		"--decrypt",
+		"--identity",
+		identity,
+		"--output",
+		outPath,
+		hostSecretPath(generator, file),
+	]
+
+	subprocess.run(command, check=True)
+
+
+def setSecret(generator, filename, inPath):
+	outPath = hostSecretPath(generator, filename)
+	outPath.parent.mkdir(parents=True, exist_ok=True)
+
+	command = ["age", "--encrypt", "--output", outPath]
+	for publicKey in config["generators"][generator]["publicKeys"]:
+		command += ["--recipient", publicKey]
+	command += [inPath]
+
+	subprocess.run(command, check=True)
+
+
+if args["command"] == "get":
+	generator = args["generator"]
+	getSecret(generator, args["filename"], os.environ["out"])
+elif args["command"] == "set":
+	setSecret(args["generator"], args["filename"], os.environ["in"])
+elif args["command"] == "exists":
+	if not hostSecretPath().exists():
+		sys.exist(42)
+elif args["command"] == "list":
+	for generator, filename in listHostSecrets():
+		print(f"{generator} {filename}")
+elif args["command"] == "delete":
+	hostSecretPath().unlink(missing_ok=True)
+elif args["command"] == "fixup":
+	with tempfile.NamedTemporaryFile() as fp:
+		fp = Path(fp.name)
+		generator = args["generator"]
+		filename = args["filename"]
+		getSecret(generator, filename, fp)
+		setSecret(generator, filename, fp)
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
new file mode 100644
index 000000000000..b816d7f381b3
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
@@ -0,0 +1,83 @@
+let
+  rootHost = "/tmp/vars-demo";
+  rootTarget = "/tmp/deployed-vars-demo";
+  mkScript =
+    name: text: pkgs:
+    pkgs.lib.getExe (
+      pkgs.writeShellApplication {
+        inherit name text;
+        runtimeInputs = [ pkgs.coreutils ];
+      }
+    );
+in
+{
+  vars = {
+    defaultGeneratorBackend = "plain";
+    generatorBackends.plain = {
+      get = mkScript "get" ''
+        out=''${out:?} # Make shellcheck happy
+        cat ${rootHost}/generators/"$1"/files/"$2" > "$out"
+      '';
+      set = mkScript "set" ''
+        in=''${in:?} # Make shellcheck happy
+        mkdir -p ${rootHost}/generators/"$1"/files/
+        cat "$in" > ${rootHost}/generators/"$1"/files/"$2"
+      '';
+      exists = mkScript "exists" ''
+        if [[ ! -f ${rootHost}/generators/"$1"/files/"$2" ]]; then
+          exit 42
+        fi
+      '';
+
+      delete = mkScript "delete" ''
+        rm -rf ${rootHost}/generators/"$1"/files/"$2"
+      '';
+
+      # This example showcases that scripts can be written in any language
+      list =
+        pkgs:
+        pkgs.writers.writePython3 "list" { } ''
+          from pathlib import Path
+          base = Path("${rootHost}/generators")
+          if base.exists():
+              for generator in base.iterdir():
+                  for file in (generator / "files").iterdir():
+                      print(f"{generator.name} {file.name}")
+        '';
+
+      fixup = mkScript "fixup" "";
+
+      deploy = mkScript "deploy" ''
+        echo "Not implemented :(" 1>&2 
+        exit 1
+      '';
+
+      deployLocal = mkScript "deployLocal" ''
+        if [[ ! -d "$1" ]]; then
+          echo "System root not found" 1>&2 
+          exit 1
+        fi
+
+        if [[ -d "${rootHost}/generators" ]]; then
+          for generator in "${rootHost}/generators"/*; do
+            [[ -d "$generator" ]] || continue
+            files="$generator/files"
+            [[ -d "$files" ]] || continue
+            for file in "$files"/*; do
+              [[ -e "$file" ]] || continue
+              dir="$1/${rootTarget}/$(basename "$generator")"
+              mkdir -p "$dir"
+              cp "$file" "$dir/$(basename "$file")"
+            done
+          done
+        fi
+      '';
+
+      fileModule =
+        { generator, name, ... }:
+        {
+          path = "${rootTarget}/${generator.name}/${name}";
+        };
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
new file mode 100644
index 000000000000..07aa1aac5226
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
@@ -0,0 +1,31 @@
+let
+  mkScript =
+    name: text: pkgs:
+    pkgs.lib.getExe (
+      pkgs.writeShellApplication {
+        inherit name text;
+        runtimeInputs = [ pkgs.coreutils ];
+      }
+    );
+in
+{
+  vars = {
+    defaultPromptBackend = "simple";
+    promptBackends.simple.script = mkScript "prompt" ''
+      out=''${out:?} # Make shellcheck happy
+      if [[ "$1" == "line" ]]; then
+        read -rp "$2: " text
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "hidden" ]]; then
+        read -srp "$2: " text
+        echo ""
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "multiline" ]]; then
+        echo "<$2>" > "$out"
+        $EDITOR "$out"
+      else
+        exit 1
+      fi
+    '';
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend.nix
deleted file mode 100644
index 20b9028378f8..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-let
-  rootHost = "/tmp/vars-demo";
-  rootTarget = "/tmp/deployed-vars-demo";
-  mkScript =
-    name: text: pkgs:
-    pkgs.lib.getExe (
-      pkgs.writeShellApplication {
-        inherit name text;
-        runtimeInputs = [ pkgs.coreutils ];
-      }
-    );
-in
-{
-  vars = {
-    defaultPromptBackend = "example";
-    promptBackends.example.script = mkScript "prompt" ''
-      out=''${out:?} # Make shellcheck happy
-      if [[ "$1" == "line" ]]; then
-        read -rp "$2: " text
-        echo -n "$text" > "$out"
-      elif [[ "$1" == "hidden" ]]; then
-        read -srp "$2: " text
-        echo ""
-        echo -n "$text" > "$out"
-      elif [[ "$1" == "multiline" ]]; then
-        echo "<$2>" > "$out"
-        $EDITOR "$out"
-      else
-        exit 1
-      fi
-    '';
-
-    defaultGeneratorBackend = "example";
-    generatorBackends.example = {
-      get = mkScript "get" ''
-        out=''${out:?} # Make shellcheck happy
-        cat ${rootHost}/generators/"$1"/files/"$2" > "$out"
-      '';
-      set = mkScript "set" ''
-        in=''${in:?} # Make shellcheck happy
-        mkdir -p ${rootHost}/generators/"$1"/files/
-        cat "$in" > ${rootHost}/generators/"$1"/files/"$2"
-      '';
-      exists = mkScript "exists" ''
-        if [[ ! -f ${rootHost}/generators/"$1"/files/"$2" ]]; then
-          exit 42
-        fi
-      '';
-
-      delete = mkScript "delete" ''
-        rm -rf ${rootHost}/generators/"$1"/files/"$2"
-      '';
-
-      # This example showcases that scripts can be written in any language
-      list =
-        pkgs:
-        pkgs.writers.writePython3 "list" { } ''
-          from pathlib import Path
-          base = Path("${rootHost}/generators")
-          if base.exists():
-              for generator in base.iterdir():
-                  for file in (generator / "files").iterdir():
-                      print(f"{generator.name} {file.name}")
-        '';
-
-      fixup = mkScript "fixup" "";
-
-      deploy = mkScript "deploy" ''
-        echo "Not implemented :(" 1>&2 
-        exit 1
-      '';
-
-      deployLocal = mkScript "deployLocal" ''
-        if [[ ! -d "$1" ]]; then
-          echo "System root not found" 1>&2 
-          exit 1
-        fi
-
-        if [[ -d "${rootHost}/generators" ]]; then
-          for generator in "${rootHost}/generators"/*; do
-            [[ -d "$generator" ]] || continue
-            files="$generator/files"
-            [[ -d "$files" ]] || continue
-            for file in "$files"/*; do
-              [[ -e "$file" ]] || continue
-              dir="$1/${rootTarget}/$(basename "$generator")"
-              mkdir -p "$dir"
-              cp "$file" "$dir/$(basename "$file")"
-            done
-          done
-        fi
-      '';
-
-      fileModule =
-        { generator, name, ... }:
-        {
-          path = "${rootTarget}/${generator.name}/${name}";
-        };
-    };
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index eaf52315b62f..47a87ce91e1a 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -1,8 +1,20 @@
 { lib, ... }:
 {
-  imports = [ ./backend.nix ];
+  imports = [
+    ./backend-plain.nix
+    ./backend-prompt.nix
+    ./backend-age.nix
+  ];
 
   vars = {
+    age.publicKeys = [
+      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
+      "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
+    ];
+
+    age.identity.host = ./key-host.txt;
+    age.identity.target = ./key-target.txt;
+
     prompts.example.description = "Your name";
     prompts.example.type = "multiline";
 
@@ -34,5 +46,35 @@
           cat $in/example/example | cowsay > $out/derived
         '';
     };
+
+    generators.derived2 = {
+      backend = "age";
+      dependencies = [ "example" ];
+      files.derived = { };
+      script =
+        pkgs:
+        pkgs.writeScript "gen-derived" ''
+          #!/bin/sh
+          export PATH="${
+            lib.makeBinPath [
+              pkgs.coreutils
+              pkgs.cowsay
+            ]
+          }"
+          cat $in/example/example | cowsay > $out/derived
+        '';
+    };
+
+    generators.derived3 = {
+      dependencies = [ "derived2" ];
+      files.derived = { };
+      script =
+        pkgs:
+        pkgs.writeScript "gen-derived" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          cat $in/derived2/derived > $out/derived
+        '';
+    };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/key-host.txt b/pkgs/by-name/ni/nixos-vars/example/config/key-host.txt
new file mode 100644
index 000000000000..01152af848dc
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/key-host.txt
@@ -0,0 +1,3 @@
+# created: 2026-07-14T16:25:42+02:00
+# public key: age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3
+AGE-SECRET-KEY-1CFFCTZ6AAG82DKYU0SNKDKHQ9FCYJM6CJNTNMT5AE78255JHH2CS33SSVC
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/key-target.txt b/pkgs/by-name/ni/nixos-vars/example/config/key-target.txt
new file mode 100644
index 000000000000..2e3cebb371c5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/key-target.txt
@@ -0,0 +1,3 @@
+# created: 2026-07-15T15:00:22+02:00
+# public key: age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat
+AGE-SECRET-KEY-1F32QQWYAPQFF76RQ4Q8ZLLCSYCZKEED89A8A880YT4LDJZZ2SGAQQHM3G9
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
index 5bc68810079e..8f4450b2d30a 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
@@ -140,7 +140,7 @@ class VarsConfig:
 			)
 
 		if missingGeneratorBackends := referencedGeneratorBackends - set(
-			result.generators.keys()
+			result.generatorBackends.keys()
 		):
 			missingList = ", ".join(sorted(missingGeneratorBackends))
 			raise VarsError(
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
index 80daf94fc0d1..6bf27bbd6bed 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
@@ -30,7 +30,7 @@ import {jsonify} {{
 	config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
-		evalCommand = ["--impure", "--expr", expr]
+		evalCommand = ["--impure", "--show-trace", "--expr", expr]
 
 	try:
 		result = subprocess.run(
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index e63c384399c0..85c93324ff3d 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -88,6 +88,17 @@ let
           running (even if nixos-install has successfully completed).
         '';
 
+        generatorModule = lib.mkOption {
+          type = lib.types.deferredModule;
+          internal = true;
+          default = { };
+          description = ''
+            A module to be imported in every vars.generators.<name> submodule.
+            Can be used by backends in order to add additional per-generator
+            configuration options.
+          '';
+        };
+
         fileModule = lib.mkOption {
           type = lib.types.deferredModule;
           internal = true;
@@ -95,7 +106,10 @@ let
           description = ''
             A module to be imported in every
             vars.generators.<name>.files.<name> submodule. Used by backends to
-            define the `path` attribute.
+            define the `path` attribute. The module will have the following
+            additional arguments passed to it:
+            - `generator`, containing the generator the file belongs to
+            - `backend`, containing the backend associated with said generator
           '';
         };
       };
@@ -148,7 +162,11 @@ let
 
   generatorModule = lib.types.submodule (
     { name, config, ... }:
+    let
+      backend = cfg.generatorBackends.${config.backend};
+    in
     {
+      imports = lib.mapAttrsToList (_: b: b.generatorModule) cfg.generatorBackends;
       options = {
         name = lib.mkOption {
           description = ''
@@ -187,14 +205,10 @@ let
           type = lib.types.attrsOf (
             lib.types.submoduleWith {
               modules = [ fileModule ];
-              specialArgs =
-                let
-                  backend = cfg.generatorBackends.${config.backend};
-                in
-                {
-                  inherit backend;
-                  generator = config;
-                };
+              specialArgs = {
+                inherit backend;
+                generator = config;
+              };
             }
           );
         };
diff --git a/pkgs/by-name/ni/nixos-vars/shell.nix b/pkgs/by-name/ni/nixos-vars/shell.nix
index e4fff7abc077..f2da38c43080 100644
--- a/pkgs/by-name/ni/nixos-vars/shell.nix
+++ b/pkgs/by-name/ni/nixos-vars/shell.nix
@@ -10,5 +10,6 @@ pkgs.mkShell {
     pkgs.python314
     pkgs.bubblewrap
     pkgs.ruff # Formatter
+    pkgs.age # Here to ease playing with the age backend
   ];
 }
