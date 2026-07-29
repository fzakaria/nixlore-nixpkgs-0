From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos-vars: move module to the NixOS module tree
Date: Wed, 29 Jul 2026 18:51:51 +0000
Message-ID: <547171.patch.1f1374336e8a@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/1f1374336e8a63517ebab2f7ab39188b4f4af296
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way it can be used with modulesPath. Oh, I also removed the npins
stuff (since I can simply import nixpkgs from the current tree)
---
 nixos/modules/security/vars.nix               | 353 ++++++++++++++++++
 pkgs/by-name/ni/nixos-vars/default.nix        |   3 +-
 .../nixos-vars/example/config/backend-age.py  |   2 +-
 .../ni/nixos-vars/example/config/default.nix  |   3 +-
 .../by-name/ni/nixos-vars/example/default.nix |   9 +-
 .../ni/nixos-vars/example/flake/flake.nix     |   5 +-
 pkgs/by-name/ni/nixos-vars/example/nixos.nix  |   4 +-
 .../ni/nixos-vars/nix_vars/nix/jsonify.nix    |   5 +-
 .../ni/nixos-vars/nix_vars/nix/module.nix     | 353 ------------------
 pkgs/by-name/ni/nixos-vars/npins/default.nix  | 146 --------
 pkgs/by-name/ni/nixos-vars/npins/sources.json |  11 -
 pkgs/by-name/ni/nixos-vars/shell.nix          |   5 +-
 .../tests/basic-generators/test.nix           |   3 +-
 13 files changed, 364 insertions(+), 538 deletions(-)
 create mode 100644 nixos/modules/security/vars.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/npins/default.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/npins/sources.json

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
new file mode 100644
index 000000000000..85c93324ff3d
--- /dev/null
+++ b/nixos/modules/security/vars.nix
@@ -0,0 +1,353 @@
+{ lib, config, ... }:
+let
+  safeName = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
+  cfg = config.vars;
+
+  delayedPackage =
+    description:
+    lib.mkOption {
+      inherit description;
+      type = lib.types.functionTo lib.types.pathInStore;
+      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
+    };
+
+  nullableDelayedPackage =
+    description:
+    lib.mkOption {
+      inherit description;
+      type = lib.types.nullOr (lib.types.functionTo lib.types.pathInStore);
+      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
+      default = null;
+    };
+
+  generatorBackendModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = "The name of the backend.";
+          type = lib.types.str;
+          readOnly = true;
+          default = name;
+        };
+
+        get = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script retrieves the
+          respective secret to $out.
+        '';
+
+        set = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script retrieves the
+          respective secret from $in and stores it in the appropriate location.
+        '';
+
+        exists = delayedPackage ''
+          Given $1=gen_name and $2=file_name, the script exists with status
+          code 0 if the secret exists, and with status code 42 otherwise.
+
+          This script must not perform side effects.
+        '';
+
+        delete = nullableDelayedPackage ''
+          Given $1=gen_name and $2=file_name, the script deletes the respective
+          secret if it does exist.
+        '';
+
+        list = nullableDelayedPackage ''
+          A script that lists all files managed by this backend. Should output
+          space-separated or newline-separated pairs of: generator_name
+          file_name.
+
+          If the backend supports multiple hosts, then this command should only
+          list the secrets owned by the current host. In particular, files
+          included in this command's output will be deleted by the
+          collect-garbage command, unless they appear in the user's generator
+          configuration.
+
+          This script must not perform side effects.
+        '';
+
+        fixup = nullableDelayedPackage ''
+          This script will be run on every invocation of the CLI's generator
+          command. Given $1=gen_name and $2=file_name, the script performs any
+          necessary updates to the secrets' files (e.g. rekeying encrypted
+          secrets). This script can perform side effects, but must be
+          idempotent.
+        '';
+
+        deploy = delayedPackage ''
+          Deploys every available file to the given machine. Any additional
+          information required by the deploy script can be provided by the user
+          through environment variables.
+        '';
+
+        deployLocal = nullableDelayedPackage ''
+          Deploys every available file to the machine with system root mounted
+          at $1=system_root. This is useful for fresh installs from
+          environments live live CDs, where the target system is not yet up and
+          running (even if nixos-install has successfully completed).
+        '';
+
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
+        fileModule = lib.mkOption {
+          type = lib.types.deferredModule;
+          internal = true;
+          default = { };
+          description = ''
+            A module to be imported in every
+            vars.generators.<name>.files.<name> submodule. Used by backends to
+            define the `path` attribute. The module will have the following
+            additional arguments passed to it:
+            - `generator`, containing the generator the file belongs to
+            - `backend`, containing the backend associated with said generator
+          '';
+        };
+      };
+    }
+  );
+
+  fileModule =
+    { name, backend, ... }:
+    {
+      imports = [ backend.fileModule ];
+      options = {
+        name = lib.mkOption {
+          description = "name of the generated file";
+          type = safeName;
+          readOnly = true;
+          default = name;
+          defaultText = "Name of the file";
+        };
+
+        path = lib.mkOption {
+          description = "Path to the generated file; usually set by the backend";
+          type = lib.types.path;
+        };
+
+        deploy = lib.mkOption {
+          description = ''
+            Whether the file should be deployed to the target machine. Disable
+            this if the generated file is only used as an input to other
+            generators.
+
+            This option is not currently used by the CLI.
+          '';
+          type = lib.types.bool;
+          default = true;
+        };
+
+        secret = lib.mkOption {
+          description = ''
+            Whether the file should be treated as a secret. Backends might
+            treat such files differently (e.g. they might choose not to encrypt
+            them).
+
+            This option is not currently used by the CLI.
+          '';
+          type = lib.types.bool;
+          default = true;
+        };
+      };
+    };
+
+  generatorModule = lib.types.submodule (
+    { name, config, ... }:
+    let
+      backend = cfg.generatorBackends.${config.backend};
+    in
+    {
+      imports = lib.mapAttrsToList (_: b: b.generatorModule) cfg.generatorBackends;
+      options = {
+        name = lib.mkOption {
+          description = ''
+            The name of the generator.
+            This name will be used to refer to the generator in other generators.
+          '';
+          type = safeName;
+          readOnly = true;
+          default = name;
+          defaultText = "Name of the generator";
+        };
+
+        prompts = lib.mkOption {
+          description = ''
+            A list of prompts this generator will have at its disposal.
+          '';
+          type = lib.types.listOf safeName;
+          default = [ ];
+        };
+
+        dependencies = lib.mkOption {
+          description = ''
+            A list of other generators this generator should be able to read the
+            output(s) of.
+          '';
+          type = lib.types.listOf safeName;
+          default = [ ];
+        };
+
+        files = lib.mkOption {
+          description = ''
+            A set of files to generate. The generator 'script' is expected to
+            produce exactly these files under $out.
+          '';
+          default = { };
+          type = lib.types.attrsOf (
+            lib.types.submoduleWith {
+              modules = [ fileModule ];
+              specialArgs = {
+                inherit backend;
+                generator = config;
+              };
+            }
+          );
+        };
+
+        script = delayedPackage ''
+          The script to run to generate the files. The script will be run with
+          the following environment variables:
+            - $in: The directory containing the output values of all declared
+              dependencies
+            - $out: The output directory to put the generated files
+            - $prompts: The directory containing the prompted values as files
+          The script should produce the files specified in the 'files' attribute
+          under $out.
+        '';
+
+        backend = lib.mkOption {
+          type = safeName;
+          description = "The backend responsible for handling this secret.";
+          default = cfg.defaultGeneratorBackend;
+        };
+      };
+    }
+  );
+
+  promptBackendModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = "The name of the backend.";
+          type = lib.types.str;
+          readOnly = true;
+          default = name;
+        };
+
+        script = delayedPackage ''
+          Given $1=prompt_type and $2=prompt_text, the script runs the prompt
+          by the user, then saves respective value to $out.
+        '';
+      };
+    }
+  );
+
+  promptModule = lib.types.submodule (
+    { name, ... }:
+    {
+      options = {
+        name = lib.mkOption {
+          description = "The name of the backend.";
+          type = lib.types.str;
+          readOnly = true;
+          default = name;
+        };
+
+        description = lib.mkOption {
+          description = ''
+            The description of the prompted value
+          '';
+          type = lib.types.str;
+          default = name;
+          defaultText = "Name of the prompt";
+          example = "SSH private key";
+        };
+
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
+
+        backend = lib.mkOption {
+          type = safeName;
+          description = "The backend responsible for handling this prompt.";
+          default = cfg.defaultPromptBackend;
+        };
+      };
+    }
+  );
+in
+{
+  options.vars = {
+    generatorBackends = lib.mkOption {
+      description = ''
+        A set of backends that handle storing and retrieving generated files.
+      '';
+      default = { };
+      type = lib.types.attrsOf generatorBackendModule;
+    };
+
+    generators = lib.mkOption {
+      description = ''
+        A set of generators that can be used to generate files. Generators are
+        scripts that produce files based on the values of other generators and
+        user input. Each generator is expected to produce a set of files under
+        a directory.
+      '';
+      default = { };
+      type = lib.types.attrsOf generatorModule;
+    };
+
+    defaultGeneratorBackend = lib.mkOption {
+      description = ''
+        The default backend to use for generators that do not specify one.
+      '';
+      type = safeName;
+    };
+
+    promptBackends = lib.mkOption {
+      description = ''
+        A set of backends that handle retrieving user inputs.
+      '';
+      default = { };
+      type = lib.types.attrsOf promptBackendModule;
+    };
+
+    prompts = lib.mkOption {
+      description = ''
+        A set of prompts the user can use to provide manual input to the
+        generator backends.
+      '';
+      default = { };
+      type = lib.types.attrsOf promptModule;
+    };
+
+    defaultPromptBackend = lib.mkOption {
+      description = ''
+        The default backend to use for prompts that do not specify one.
+      '';
+      type = safeName;
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/default.nix b/pkgs/by-name/ni/nixos-vars/default.nix
index 230241230215..6fdbb63010f9 100644
--- a/pkgs/by-name/ni/nixos-vars/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/default.nix
@@ -1,6 +1,5 @@
 # This file is here for development. It will be removed eventually...
 let
-  sources = import ./npins;
-  pkgs = import sources.nixpkgs { };
+  pkgs = import ../../../.. { };
 in
 pkgs.python314Packages.callPackage ./package.nix { }
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
index 7b7fadc391af..20b6f37a74e3 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
@@ -91,7 +91,7 @@ elif args["command"] == "set":
 	setSecret(args["generator"], args["filename"], os.environ["in"])
 elif args["command"] == "exists":
 	if not hostSecretPath().exists():
-		sys.exist(42)
+		sys.exit(42)
 elif args["command"] == "list":
 	for generator, filename in listHostSecrets():
 		print(f"{generator} {filename}")
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index 47a87ce91e1a..c9634a983df6 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -1,6 +1,7 @@
-{ lib, ... }:
+{ lib, modulesPath, ... }:
 {
   imports = [
+    "${modulesPath}/security/vars.nix"
     ./backend-plain.nix
     ./backend-prompt.nix
     ./backend-age.nix
diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
index 82914672e215..68dc425b50c5 100644
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/default.nix
@@ -3,14 +3,7 @@
 # Run via:
 # nix-instantiate --eval --json --strict ./example | jq
 let
-  sources = import ../npins;
-  pkgs = import sources.nixpkgs { };
-  config = import "${sources.nixpkgs}/nixos/lib/eval-config.nix" {
-    modules = [
-      ../nix_vars/nix/module.nix
-      ./config
-    ];
-  };
+  pkgs = import ../../../../.. { };
 in
 import ../nix_vars/nix/jsonify.nix {
   # inherit config;
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index 10b6e6534eb2..a3b8cc6de41b 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -5,10 +5,7 @@
     nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
       system = "aarch64-linux";
 
-      modules = [
-        ../../nix_vars/nix/module.nix
-        ../config.nix
-      ];
+      modules = [ ../config.nix ];
     };
 
     varsConfigurations.differentArch = import ../../nix_vars/nix/jsonify.nix {
diff --git a/pkgs/by-name/ni/nixos-vars/example/nixos.nix b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
index f79e4166a356..dfa249ec03d7 100644
--- a/pkgs/by-name/ni/nixos-vars/example/nixos.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
@@ -1,10 +1,8 @@
 # This is here for when I want to attempt to pass a pre-evaluated NixOS config
 # to the CLI.
 let
-  sources = import ../npins;
-  config = import "${sources.nixpkgs}/nixos/lib/eval-config.nix" {
+  config = import ../../../../../nixos/lib/eval-config.nix {
     modules = [
-      ../nix_vars/nix/module.nix
       ./config.nix
     ];
   };
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
index c62cb5983575..55bdf20e5c2e 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
@@ -33,10 +33,7 @@ let
       config.config.vars
     else
       (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
-        modules = [
-          ./module.nix
-          config
-        ];
+        modules = [ config ];
       }).config.vars;
 
   evalDeferredPackage =
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
deleted file mode 100644
index 85c93324ff3d..000000000000
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ /dev/null
@@ -1,353 +0,0 @@
-{ lib, config, ... }:
-let
-  safeName = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
-  cfg = config.vars;
-
-  delayedPackage =
-    description:
-    lib.mkOption {
-      inherit description;
-      type = lib.types.functionTo lib.types.pathInStore;
-      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
-    };
-
-  nullableDelayedPackage =
-    description:
-    lib.mkOption {
-      inherit description;
-      type = lib.types.nullOr (lib.types.functionTo lib.types.pathInStore);
-      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
-      default = null;
-    };
-
-  generatorBackendModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = "The name of the backend.";
-          type = lib.types.str;
-          readOnly = true;
-          default = name;
-        };
-
-        get = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script retrieves the
-          respective secret to $out.
-        '';
-
-        set = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script retrieves the
-          respective secret from $in and stores it in the appropriate location.
-        '';
-
-        exists = delayedPackage ''
-          Given $1=gen_name and $2=file_name, the script exists with status
-          code 0 if the secret exists, and with status code 42 otherwise.
-
-          This script must not perform side effects.
-        '';
-
-        delete = nullableDelayedPackage ''
-          Given $1=gen_name and $2=file_name, the script deletes the respective
-          secret if it does exist.
-        '';
-
-        list = nullableDelayedPackage ''
-          A script that lists all files managed by this backend. Should output
-          space-separated or newline-separated pairs of: generator_name
-          file_name.
-
-          If the backend supports multiple hosts, then this command should only
-          list the secrets owned by the current host. In particular, files
-          included in this command's output will be deleted by the
-          collect-garbage command, unless they appear in the user's generator
-          configuration.
-
-          This script must not perform side effects.
-        '';
-
-        fixup = nullableDelayedPackage ''
-          This script will be run on every invocation of the CLI's generator
-          command. Given $1=gen_name and $2=file_name, the script performs any
-          necessary updates to the secrets' files (e.g. rekeying encrypted
-          secrets). This script can perform side effects, but must be
-          idempotent.
-        '';
-
-        deploy = delayedPackage ''
-          Deploys every available file to the given machine. Any additional
-          information required by the deploy script can be provided by the user
-          through environment variables.
-        '';
-
-        deployLocal = nullableDelayedPackage ''
-          Deploys every available file to the machine with system root mounted
-          at $1=system_root. This is useful for fresh installs from
-          environments live live CDs, where the target system is not yet up and
-          running (even if nixos-install has successfully completed).
-        '';
-
-        generatorModule = lib.mkOption {
-          type = lib.types.deferredModule;
-          internal = true;
-          default = { };
-          description = ''
-            A module to be imported in every vars.generators.<name> submodule.
-            Can be used by backends in order to add additional per-generator
-            configuration options.
-          '';
-        };
-
-        fileModule = lib.mkOption {
-          type = lib.types.deferredModule;
-          internal = true;
-          default = { };
-          description = ''
-            A module to be imported in every
-            vars.generators.<name>.files.<name> submodule. Used by backends to
-            define the `path` attribute. The module will have the following
-            additional arguments passed to it:
-            - `generator`, containing the generator the file belongs to
-            - `backend`, containing the backend associated with said generator
-          '';
-        };
-      };
-    }
-  );
-
-  fileModule =
-    { name, backend, ... }:
-    {
-      imports = [ backend.fileModule ];
-      options = {
-        name = lib.mkOption {
-          description = "name of the generated file";
-          type = safeName;
-          readOnly = true;
-          default = name;
-          defaultText = "Name of the file";
-        };
-
-        path = lib.mkOption {
-          description = "Path to the generated file; usually set by the backend";
-          type = lib.types.path;
-        };
-
-        deploy = lib.mkOption {
-          description = ''
-            Whether the file should be deployed to the target machine. Disable
-            this if the generated file is only used as an input to other
-            generators.
-
-            This option is not currently used by the CLI.
-          '';
-          type = lib.types.bool;
-          default = true;
-        };
-
-        secret = lib.mkOption {
-          description = ''
-            Whether the file should be treated as a secret. Backends might
-            treat such files differently (e.g. they might choose not to encrypt
-            them).
-
-            This option is not currently used by the CLI.
-          '';
-          type = lib.types.bool;
-          default = true;
-        };
-      };
-    };
-
-  generatorModule = lib.types.submodule (
-    { name, config, ... }:
-    let
-      backend = cfg.generatorBackends.${config.backend};
-    in
-    {
-      imports = lib.mapAttrsToList (_: b: b.generatorModule) cfg.generatorBackends;
-      options = {
-        name = lib.mkOption {
-          description = ''
-            The name of the generator.
-            This name will be used to refer to the generator in other generators.
-          '';
-          type = safeName;
-          readOnly = true;
-          default = name;
-          defaultText = "Name of the generator";
-        };
-
-        prompts = lib.mkOption {
-          description = ''
-            A list of prompts this generator will have at its disposal.
-          '';
-          type = lib.types.listOf safeName;
-          default = [ ];
-        };
-
-        dependencies = lib.mkOption {
-          description = ''
-            A list of other generators this generator should be able to read the
-            output(s) of.
-          '';
-          type = lib.types.listOf safeName;
-          default = [ ];
-        };
-
-        files = lib.mkOption {
-          description = ''
-            A set of files to generate. The generator 'script' is expected to
-            produce exactly these files under $out.
-          '';
-          default = { };
-          type = lib.types.attrsOf (
-            lib.types.submoduleWith {
-              modules = [ fileModule ];
-              specialArgs = {
-                inherit backend;
-                generator = config;
-              };
-            }
-          );
-        };
-
-        script = delayedPackage ''
-          The script to run to generate the files. The script will be run with
-          the following environment variables:
-            - $in: The directory containing the output values of all declared
-              dependencies
-            - $out: The output directory to put the generated files
-            - $prompts: The directory containing the prompted values as files
-          The script should produce the files specified in the 'files' attribute
-          under $out.
-        '';
-
-        backend = lib.mkOption {
-          type = safeName;
-          description = "The backend responsible for handling this secret.";
-          default = cfg.defaultGeneratorBackend;
-        };
-      };
-    }
-  );
-
-  promptBackendModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = "The name of the backend.";
-          type = lib.types.str;
-          readOnly = true;
-          default = name;
-        };
-
-        script = delayedPackage ''
-          Given $1=prompt_type and $2=prompt_text, the script runs the prompt
-          by the user, then saves respective value to $out.
-        '';
-      };
-    }
-  );
-
-  promptModule = lib.types.submodule (
-    { name, ... }:
-    {
-      options = {
-        name = lib.mkOption {
-          description = "The name of the backend.";
-          type = lib.types.str;
-          readOnly = true;
-          default = name;
-        };
-
-        description = lib.mkOption {
-          description = ''
-            The description of the prompted value
-          '';
-          type = lib.types.str;
-          default = name;
-          defaultText = "Name of the prompt";
-          example = "SSH private key";
-        };
-
-        type = lib.mkOption {
-          description = ''
-            The input type of the prompt.
-            The following types are available:
-              - hidden: A hidden text (e.g. password)
-              - line: A single line of text
-              - multiline: A multiline text
-          '';
-          type = lib.types.enum [
-            "hidden"
-            "line"
-            "multiline"
-          ];
-          default = "line";
-        };
-
-        backend = lib.mkOption {
-          type = safeName;
-          description = "The backend responsible for handling this prompt.";
-          default = cfg.defaultPromptBackend;
-        };
-      };
-    }
-  );
-in
-{
-  options.vars = {
-    generatorBackends = lib.mkOption {
-      description = ''
-        A set of backends that handle storing and retrieving generated files.
-      '';
-      default = { };
-      type = lib.types.attrsOf generatorBackendModule;
-    };
-
-    generators = lib.mkOption {
-      description = ''
-        A set of generators that can be used to generate files. Generators are
-        scripts that produce files based on the values of other generators and
-        user input. Each generator is expected to produce a set of files under
-        a directory.
-      '';
-      default = { };
-      type = lib.types.attrsOf generatorModule;
-    };
-
-    defaultGeneratorBackend = lib.mkOption {
-      description = ''
-        The default backend to use for generators that do not specify one.
-      '';
-      type = safeName;
-    };
-
-    promptBackends = lib.mkOption {
-      description = ''
-        A set of backends that handle retrieving user inputs.
-      '';
-      default = { };
-      type = lib.types.attrsOf promptBackendModule;
-    };
-
-    prompts = lib.mkOption {
-      description = ''
-        A set of prompts the user can use to provide manual input to the
-        generator backends.
-      '';
-      default = { };
-      type = lib.types.attrsOf promptModule;
-    };
-
-    defaultPromptBackend = lib.mkOption {
-      description = ''
-        The default backend to use for prompts that do not specify one.
-      '';
-      type = safeName;
-    };
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/npins/default.nix b/pkgs/by-name/ni/nixos-vars/npins/default.nix
deleted file mode 100644
index 65924762624e..000000000000
--- a/pkgs/by-name/ni/nixos-vars/npins/default.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-/*
-  This file is provided under the MIT licence:
-
-  Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
-
-  The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
-
-  THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
-*/
-# Generated by npins. Do not modify; will be overwritten regularly
-let
-  data = builtins.fromJSON (builtins.readFile ./sources.json);
-  version = data.version;
-
-  # https://github.com/NixOS/nixpkgs/blob/0258808f5744ca980b9a1f24fe0b1e6f0fecee9c/lib/lists.nix#L295
-  range =
-    first: last: if first > last then [ ] else builtins.genList (n: first + n) (last - first + 1);
-
-  # https://github.com/NixOS/nixpkgs/blob/0258808f5744ca980b9a1f24fe0b1e6f0fecee9c/lib/strings.nix#L257
-  stringToCharacters = s: map (p: builtins.substring p 1 s) (range 0 (builtins.stringLength s - 1));
-
-  # https://github.com/NixOS/nixpkgs/blob/0258808f5744ca980b9a1f24fe0b1e6f0fecee9c/lib/strings.nix#L269
-  stringAsChars = f: s: concatStrings (map f (stringToCharacters s));
-  concatMapStrings = f: list: concatStrings (map f list);
-  concatStrings = builtins.concatStringsSep "";
-
-  # If the environment variable NPINS_OVERRIDE_${name} is set, then use
-  # the path directly as opposed to the fetched source.
-  # (Taken from Niv for compatibility)
-  mayOverride =
-    name: path:
-    let
-      envVarName = "NPINS_OVERRIDE_${saneName}";
-      saneName = stringAsChars (c: if (builtins.match "[a-zA-Z0-9]" c) == null then "_" else c) name;
-      ersatz = builtins.getEnv envVarName;
-    in
-    if ersatz == "" then
-      path
-    else
-      # this turns the string into an actual Nix path (for both absolute and
-      # relative paths)
-      builtins.trace "Overriding path of \"${name}\" with \"${ersatz}\" due to set \"${envVarName}\"" (
-        if builtins.substring 0 1 ersatz == "/" then
-          /. + ersatz
-        else
-          /. + builtins.getEnv "PWD" + "/${ersatz}"
-      );
-
-  mkSource =
-    name: spec:
-    assert spec ? type;
-    let
-      path =
-        if spec.type == "Git" then
-          mkGitSource spec
-        else if spec.type == "GitRelease" then
-          mkGitSource spec
-        else if spec.type == "PyPi" then
-          mkPyPiSource spec
-        else if spec.type == "Channel" then
-          mkChannelSource spec
-        else if spec.type == "Tarball" then
-          mkTarballSource spec
-        else
-          builtins.throw "Unknown source type ${spec.type}";
-    in
-    spec // { outPath = mayOverride name path; };
-
-  mkGitSource =
-    {
-      repository,
-      revision,
-      url ? null,
-      submodules,
-      hash,
-      branch ? null,
-      ...
-    }:
-    assert repository ? type;
-    # At the moment, either it is a plain git repository (which has an url), or it is a GitHub/GitLab repository
-    # In the latter case, there we will always be an url to the tarball
-    if url != null && !submodules then
-      builtins.fetchTarball {
-        inherit url;
-        sha256 = hash; # FIXME: check nix version & use SRI hashes
-      }
-    else
-      let
-        url =
-          if repository.type == "Git" then
-            repository.url
-          else if repository.type == "GitHub" then
-            "https://github.com/${repository.owner}/${repository.repo}.git"
-          else if repository.type == "GitLab" then
-            "${repository.server}/${repository.repo_path}.git"
-          else
-            throw "Unrecognized repository type ${repository.type}";
-        urlToName =
-          url: rev:
-          let
-            matched = builtins.match "^.*/([^/]*)(\\.git)?$" url;
-
-            short = builtins.substring 0 7 rev;
-
-            appendShort = if (builtins.match "[a-f0-9]*" rev) != null then "-${short}" else "";
-          in
-          "${if matched == null then "source" else builtins.head matched}${appendShort}";
-        name = urlToName url revision;
-      in
-      builtins.fetchGit {
-        rev = revision;
-        inherit name;
-        # hash = hash;
-        inherit url submodules;
-      };
-
-  mkPyPiSource =
-    { url, hash, ... }:
-    builtins.fetchurl {
-      inherit url;
-      sha256 = hash;
-    };
-
-  mkChannelSource =
-    { url, hash, ... }:
-    builtins.fetchTarball {
-      inherit url;
-      sha256 = hash;
-    };
-
-  mkTarballSource =
-    {
-      url,
-      locked_url ? url,
-      hash,
-      ...
-    }:
-    builtins.fetchTarball {
-      url = locked_url;
-      sha256 = hash;
-    };
-in
-if version == 5 then
-  builtins.mapAttrs mkSource data.pins
-else
-  throw "Unsupported format version ${toString version} in sources.json. Try running `npins upgrade`"
diff --git a/pkgs/by-name/ni/nixos-vars/npins/sources.json b/pkgs/by-name/ni/nixos-vars/npins/sources.json
deleted file mode 100644
index 99a7b9bdb32c..000000000000
--- a/pkgs/by-name/ni/nixos-vars/npins/sources.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "pins": {
-    "nixpkgs": {
-      "type": "Channel",
-      "name": "nixpkgs-unstable",
-      "url": "https://releases.nixos.org/nixpkgs/nixpkgs-26.11pre1009182.ffa10e26ae11/nixexprs.tar.xz",
-      "hash": "0k58kjljdi6x87ylawj5sqf7f7l85fj25gc5a8z4g4yxrwr3jz95"
-    }
-  },
-  "version": 5
-}
diff --git a/pkgs/by-name/ni/nixos-vars/shell.nix b/pkgs/by-name/ni/nixos-vars/shell.nix
index f2da38c43080..5a84e2ab57fe 100644
--- a/pkgs/by-name/ni/nixos-vars/shell.nix
+++ b/pkgs/by-name/ni/nixos-vars/shell.nix
@@ -1,9 +1,8 @@
 let
-  sources = import ./npins;
-  nikpkgs = import sources.nixpkgs { };
+  nixpkgs = import ../../../.. { };
 in
 {
-  pkgs ? nikpkgs,
+  pkgs ? nixpkgs,
 }:
 pkgs.mkShell {
   packages = [
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index f6bebc4a26a9..bf4462082903 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -1,6 +1,5 @@
 let
-  sources = import ../../npins;
-  pkgs' = import sources.nixpkgs { };
+  pkgs' = import ../../../../../.. { };
   nix-vars = pkgs: pkgs.python314Packages.callPackage ../../package.nix { };
 in
 
