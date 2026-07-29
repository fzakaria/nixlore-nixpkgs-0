From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nixos-vars: Support local deployments
Date: Wed, 29 Jul 2026 18:51:48 +0000
Message-ID: <547171.patch.647ed69e7d0f@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/647ed69e7d0f6a5c84f89f31b88c763a4dc6118b
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/.gitignore         |   1 +
 pkgs/by-name/ni/nixos-vars/example/config.nix |  96 -----------------
 .../ni/nixos-vars/example/config/backend.nix  | 101 ++++++++++++++++++
 .../ni/nixos-vars/example/config/default.nix  |  38 +++++++
 .../by-name/ni/nixos-vars/example/default.nix |   4 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py   |   5 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    |   7 ++
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   |   7 +-
 .../ni/nixos-vars/nix_vars/nix/module.nix     |  42 ++++++--
 9 files changed, 193 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/config/default.nix

diff --git a/pkgs/by-name/ni/nixos-vars/.gitignore b/pkgs/by-name/ni/nixos-vars/.gitignore
index 2297870028b4..76260238a4df 100644
--- a/pkgs/by-name/ni/nixos-vars/.gitignore
+++ b/pkgs/by-name/ni/nixos-vars/.gitignore
@@ -1,3 +1,4 @@
 .direnv
 result
 __pycache__
+.nixos-test-history
diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
deleted file mode 100644
index c6722eb7e93c..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-let
-  noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
-  root = "/tmp/vars-demo";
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
-        cat ${root}/generators/"$1"/files/"$2" > "$out"
-      '';
-      set = mkScript "set" ''
-        in=''${in:?} # Make shellcheck happy
-        mkdir -p ${root}/generators/"$1"/files/
-        cat "$in" > ${root}/generators/"$1"/files/"$2"
-      '';
-      exists = mkScript "exists" ''
-        if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
-          exit 42
-        fi
-      '';
-
-      delete = mkScript "delete" ''
-        rm -rf ${root}/generators/"$1"/files/"$2"
-      '';
-
-      # This example showcases that scripts can be written in any language
-      list =
-        pkgs:
-        pkgs.writers.writePython3 "list" { } ''
-          from pathlib import Path
-          base = Path("${root}/generators")
-          if base.exists():
-              for generator in base.iterdir():
-                  for file in (generator / "files").iterdir():
-                      print(f"{generator.name} {file.name}")
-        '';
-
-      fixup = mkScript "fixup" "";
-
-      deploy = noop;
-    };
-
-    prompts.example.description = "Your name";
-    prompts.example.type = "multiline";
-
-    generators.example = {
-      prompts = [ "example" ];
-      files.example = { };
-      script = mkScript "gen-example" ''
-        # Make shellcheck happy
-        out=''${out:?}         
-        prompts=''${prompts:?}
-        echo "Hewwo $(cat "$prompts/example")!" > "$out/example"
-      '';
-    };
-
-    generators.derived = {
-      dependencies = [ "example" ];
-      files.derived = { };
-      script =
-        pkgs:
-        pkgs.writeShellScript "gen-derived" ''
-          ${pkgs.coreutils}/bin/cat $in/example/example \
-            | ${pkgs.lib.getExe pkgs.cowsay} > $out/derived
-        '';
-    };
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend.nix
new file mode 100644
index 000000000000..20b9028378f8
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend.nix
@@ -0,0 +1,101 @@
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
+        echo "<$2>" > "$out"
+        $EDITOR "$out"
+      else
+        exit 1
+      fi
+    '';
+
+    defaultGeneratorBackend = "example";
+    generatorBackends.example = {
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
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
new file mode 100644
index 000000000000..eaf52315b62f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -0,0 +1,38 @@
+{ lib, ... }:
+{
+  imports = [ ./backend.nix ];
+
+  vars = {
+    prompts.example.description = "Your name";
+    prompts.example.type = "multiline";
+
+    generators.example = {
+      prompts = [ "example" ];
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hewwo $(cat "$prompts/example")!" > "$out/example"
+        '';
+    };
+
+    generators.derived = {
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
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
index 26657cb436d0..82914672e215 100644
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/default.nix
@@ -8,13 +8,13 @@ let
   config = import "${sources.nixpkgs}/nixos/lib/eval-config.nix" {
     modules = [
       ../nix_vars/nix/module.nix
-      ./config.nix
+      ./config
     ];
   };
 in
 import ../nix_vars/nix/jsonify.nix {
   # inherit config;
-  config = import ./config.nix;
+  config = import ./config;
   pkgsTarget = pkgs;
   pkgsHost = pkgs;
 }
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index 54becf6cb1a5..d6068aa39d64 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -13,7 +13,8 @@ class VarsArgs:
 	disable_sandbox: bool
 	dry_run: bool
 	yes: bool
-	generators: List[str]
+	local: Optional[str]  # "deploy" only
+	generators: List[str]  # "generate" only
 	command: str  # gotta figure out how to type this properly
 	verbose: str
 
@@ -22,6 +23,8 @@ class VarsArgs:
 		# I wish we had proper sum types...
 		if "generators" not in d:
 			d["generators"] = []
+		if "local" not in d:
+			d["local"] = None
 
 		args = VarsArgs(**d)
 
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index 7662cf9506a1..3b354e496ec7 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -105,6 +105,13 @@ def main() -> None:
 	common_args(gc_parser)
 	deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
 	common_args(deploy_parser)
+	deploy_parser.add_argument(
+		"-l",
+		"--local",
+		type=str,
+		metavar="<sytem-root>",
+		help="Deploy to a locally attached filesystem",
+	)
 
 	args = parser.parse_args()
 	args = VarsArgs.from_dict(vars(args))
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 4c6bd4cc76c9..9be919c192d8 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -187,10 +187,13 @@ def deploy_secrets(
 	config: VarsConfig,
 	backend: VarsGeneratorBackend,
 ):
-	binary = build_binary(backend.deploy)
+	local = args.local is not None and backend.deployLocal is not None
+	script = backend.deployLocal if local else backend.deploy
+
+	binary = build_binary(script)
 	try:
 		subprocess.run(
-			[binary],
+			[binary, args.local] if local else [binary],
 			capture_output=not args.verbose,
 			text=True,
 			check=True,
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index 8244a4388a09..e63c384399c0 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -87,22 +87,39 @@ let
           environments live live CDs, where the target system is not yet up and
           running (even if nixos-install has successfully completed).
         '';
+
+        fileModule = lib.mkOption {
+          type = lib.types.deferredModule;
+          internal = true;
+          default = { };
+          description = ''
+            A module to be imported in every
+            vars.generators.<name>.files.<name> submodule. Used by backends to
+            define the `path` attribute.
+          '';
+        };
       };
     }
   );
 
-  fileModule = lib.types.submodule (
-    { name, ... }:
+  fileModule =
+    { name, backend, ... }:
     {
+      imports = [ backend.fileModule ];
       options = {
         name = lib.mkOption {
-          description = "name of the generated file ";
+          description = "name of the generated file";
           type = safeName;
           readOnly = true;
           default = name;
           defaultText = "Name of the file";
         };
 
+        path = lib.mkOption {
+          description = "Path to the generated file; usually set by the backend";
+          type = lib.types.path;
+        };
+
         deploy = lib.mkOption {
           description = ''
             Whether the file should be deployed to the target machine. Disable
@@ -127,11 +144,10 @@ let
           default = true;
         };
       };
-    }
-  );
+    };
 
   generatorModule = lib.types.submodule (
-    { name, ... }:
+    { name, config, ... }:
     {
       options = {
         name = lib.mkOption {
@@ -167,8 +183,20 @@ let
             A set of files to generate. The generator 'script' is expected to
             produce exactly these files under $out.
           '';
-          type = lib.types.attrsOf fileModule;
           default = { };
+          type = lib.types.attrsOf (
+            lib.types.submoduleWith {
+              modules = [ fileModule ];
+              specialArgs =
+                let
+                  backend = cfg.generatorBackends.${config.backend};
+                in
+                {
+                  inherit backend;
+                  generator = config;
+                };
+            }
+          );
         };
 
         script = delayedPackage ''
