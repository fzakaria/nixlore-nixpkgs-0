From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] nixos-secrets: rename from `nixos-vars`
Date: Wed, 29 Jul 2026 18:52:43 +0000
Message-ID: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/15105385bc2ea7f2b469376b02cae90a2bb01335
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/secrets.nix            | 350 ++++++++++++++++++
 nixos/modules/security/vars.nix               | 350 ------------------
 nixos/tests/all-tests.nix                     |   2 +-
 .../basic-generators/config/backend.nix       |  93 +++++
 .../basic-generators/config/config1.nix       |  40 ++
 .../basic-generators/config/config2.nix       |  42 +++
 .../basic-generators/default.nix              |  53 +++
 .../nixos-secrets/collect-secrets-scripts.nix |  32 ++
 .../basic-generators/config/backend.nix       |  93 -----
 .../basic-generators/config/config1.nix       |  40 --
 .../basic-generators/config/config2.nix       |  42 ---
 .../nixos-vars/basic-generators/default.nix   |  53 ---
 .../tests/nixos-vars/collect-vars-scripts.nix |  32 --
 pkgs/by-name/ni/nixos-secrets/.gitignore      |   1 +
 pkgs/by-name/ni/nixos-secrets/README.md       | 287 ++++++++++++++
 .../example/config/backend-age.nix            | 199 ++++++++++
 .../example/config/backend-age.py             | 150 ++++++++
 .../example/config/backend-plain.nix          | 101 +++++
 .../example/config/backend-prompt.nix         |  37 ++
 .../nixos-secrets/example/config/default.nix  |  68 ++++
 .../nixos-secrets/example/config/key-host.txt |   3 +
 .../example/config/key-target.txt             |   3 +
 .../ni/nixos-secrets/example/flake/flake.lock |  27 ++
 .../ni/nixos-secrets/example/flake/flake.nix  |  21 ++
 pkgs/by-name/ni/nixos-secrets/package.nix     |  55 +++
 .../src/nixos_secrets/__init__.py             |   0
 .../src/nixos_secrets/__main__.py             |   4 +
 .../nixos-secrets/src/nixos_secrets/args.py   |  62 ++++
 .../ni/nixos-secrets/src/nixos_secrets/cli.py | 131 +++++++
 .../nixos-secrets/src/nixos_secrets/config.py | 189 ++++++++++
 .../nixos-secrets/src/nixos_secrets/deploy.py |  21 ++
 .../nixos-secrets/src/nixos_secrets/error.py  |   4 +
 .../nixos-secrets/src/nixos_secrets/eval.py   |  81 ++++
 .../nixos-secrets/src/nixos_secrets/exec.py   | 308 +++++++++++++++
 .../ni/nixos-secrets/src/nixos_secrets/gc.py  |  32 ++
 .../src/nixos_secrets/generate.py             | 153 ++++++++
 .../src/nixos_secrets/nix/jsonify.nix         | 155 ++++++++
 .../ni/nixos-secrets/src/pyproject.toml       |   9 +
 pkgs/by-name/ni/nixos-vars/README.md          | 287 --------------
 .../nixos-vars/example/config/backend-age.nix | 199 ----------
 .../nixos-vars/example/config/backend-age.py  | 150 --------
 .../example/config/backend-plain.nix          | 101 -----
 .../example/config/backend-prompt.nix         |  37 --
 .../ni/nixos-vars/example/config/default.nix  |  68 ----
 .../ni/nixos-vars/example/config/key-host.txt |   3 -
 .../nixos-vars/example/config/key-target.txt  |   3 -
 .../ni/nixos-vars/example/flake/flake.lock    |  27 --
 .../ni/nixos-vars/example/flake/flake.nix     |  21 --
 pkgs/by-name/ni/nixos-vars/package.nix        |  55 ---
 .../ni/nixos-vars/src/nixos_vars/__init__.py  |   0
 .../ni/nixos-vars/src/nixos_vars/__main__.py  |   4 -
 .../ni/nixos-vars/src/nixos_vars/args.py      |  62 ----
 .../ni/nixos-vars/src/nixos_vars/cli.py       | 131 -------
 .../ni/nixos-vars/src/nixos_vars/config.py    | 188 ----------
 .../ni/nixos-vars/src/nixos_vars/deploy.py    |  21 --
 .../ni/nixos-vars/src/nixos_vars/error.py     |   4 -
 .../ni/nixos-vars/src/nixos_vars/eval.py      |  81 ----
 .../ni/nixos-vars/src/nixos_vars/exec.py      | 308 ---------------
 .../ni/nixos-vars/src/nixos_vars/gc.py        |  32 --
 .../ni/nixos-vars/src/nixos_vars/generate.py  | 151 --------
 .../nixos-vars/src/nixos_vars/nix/jsonify.nix | 155 --------
 pkgs/by-name/ni/nixos-vars/src/pyproject.toml |   9 -
 62 files changed, 2712 insertions(+), 2708 deletions(-)
 create mode 100644 nixos/modules/security/secrets.nix
 delete mode 100644 nixos/modules/security/vars.nix
 create mode 100644 nixos/tests/nixos-secrets/basic-generators/config/backend.nix
 create mode 100644 nixos/tests/nixos-secrets/basic-generators/config/config1.nix
 create mode 100644 nixos/tests/nixos-secrets/basic-generators/config/config2.nix
 create mode 100644 nixos/tests/nixos-secrets/basic-generators/default.nix
 create mode 100644 nixos/tests/nixos-secrets/collect-secrets-scripts.nix
 delete mode 100644 nixos/tests/nixos-vars/basic-generators/config/backend.nix
 delete mode 100644 nixos/tests/nixos-vars/basic-generators/config/config1.nix
 delete mode 100644 nixos/tests/nixos-vars/basic-generators/config/config2.nix
 delete mode 100644 nixos/tests/nixos-vars/basic-generators/default.nix
 delete mode 100644 nixos/tests/nixos-vars/collect-vars-scripts.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/.gitignore
 create mode 100644 pkgs/by-name/ni/nixos-secrets/README.md
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/default.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/flake/flake.lock
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/package.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__init__.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__main__.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/args.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/error.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/gc.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/src/pyproject.toml
 delete mode 100644 pkgs/by-name/ni/nixos-vars/README.md
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/default.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/key-host.txt
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config/key-target.txt
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/package.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/__init__.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/pyproject.toml

diff --git a/nixos/modules/security/secrets.nix b/nixos/modules/security/secrets.nix
new file mode 100644
index 000000000000..027193e39c2e
--- /dev/null
+++ b/nixos/modules/security/secrets.nix
@@ -0,0 +1,350 @@
+{ lib, config, ... }:
+let
+  # A name containing only "safe" characters that we allow passing to the
+  # backends.
+  #
+  # Note that we often default options of type `safeName` to Nix attribute
+  # names. For example,
+  # ```
+  # secrets.generators."foo bar" = {}
+  # ```
+  # will implicitly set `secrets.generators."foo bar".name = "foo bar"`. This is
+  # bad, because the error will get a confusing error coming from the wrong
+  # place. In the future, it might be worth creating a modified version of
+  # `attrsOf` that does not have this issue, although the added complexity is
+  # not worth it right now.
+  safeName =
+    of:
+    lib.types.addCheck lib.types.str (
+      s:
+      if lib.strings.match "[a-zA-Z0-9:_\\.-]*" s == null then
+        throw "Name '${toString s}' is not a valid ${of} name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
+      else
+        true
+    );
+  cfg = config.secrets;
+
+  deferredPackage =
+    description:
+    lib.mkOption {
+      inherit description;
+      type = lib.types.functionTo lib.types.pathInStore;
+      example = pkgs: pkgs.writeShellScript "example" "echo 'Hi!'";
+    };
+
+  nullableDeferredPackage =
+    description:
+    lib.mkOption {
+      inherit description;
+      type = lib.types.nullOr (lib.types.functionTo lib.types.pathInStore);
+      example = pkgs: pkgs.writeShellScript "example" "echo 'Hi!'";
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
+          default = name;
+        };
+
+        get = nullableDeferredPackage ''
+          Given $1=gen_name and $2=file_name, the script retrieves the
+          respective secret to $out.
+        '';
+
+        set = deferredPackage ''
+          Given $1=gen_name and $2=file_name, the script retrieves the
+          respective secret from $in and stores it in the appropriate location.
+        '';
+
+        exists = deferredPackage ''
+          Given $1=gen_name and $2=file_name, the script exists with status
+          code 0 if the secret exists, and with status code 42 otherwise.
+
+          This script must not perform side effects.
+        '';
+
+        delete = nullableDeferredPackage ''
+          Given $1=gen_name and $2=file_name, the script deletes the respective
+          secret if it does exist.
+        '';
+
+        list = nullableDeferredPackage ''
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
+        fixup = nullableDeferredPackage ''
+          This script will be run on every invocation of the CLI's generator
+          command. Given $1=file_list in the same format used by `list`, the
+          script performs any necessary updates to the secrets' files (e.g.
+          rekeying encrypted secrets). This script can perform side effects,
+          but must be idempotent.
+        '';
+
+        deploy.remote = nullableDeferredPackage ''
+          Deploys every available file to the given machine. The list of files
+          to deploy is provided as $1 in the same format used by `list`. Any
+          additional information required by the deploy script can be provided
+          by the user through environment variables.
+        '';
+
+        deploy.local = nullableDeferredPackage ''
+          Deploys every available file to the machine with system root mounted
+          at $1=system_root. The list of files to deploy is provided as $2 in
+          the same format used by `list`. This is useful for fresh installs
+          from environments live live CDs, where the target system is not yet
+          up and running (even if nixos-install has successfully completed).
+        '';
+
+        fileModule = lib.mkOption {
+          type = lib.types.deferredModule;
+          internal = true;
+          default = { };
+          description = ''
+            A module to be imported in every
+            secrets.generators.<name>.files.<name> submodule. Used by backends to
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
+          type = safeName "file";
+          default = name;
+          defaultText = "Name of the file";
+        };
+
+        path = lib.mkOption {
+          description = "Path to the generated file; usually set by the backend";
+          type = lib.types.path;
+        };
+
+        local = lib.mkOption {
+          description = ''
+            Files with this flag will not be included in the file list passed to
+            the `deploy` script.
+          '';
+          type = lib.types.bool;
+          default = false;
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
+      options = {
+        name = lib.mkOption {
+          description = ''
+            The name of the generator.
+            This name will be used to refer to the generator in other generators.
+          '';
+          type = safeName "generator";
+          default = name;
+          defaultText = "Name of the generator";
+        };
+
+        prompts = lib.mkOption {
+          description = ''
+            A list of prompts this generator will have at its disposal.
+          '';
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+        };
+
+        dependencies = lib.mkOption {
+          description = ''
+            A list of other generators this generator should be able to read the
+            output(s) of.
+          '';
+          type = lib.types.listOf (safeName "generator");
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
+        script = deferredPackage ''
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
+          type = lib.types.str;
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
+          default = name;
+        };
+
+        script = deferredPackage ''
+          Given $1=prompt_type, $2=prompt_label, and optionally
+          $3=prompt_description, the script runs the prompt by the user, then
+          saves respective value to $out.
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
+          description = "The name generators can use to refer to this prompt.";
+          type = lib.types.str;
+          default = name;
+        };
+
+        label = lib.mkOption {
+          description = "The label to attach to the prompt.";
+          type = lib.types.str;
+          default = name;
+        };
+
+        description = lib.mkOption {
+          description = ''
+            An optional longer description of the prompted value.
+          '';
+          type = lib.types.nullOr lib.types.str;
+          default = null;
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
+          type = lib.types.str;
+          description = "The backend responsible for handling this prompt.";
+          default = cfg.defaultPromptBackend;
+        };
+      };
+    }
+  );
+in
+{
+  options.secrets = {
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
+        A set of generators that are each expected to produce a set of files
+        under a directory. Generators can produce files using a script,
+        possibly referencing values produced by other generators and user
+        input.
+      '';
+      default = { };
+      type = lib.types.attrsOf generatorModule;
+    };
+
+    defaultGeneratorBackend = lib.mkOption {
+      description = ''
+        The default backend to use for generators that do not specify one.
+      '';
+      type = lib.types.str;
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
+      type = lib.types.str;
+    };
+  };
+}
diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
deleted file mode 100644
index bdbaaa52f865..000000000000
--- a/nixos/modules/security/vars.nix
+++ /dev/null
@@ -1,350 +0,0 @@
-{ lib, config, ... }:
-let
-  # A name containing only "safe" characters that we allow passing to the
-  # backends.
-  #
-  # Note that we often default options of type `safeName` to Nix attribute names.
-  # For example,
-  # ```
-  # vars.generators."foo bar" = {}
-  # ```
-  # will implicitly `vars.generators."foo bar".name = "foo bar"`. This is bad,
-  # because the error will get a confusing error coming from the wrong place.
-  # In the future, it might be worth creating a modified version of `attrsOf`
-  # that does not have this issue, although the added complexity is not worth
-  # it right now.
-  safeName =
-    of:
-    lib.types.addCheck lib.types.str (
-      s:
-      if lib.strings.match "[a-zA-Z0-9:_\\.-]*" s == null then
-        throw "Name '${toString s}' is not a valid ${of} name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
-      else
-        true
-    );
-  cfg = config.vars;
-
-  deferredPackage =
-    description:
-    lib.mkOption {
-      inherit description;
-      type = lib.types.functionTo lib.types.pathInStore;
-      example = pkgs: pkgs.writeShellScript "example" "echo 'Hi!'";
-    };
-
-  nullableDeferredPackage =
-    description:
-    lib.mkOption {
-      inherit description;
-      type = lib.types.nullOr (lib.types.functionTo lib.types.pathInStore);
-      example = pkgs: pkgs.writeShellScript "example" "echo 'Hi!'";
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
-          default = name;
-        };
-
-        get = nullableDeferredPackage ''
-          Given $1=gen_name and $2=file_name, the script retrieves the
-          respective secret to $out.
-        '';
-
-        set = deferredPackage ''
-          Given $1=gen_name and $2=file_name, the script retrieves the
-          respective secret from $in and stores it in the appropriate location.
-        '';
-
-        exists = deferredPackage ''
-          Given $1=gen_name and $2=file_name, the script exists with status
-          code 0 if the secret exists, and with status code 42 otherwise.
-
-          This script must not perform side effects.
-        '';
-
-        delete = nullableDeferredPackage ''
-          Given $1=gen_name and $2=file_name, the script deletes the respective
-          secret if it does exist.
-        '';
-
-        list = nullableDeferredPackage ''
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
-        fixup = nullableDeferredPackage ''
-          This script will be run on every invocation of the CLI's generator
-          command. Given $1=file_list in the same format used by `list`, the
-          script performs any necessary updates to the secrets' files (e.g.
-          rekeying encrypted secrets). This script can perform side effects,
-          but must be idempotent.
-        '';
-
-        deploy.remote = nullableDeferredPackage ''
-          Deploys every available file to the given machine. The list of files
-          to deploy is provided as $1 in the same format used by `list`. Any
-          additional information required by the deploy script can be provided
-          by the user through environment variables.
-        '';
-
-        deploy.local = nullableDeferredPackage ''
-          Deploys every available file to the machine with system root mounted
-          at $1=system_root. The list of files to deploy is provided as $2 in
-          the same format used by `list`. This is useful for fresh installs
-          from environments live live CDs, where the target system is not yet
-          up and running (even if nixos-install has successfully completed).
-        '';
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
-          type = safeName "file";
-          default = name;
-          defaultText = "Name of the file";
-        };
-
-        path = lib.mkOption {
-          description = "Path to the generated file; usually set by the backend";
-          type = lib.types.path;
-        };
-
-        local = lib.mkOption {
-          description = ''
-            Files with this flag will not be included in the file list passed to
-            the `deploy` script.
-          '';
-          type = lib.types.bool;
-          default = false;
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
-      options = {
-        name = lib.mkOption {
-          description = ''
-            The name of the generator.
-            This name will be used to refer to the generator in other generators.
-          '';
-          type = safeName "generator";
-          default = name;
-          defaultText = "Name of the generator";
-        };
-
-        prompts = lib.mkOption {
-          description = ''
-            A list of prompts this generator will have at its disposal.
-          '';
-          type = lib.types.listOf lib.types.str;
-          default = [ ];
-        };
-
-        dependencies = lib.mkOption {
-          description = ''
-            A list of other generators this generator should be able to read the
-            output(s) of.
-          '';
-          type = lib.types.listOf (safeName "generator");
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
-        script = deferredPackage ''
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
-          type = lib.types.str;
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
-          default = name;
-        };
-
-        script = deferredPackage ''
-          Given $1=prompt_type, $2=prompt_label, and optionally
-          $3=prompt_description, the script runs the prompt by the user, then
-          saves respective value to $out.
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
-          description = "The name generators can use to refer to this prompt.";
-          type = lib.types.str;
-          default = name;
-        };
-
-        label = lib.mkOption {
-          description = "The label to attach to the prompt.";
-          type = lib.types.str;
-          default = name;
-        };
-
-        description = lib.mkOption {
-          description = ''
-            An optional longer description of the prompted value.
-          '';
-          type = lib.types.nullOr lib.types.str;
-          default = null;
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
-          type = lib.types.str;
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
-        A set of generators that are each expected to produce a set of files
-        under a directory. Generators can produce files using a script,
-        possibly referencing values produced by other generators and user
-        input.
-      '';
-      default = { };
-      type = lib.types.attrsOf generatorModule;
-    };
-
-    defaultGeneratorBackend = lib.mkOption {
-      description = ''
-        The default backend to use for generators that do not specify one.
-      '';
-      type = lib.types.str;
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
-      type = lib.types.str;
-    };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 77d36ff42eb9..b7c127d5bc2d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1307,7 +1307,7 @@ in
   nixos-rebuild-target-host = runTest {
     imports = [ ./nixos-rebuild-target-host.nix ];
   };
-  nixos-vars-basic-generators = runTest ./nixos-vars/basic-generators;
+  nixos-secrets-basic-generators = runTest ./nixos-secrets/basic-generators;
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixpkgs-config-allow-unfree =
     pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix
diff --git a/nixos/tests/nixos-secrets/basic-generators/config/backend.nix b/nixos/tests/nixos-secrets/basic-generators/config/backend.nix
new file mode 100644
index 000000000000..3758eaad2f0b
--- /dev/null
+++ b/nixos/tests/nixos-secrets/basic-generators/config/backend.nix
@@ -0,0 +1,93 @@
+{ lib, ... }:
+let
+  noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
+  rootHost = "/tmp/secrets-demo";
+  rootTarget = "/tmp/secrets-demo"; # Absolute in the context of the target system!
+  mkBackendScript =
+    name: text: pkgs:
+    pkgs.writeScript name ''
+      #!/bin/sh
+      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+      ${text}
+    '';
+in
+{
+  secrets = {
+    defaultPromptBackend = "example";
+
+    # Non-interactive backend
+    promptBackends.example.script = mkBackendScript "prompt" ''
+      out=''${out:?} # Make shellcheck happy
+      echo -n "placeholder" > "$out"
+    '';
+
+    defaultGeneratorBackend = "example";
+    generatorBackends.example = {
+      get = mkBackendScript "get" ''
+        out=''${out:?} # Make shellcheck happy
+        cat ${rootHost}/generators/"$1"/files/"$2" > "$out"
+      '';
+      set = mkBackendScript "set" ''
+        in=''${in:?} # Make shellcheck happy
+        mkdir -p ${rootHost}/generators/"$1"/files/
+        cat "$in" > ${rootHost}/generators/"$1"/files/"$2"
+      '';
+      exists = mkBackendScript "exists" ''
+        if [[ ! -f ${rootHost}/generators/"$1"/files/"$2" ]]; then
+          exit 42
+        fi
+      '';
+      delete = mkBackendScript "delete" ''
+        rm -rf ${rootHost}/generators/"$1"/files/"$2"
+      '';
+      list = mkBackendScript "list" ''
+        if [[ -d "${rootHost}/generators" ]]; then
+          for generator in "${rootHost}/generators"/*; do
+            [[ -d "$generator" ]] || continue
+            files="$generator/files"
+            [[ -d "$files" ]] || continue
+            for file in "$files"/*; do
+              [[ -e "$file" ]] || continue
+              echo "$(basename "$generator") $(basename "$file")"
+            done
+          done
+        fi
+      '';
+
+      fixup = noop;
+
+      deploy.remote = mkBackendScript "deploy-remote" ''
+        echo "Not implemented :(" 1>&2
+        exit 1
+      '';
+
+      deploy.local = mkBackendScript "deploy-local" ''
+        if [[ ! -d "$1" ]]; then
+          echo "System root not found" 1>&2
+          exit 1
+        fi
+
+        rm -rf "$1/${rootTarget}"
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
diff --git a/nixos/tests/nixos-secrets/basic-generators/config/config1.nix b/nixos/tests/nixos-secrets/basic-generators/config/config1.nix
new file mode 100644
index 000000000000..17611d6766f1
--- /dev/null
+++ b/nixos/tests/nixos-secrets/basic-generators/config/config1.nix
@@ -0,0 +1,40 @@
+{ lib, modulesPath, ... }:
+{
+  imports = [
+    ./backend.nix
+    "${modulesPath}/security/secrets.nix"
+  ];
+
+  secrets = {
+    prompts.example.description = "Your name";
+
+    generators.example = {
+      prompts = [ "example" ];
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hewwo $(cat "$prompts/example")!" > $out/example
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
diff --git a/nixos/tests/nixos-secrets/basic-generators/config/config2.nix b/nixos/tests/nixos-secrets/basic-generators/config/config2.nix
new file mode 100644
index 000000000000..c7725083c5d2
--- /dev/null
+++ b/nixos/tests/nixos-secrets/basic-generators/config/config2.nix
@@ -0,0 +1,42 @@
+{ lib, modulesPath, ... }:
+{
+  imports = [
+    ./backend.nix
+    "${modulesPath}/security/secrets.nix"
+  ];
+
+  secrets = {
+    prompts.example.description = "Your name";
+
+    generators."different attribute name" = {
+      name = "example"; # This should be used instead!
+      prompts = [ "example" ];
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hewwo $(cat "$prompts/example")!!" > $out/example
+        '';
+    };
+
+    generators.derived = {
+      dependencies = [ "example" ];
+      files.derived2 = { };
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
+
+          cat $in/example/example | cowsay > $out/derived2
+        '';
+    };
+  };
+}
diff --git a/nixos/tests/nixos-secrets/basic-generators/default.nix b/nixos/tests/nixos-secrets/basic-generators/default.nix
new file mode 100644
index 000000000000..4233c5ce6c01
--- /dev/null
+++ b/nixos/tests/nixos-secrets/basic-generators/default.nix
@@ -0,0 +1,53 @@
+{
+  name = "nixos-secrets-basic-generators";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
+      environment.systemPackages = [ pkgs.nixos-secrets ];
+      environment.etc."nixos".source = ./config;
+
+      system.extraDependencies = [
+        (import ../collect-secrets-scripts.nix {
+          inherit pkgs;
+          configuration = ./config/config1.nix;
+        })
+        (import ../collect-secrets-scripts.nix {
+          inherit pkgs;
+          configuration = ./config/config2.nix;
+        })
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    # We ensure this works even if there's nothing there to garbage collect
+    machine.succeed("nixos-secrets collect-garbage -f /etc/nixos/config1.nix")
+    machine.succeed("nixos-secrets generate -f /etc/nixos/config1.nix")
+    t.assertEqual("Hewwo placeholder!", machine.succeed("cat /tmp/secrets-demo/generators/example/files/example").strip())
+    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/secrets-demo/generators/derived/files/derived"))
+
+    machine.succeed("nixos-secrets collect-garbage -f /etc/nixos/config2.nix")
+    machine.succeed("test ! -f /tmp/secrets-demo/generators/derived/files/derived")
+
+    machine.succeed("nixos-secrets generate -f /etc/nixos/config2.nix")
+    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/secrets-demo/generators/derived/files/derived2"))
+
+    # Should be a no-op
+    machine.succeed("nixos-secrets collect-garbage -f /etc/nixos/config2.nix ")
+
+    # "derived" depends on "example"
+    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nixos-secrets generate -f /etc/nixos/config2.nix -g derived"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nixos-secrets generate -f /etc/nixos/config2.nix -g example"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nixos-secrets generate -f /etc/nixos/config2.nix -g example -g derived"))
+
+    machine.succeed("mkdir /tmp/system")
+    machine.succeed("nixos-secrets deploy -l /tmp/system -f /etc/nixos/config2.nix")
+    t.assertIn("Hewwo placeholder!!", machine.succeed("cat /tmp/system/tmp/secrets-demo/example/example"))
+    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/secrets-demo/derived/derived2"))
+
+    # We haven't yet implemented this!
+    machine.fail("nixos-secrets deploy -f /etc/nixos/config2.nix")
+  '';
+}
diff --git a/nixos/tests/nixos-secrets/collect-secrets-scripts.nix b/nixos/tests/nixos-secrets/collect-secrets-scripts.nix
new file mode 100644
index 000000000000..05a4c878ef03
--- /dev/null
+++ b/nixos/tests/nixos-secrets/collect-secrets-scripts.nix
@@ -0,0 +1,32 @@
+# The secrets CLI needs to call Nix at runtime. This would usually fail inside a
+# NixOS test, as the VM has no network access.
+#
+# This module takes a NixOS configuration, collects every secrets-related
+# derivation, and returns their combined closures. Said closure can later be
+# added to `system.extraDependencies`.
+{ pkgs, configuration }:
+let
+  inherit (pkgs) lib;
+  evaluated = pkgs.nixos-secrets.jsonify {
+    inherit configuration;
+    pkgsHost = pkgs;
+    pkgsTarget = pkgs;
+  };
+  derivations = [
+    (lib.mapAttrsToList (_: x: [
+      x.delete
+      x.deploy.local
+      x.deploy.remote
+      x.exists
+      x.fixup
+      x.get
+      x.list
+      x.set
+    ]) evaluated.generatorBackends)
+    (lib.mapAttrsToList (_: x: x.script) evaluated.promptBackends)
+    (lib.mapAttrsToList (_: x: x.script) evaluated.generators)
+  ];
+in
+pkgs.closureInfo {
+  rootPaths = lib.lists.filter (x: x != null) (lib.lists.flatten derivations);
+}
diff --git a/nixos/tests/nixos-vars/basic-generators/config/backend.nix b/nixos/tests/nixos-vars/basic-generators/config/backend.nix
deleted file mode 100644
index 443055e6bb98..000000000000
--- a/nixos/tests/nixos-vars/basic-generators/config/backend.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ lib, ... }:
-let
-  noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
-  rootHost = "/tmp/vars-demo";
-  rootTarget = "/tmp/vars-demo"; # Absolute in the context of the target system!
-  mkBackendScript =
-    name: text: pkgs:
-    pkgs.writeScript name ''
-      #!/bin/sh
-      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-      ${text}
-    '';
-in
-{
-  vars = {
-    defaultPromptBackend = "example";
-
-    # Non-interactive backend
-    promptBackends.example.script = mkBackendScript "prompt" ''
-      out=''${out:?} # Make shellcheck happy
-      echo -n "placeholder" > "$out"
-    '';
-
-    defaultGeneratorBackend = "example";
-    generatorBackends.example = {
-      get = mkBackendScript "get" ''
-        out=''${out:?} # Make shellcheck happy
-        cat ${rootHost}/generators/"$1"/files/"$2" > "$out"
-      '';
-      set = mkBackendScript "set" ''
-        in=''${in:?} # Make shellcheck happy
-        mkdir -p ${rootHost}/generators/"$1"/files/
-        cat "$in" > ${rootHost}/generators/"$1"/files/"$2"
-      '';
-      exists = mkBackendScript "exists" ''
-        if [[ ! -f ${rootHost}/generators/"$1"/files/"$2" ]]; then
-          exit 42
-        fi
-      '';
-      delete = mkBackendScript "delete" ''
-        rm -rf ${rootHost}/generators/"$1"/files/"$2"
-      '';
-      list = mkBackendScript "list" ''
-        if [[ -d "${rootHost}/generators" ]]; then
-          for generator in "${rootHost}/generators"/*; do
-            [[ -d "$generator" ]] || continue
-            files="$generator/files"
-            [[ -d "$files" ]] || continue
-            for file in "$files"/*; do
-              [[ -e "$file" ]] || continue
-              echo "$(basename "$generator") $(basename "$file")"
-            done
-          done
-        fi
-      '';
-
-      fixup = noop;
-
-      deploy.remote = mkBackendScript "deploy-remote" ''
-        echo "Not implemented :(" 1>&2
-        exit 1
-      '';
-
-      deploy.local = mkBackendScript "deploy-local" ''
-        if [[ ! -d "$1" ]]; then
-          echo "System root not found" 1>&2
-          exit 1
-        fi
-
-        rm -rf "$1/${rootTarget}"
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
diff --git a/nixos/tests/nixos-vars/basic-generators/config/config1.nix b/nixos/tests/nixos-vars/basic-generators/config/config1.nix
deleted file mode 100644
index 0c8a0cce7e55..000000000000
--- a/nixos/tests/nixos-vars/basic-generators/config/config1.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, modulesPath, ... }:
-{
-  imports = [
-    ./backend.nix
-    "${modulesPath}/security/vars.nix"
-  ];
-
-  vars = {
-    prompts.example.description = "Your name";
-
-    generators.example = {
-      prompts = [ "example" ];
-      files.example = { };
-      script =
-        pkgs:
-        pkgs.writeScript "gen-example" ''
-          #!/bin/sh
-          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          echo "Hewwo $(cat "$prompts/example")!" > $out/example
-        '';
-    };
-
-    generators.derived = {
-      dependencies = [ "example" ];
-      files.derived = { };
-      script =
-        pkgs:
-        pkgs.writeScript "gen-derived" ''
-          #!/bin/sh
-          export PATH="${
-            lib.makeBinPath [
-              pkgs.coreutils
-              pkgs.cowsay
-            ]
-          }"
-          cat $in/example/example | cowsay > $out/derived
-        '';
-    };
-  };
-}
diff --git a/nixos/tests/nixos-vars/basic-generators/config/config2.nix b/nixos/tests/nixos-vars/basic-generators/config/config2.nix
deleted file mode 100644
index 9ca000b01c96..000000000000
--- a/nixos/tests/nixos-vars/basic-generators/config/config2.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, modulesPath, ... }:
-{
-  imports = [
-    ./backend.nix
-    "${modulesPath}/security/vars.nix"
-  ];
-
-  vars = {
-    prompts.example.description = "Your name";
-
-    generators."different attribute name" = {
-      name = "example"; # This should be used instead!
-      prompts = [ "example" ];
-      files.example = { };
-      script =
-        pkgs:
-        pkgs.writeScript "gen-example" ''
-          #!/bin/sh
-          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          echo "Hewwo $(cat "$prompts/example")!!" > $out/example
-        '';
-    };
-
-    generators.derived = {
-      dependencies = [ "example" ];
-      files.derived2 = { };
-      script =
-        pkgs:
-        pkgs.writeScript "gen-derived" ''
-          #!/bin/sh
-          export PATH="${
-            lib.makeBinPath [
-              pkgs.coreutils
-              pkgs.cowsay
-            ]
-          }"
-
-          cat $in/example/example | cowsay > $out/derived2
-        '';
-    };
-  };
-}
diff --git a/nixos/tests/nixos-vars/basic-generators/default.nix b/nixos/tests/nixos-vars/basic-generators/default.nix
deleted file mode 100644
index eebba2b4d0e4..000000000000
--- a/nixos/tests/nixos-vars/basic-generators/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  name = "nixos-vars-basic-generators";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
-      environment.systemPackages = [ pkgs.nixos-vars ];
-      environment.etc."nixos".source = ./config;
-
-      system.extraDependencies = [
-        (import ../collect-vars-scripts.nix {
-          inherit pkgs;
-          configuration = ./config/config1.nix;
-        })
-        (import ../collect-vars-scripts.nix {
-          inherit pkgs;
-          configuration = ./config/config2.nix;
-        })
-      ];
-    };
-
-  testScript = ''
-    machine.wait_for_unit("default.target")
-    # We ensure this works even if there's nothing there to garbage collect
-    machine.succeed("nixos-vars collect-garbage -f /etc/nixos/config1.nix")
-    machine.succeed("nixos-vars generate -f /etc/nixos/config1.nix")
-    t.assertEqual("Hewwo placeholder!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
-    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
-
-    machine.succeed("nixos-vars collect-garbage -f /etc/nixos/config2.nix")
-    machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
-
-    machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix")
-    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
-
-    # Should be a no-op
-    machine.succeed("nixos-vars collect-garbage -f /etc/nixos/config2.nix ")
-
-    # "derived" depends on "example"
-    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix -g derived"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix -g example"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
-
-    machine.succeed("mkdir /tmp/system")
-    machine.succeed("nixos-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
-    t.assertIn("Hewwo placeholder!!", machine.succeed("cat /tmp/system/tmp/vars-demo/example/example"))
-    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/vars-demo/derived/derived2"))
-
-    # We haven't yet implemented this!
-    machine.fail("nixos-vars deploy -f /etc/nixos/config2.nix")
-  '';
-}
diff --git a/nixos/tests/nixos-vars/collect-vars-scripts.nix b/nixos/tests/nixos-vars/collect-vars-scripts.nix
deleted file mode 100644
index a7ce2013ba39..000000000000
--- a/nixos/tests/nixos-vars/collect-vars-scripts.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-# The vars CLI needs to call Nix at runtime. This would usually fail inside a
-# NixOS test, as the VM has no network access.
-#
-# This module takes a NixOS configuration, collects every vars-related
-# derivation, and returns their combined closures. Said closure can later be
-# added to `system.extraDependencies`.
-{ pkgs, configuration }:
-let
-  inherit (pkgs) lib;
-  evaluated = pkgs.nixos-vars.jsonify {
-    inherit configuration;
-    pkgsHost = pkgs;
-    pkgsTarget = pkgs;
-  };
-  derivations = [
-    (lib.mapAttrsToList (_: x: [
-      x.delete
-      x.deploy.local
-      x.deploy.remote
-      x.exists
-      x.fixup
-      x.get
-      x.list
-      x.set
-    ]) evaluated.generatorBackends)
-    (lib.mapAttrsToList (_: x: x.script) evaluated.promptBackends)
-    (lib.mapAttrsToList (_: x: x.script) evaluated.generators)
-  ];
-in
-pkgs.closureInfo {
-  rootPaths = lib.lists.filter (x: x != null) (lib.lists.flatten derivations);
-}
diff --git a/pkgs/by-name/ni/nixos-secrets/.gitignore b/pkgs/by-name/ni/nixos-secrets/.gitignore
new file mode 100644
index 000000000000..bee8a64b79a9
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/.gitignore
@@ -0,0 +1 @@
+__pycache__
diff --git a/pkgs/by-name/ni/nixos-secrets/README.md b/pkgs/by-name/ni/nixos-secrets/README.md
new file mode 100644
index 000000000000..1b06a6ba5b2d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/README.md
@@ -0,0 +1,287 @@
+# NixOS-secrets
+
+NixOS-secrets is meant to provide a unified interface secret handling tools similar to [agenix](https://github.com/ryantm/agenix) and [sops-nix](https://github.com/mic92/sops-nix) can be built around.
+
+## Generators and files
+
+A _generator_ represents a collection of secret files, usually generated by a script. In case the generation is not meant to be done programmatically, the files can also be imported manually via the CLI's `--set` flag (more on this later (TODO)).
+
+The secrets associated with each generator must be handled by a _backend_. A single `nixos-secrets` configuration can contain multiple backends.
+
+There are many ways to provide a nixos-secrets configuration to the CLI, but for now we'll start with the most basic. That is, by using the provided [NixOS module](../../../../nixos/modules/security/secrets.nix). Since `nixos-secrets` is still in its early stages, the module must be imported manually:
+
+```nix
+{ modulesPath, ... }:
+{
+  imports = [ "${modulesPath}/security/secrets.nix" ];
+}
+```
+
+Here's how a basic generator might look like:
+
+```nix
+{
+  secrets.generators.example = {
+    backend = "plain";
+    files.example = { };
+    script =
+      pkgs:
+      pkgs.writeScript "gen-example" ''
+        #!/bin/sh
+        echo "Hewwo world!" > "$out/example"
+      '';
+  };
+}
+```
+
+For now, think of the backend field as a black box. We'll go over how backends work a bit later.
+
+One important thing to note is that we didn't directly set `script` to the path of a script. Indeed, we instead created a function from a package set to the given script. This might seem a bit odd at first — don't NixOS modules already have access to `pkgs` via the module system? They do! Still, the generator scripts might need to run on a different architecture than the one the NixOS system is about to be deployed to. As a result, scripts must use the package set they are given as an argument.
+
+Scripts (be it generator or backend scripts) can be written in any language. Throughout this document we will be mostly using Bash, although that's not a hard requirement for using `nixos-secrets`.
+
+### Generating secrets using the CLI
+
+The CLI accepts a few different kinds of inputs. The two most important ones are `--file` and `--flake`. We'll be using the former in this document. To generate the secret described above, one can use the `generate` command:
+
+```
+$ nixos-secrets generate -f /path/to/config
+Rebuild order:
+- 'example' (file 'example' is missing)
+Evaluating prompts:
+Generating 'example'
+Successfully (re)run 1 generator(s).
+Running fixup scripts:
+- 'example' (1 files)
+```
+
+Note that this will do nothing on further re-runs! To force a generator to be re-run, one can use the `-g` flag:
+
+```
+$ nixos-secrets generate -f /path/to/config -g example
+Rebuild order:
+- 'example' (forced)
+Evaluating prompts:
+Generating 'example'
+Successfully (re)run 1 generator(s).
+Running fixup scripts:
+- 'example' (1 files)
+```
+
+### Generator dependencies
+
+Generators can depend on other generators. The inputs for a given generator will be available in the `$in` directory for the respective script. For example:
+
+```nix
+{
+  secrets.generators.derived = {
+    dependencies = [ "example" ];
+    files.derived = { };
+    script =
+      pkgs:
+      pkgs.writeScript "gen-derived" ''
+        #!/bin/sh
+        export PATH="${
+          lib.makeBinPath [
+            pkgs.coreutils
+            pkgs.cowsay
+          ]
+        }"
+
+        cat $in/example/example | cowsay > $out/derived
+      '';
+  };
+}
+```
+
+Note that we did not manually specify a backend this time! In such scenarios, the module will automatically use the `secrets.defaultGeneratorBackend` backend. Running the CLI should generate the new secret:
+
+```
+$ nixos-secrets generate -f /path/to/config
+Rebuild order:
+- Skipping 'example'
+- 'derived' (file 'derived' is missing)
+Evaluating prompts:
+Successfully (re)run 1 generator(s).
+Running fixup scripts:
+- 'example' (1 files)
+- 'derived' (1 files)
+```
+
+## Prompts
+
+It is often useful for generators to allow human (or otherwise external) input. This can be achieved using _prompts_. As for generators, prompts are also provided by a set of customizable backends:
+
+```nix
+{
+  secrets = {
+    prompts.name = {
+      label = "Your name";
+      description = "The person to address the greeting to";
+      type = "line";
+      backend = "plain";
+    };
+
+    generators.example = {
+      files.example = { };
+      prompts = [ "name" ];
+      script =
+        pkgs:
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hi! My name is $(cat "$prompts/name")." > "$out/example"
+        '';
+    };
+  };
+}
+```
+
+Running the above through the CLI (with the `-g` flag!) will ask the user to type in their name. Note that a prompt backend could choose to return data from any external source, be it a hard-coded string (for testing) or some kind of GUI.
+
+### Prompt backends
+
+Before jumping in to the more complex idea of generator backends, we'll go over how one can specify prompt backends:
+
+```nix
+{
+  secrets.promptBackends.plain.script =
+    pkgs:
+    pkgs.writeScript "simple-prompt" ''
+      #!/bin/sh
+      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+
+      prompt="$2"
+      if [[ ! -z "$3" ]]; then
+        prompt="$prompt ($3)"
+      fi
+
+      if [[ "$1" == "line" ]]; then
+        read -rp "$prompt: " text
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "hidden" ]]; then
+        read -srp "$prompt: " text
+        echo ""
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "multiline" ]]; then
+        echo "<$prompt>" > "$out"
+        $EDITOR "$out"
+      else
+        exit 1
+      fi
+    '';
+}
+```
+
+That's about it! The script receives the type of prompt as its first argument, the label of the prompt as the second, and an optional description as the third. One thing to note is that prompt (and by extension, generator) backends will not be sandboxed (unlike generator scripts). Be careful with what backends you pass to the CLI!
+
+## Generator backends
+
+Generator backends are specified in a similar manner to prompt backends:
+
+```nix
+{
+  # For a full example, see the example directory
+  secrets.generatorBackends.plain = {
+    get =
+      pkgs:
+      pkgs.writeScript "secrets-plain-get" ''
+        #!/bin/sh
+        export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+        cat /var/lib/nixos-secrets-plain/generators/"$1"/files/"$2" > "$out"
+      '';
+    # ...
+  };
+}
+```
+
+Unlike prompt backends, generator backends must provide a number of different scripts. The most basic of said scripts are `get` and `set`. The former is given the generator name and the file name as an argument, and must return the content of said backend to `$out`. The CLI needs to be able to access any of the secrets at any point in order for generator dependencies to work out. The `get` script can be omitted as long as the backend is never used as a dependency for another generator.
+
+The `set` script, on the other hand, is mandatory. As with the `get` script, the `set` script is given a generator name and a file name as an argument, together with a secret at `$in`, and is responsible for saving said secret for later.
+
+The CLI also needs to know when it actually needs to run the various scripts. For this, a backend must support the `exists` script. This script is given a generator name and a file name as an argument, and must exit with code `0` if the file exists or `42` otherwise (actual code TBD). The `exists` script must perform no side effects (bad things might happen otherwise!).
+
+### Garbage collection
+
+The user might remove generators from their configuration, yet the respective secrets will still exist on disk. The CLI offers the `collect-garbage` command for handling this exact scenario. In order to support garbage collection, a backend must provide the `list` and `delete` scripts.
+
+The `delete` script is given a generator and a file name as an argument, and must delete the given file (you might notice a theme here).
+
+The `list` argument must print (to standard out) a list of every file it currently finds on disk (or in the cloud, or wherever the secrets are stored). The format of the output goes as follows: every line contains a space separated list where the first element is the generator name, and the second element is the file name (_not_ the full file path!). For example, the output of `list` could look like this:
+
+```txt
+gen-foo file-1
+gen-foo file-2
+gen-bar file-3
+gen-goo file-4
+```
+
+These operations are not difficult to implement for in the easy case of managing a single machine. One thing to note is that backends might want to share secrets across multiple machines. The aforementioned `list` command must then only return secrets related to the given machine/configuration! (otherwise the CLI will ask the backend to delete every one of the files it finds in the list but not in the given machine/configuration).
+
+### Performing automatic updates
+
+Backends might need to perform maintenance work on the secret files on disk. Think re-keying when using `age` keys and a new recipient is added, or perhaps rotating API keys when storing the secrets remotely. A backend can provide a `fixup` script, which will be run after each `generate` command (even if the generator & file in question has not changed this run!). Said script can perform side effects, yet must remain idempotent. The script is expected to perform the necessary updates to every file within a single invocation, and is given a list of files to act on as argument, in the same format as the output of the `list` script.
+
+### Deployment
+
+Backends can also provide `deploy.local` and `deploy.remote` scripts. Note that each secret file has a `local` flag that is off by default. Users can choose to disable deployment for any of their secrets by setting said flag to `true`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
+
+The names of the two scripts might give away their intended purpose. The former is meant for deploying the secrets to a system that has its system root mounted to the current machine's filesystem and will therefore receive a path to the system root as its first argument. The latter is meant for deploying to fully remote systems.
+
+The former will usually receive `/` as its first argument (when deploying to the current machine), although this is not always the case. For example, consider a live CD where `nixos-install` has finished running, yet the newly constructed machine is not currently running (and thus cannot be accessible over SSH or whatnot).
+
+Both scripts receive a list of secrets to deploy, via standard input. The list is given in the same format used for the output of the `list` script (although the actual content might of course be different). Deployment scripts break the pattern of taking in a generator and a file name as arguments. This is because batched operations are preferred in scenarios like that of a person using passphrase-protected SSH keys or touch-protected hardware keys.
+
+### Output paths
+
+Last but not least, backends can set an optional `fileModule` that will be imported by each file corresponding to the given backend. This module is usually responsible for setting the `path` attribute, representing the location the file will be deployed to on the target machine (this can, for example, be referenced from other parts of the given NixOS config).
+
+### Per-backend generator options
+
+Backends will commonly need to define custom per-generator or per-file options. While the latter can already be achieved with the aforementioned `fileModule`, the former needs to currently be done by hand. Since the NixOS module system merges submodules defined in the same location, one can achieve the above as follows:
+
+```nix
+{
+  # Extracted from the age backend
+  options.secrets.generators = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options.age.identity.host = lib.mkOption {
+          default = config.secrets.age.identity.host;
+          type = lib.types.oneOf [
+            lib.types.str
+            lib.types.path
+          ];
+          description = ''
+            Path to the age private key file for decryption on the host machine
+          '';
+        };
+      }
+    );
+  };
+}
+```
+
+## The secrets schema
+
+Earlier on we observed that the secrets CLI can take in NixOS configurations as argument. Of course, this by itself can be read in multiple ways. For example — do the configurations in question need to be evaluated already? If not, where is Nixpkgs taken from?
+
+The CLI does accept pre-evaluated configurations (like one would, for example, expect when using flakes). When given a non-evaluated configuration, the CLI will evaluate it using the Nixpkgs available in the `NIX_PATH`.
+
+Once the configuration is evaluated, the CLI will extract the data it needs into a Nix attrset that can be directly serialized as JSON (this implies the package set-reliant script functions are evaluated with the host package set as an argument, for example) before being taken in by the Python code.
+
+This is done by calling to the so-called [`jsonify.nix`](./nixos_secrets/nix/jsonify.nix) function. If we were to assign a type signature to the aforementioned function, it would look something like this:
+
+```
+jsonify : { config, pkgsDefault ? null, pkgsHost ? null, pkgsTarget ? null } -> SecretsConfiguration
+```
+
+We've already seen what happens if `config` is given to be a (possibly evaluated) NixOS instance. If this function receives a `SecretsConfiguration` as the config argument, then the function will simply return the configuration it is given. This means one can side-step the `jsonify.nix` logic and produce a Nix attrset containing the needed data by whichever means they desire (for example, as part of a tool that's totally disconnected from the NixOS module system). The aforementioned function can (and should) also be called when `pkgsHost` needs to be set to a different architecture than `pkgsTarget`.
+
+TODO: document the `SecretsConfiguration` schema somewhere.
+
+One can also sidestep going through Nix-lang altogether by using the `--json` flag to pass a JSON string satisfying the aforementioned schema
+
+## Available backends
+
+We are currently not planning to ship a production-ready backend alongside the CLI. The goal of the interface is to be lean enough such that anyone can write a simple backend meeting their needs in their language of choice. Still, two (currently somewhat scuffed) example backends can be found in [`example/config`](./example/config)
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix
new file mode 100644
index 000000000000..a7cc421e1b0e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix
@@ -0,0 +1,199 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.secrets.age;
+
+  # This data will get encoded as JSON, and passed to every invocation of the
+  # backend's CLI.
+  ageNixConfig = {
+    generators = lib.pipe config.secrets.generators [
+      (lib.filterAttrs (_: generator: generator.backend == "age"))
+      (lib.mapAttrs (
+        _: generator: {
+          inherit (generator.age) publicKeys;
+          identity = { inherit (generator.age.identity) target host; };
+        }
+      ))
+    ];
+
+    inherit (cfg) hostDirectory targetDirectory;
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
+      raw = pkgs.writers.writePython3Bin "secrets-age-backend" {
+        flakeIgnore = [
+          "W191"
+          "E501"
+        ];
+      } scriptSource;
+    in
+    lib.getExe (
+      pkgs.symlinkJoin {
+        name = "secrets-age-backend";
+        paths = [ raw ];
+        buildInputs = [ pkgs.makeWrapper ];
+        postBuild = ''
+          wrapProgram $out/bin/secrets-age-backend \
+            --set PATH ${cfg.package pkgs}/bin \
+            --add-flags "${ageJSONConfig} ${command}"
+        '';
+      }
+    );
+in
+{
+  options.secrets.age = {
+    package = lib.mkOption {
+      type = lib.types.functionTo lib.types.pathInStore;
+      default = pkgs: pkgs.age;
+      description = "The package to use for the 'age' CLI";
+    };
+
+    hostDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/secrets-ng-ng-age/host/${config.networking.hostName}";
+      description = ''
+        The directory where the age backend will store encrypted variables on the
+        host machine.
+      '';
+    };
+
+    targetDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/secrets-ng-ng-age/target";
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
+
+      example = "/var/lib/nixos-secrets/age.key";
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
+  };
+
+  options.secrets.generators = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options.age = {
+          publicKeys = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = cfg.publicKeys;
+            description = "Age public keys to encrypt to";
+          };
+
+          identity.target = lib.mkOption {
+            default = cfg.identity.target;
+
+            type = lib.types.oneOf [
+              lib.types.str
+              lib.types.path
+            ];
+
+            description = ''
+              Path to the age private key file for decryption on the target
+              machine
+            '';
+          };
+
+          identity.host = lib.mkOption {
+            default = cfg.identity.host;
+
+            type = lib.types.oneOf [
+              lib.types.str
+              lib.types.path
+            ];
+
+            description = ''
+              Path to the age private key file for decryption on the host machine
+            '';
+          };
+        };
+      }
+    );
+  };
+
+  config.secrets.generatorBackends.age = {
+    get = pkgs: ageScript pkgs "get";
+    set = pkgs: ageScript pkgs "set";
+    exists = pkgs: ageScript pkgs "exists";
+    list = pkgs: ageScript pkgs "list";
+    delete = pkgs: ageScript pkgs "delete";
+    fixup = pkgs: ageScript pkgs "fixup";
+    deploy.local = pkgs: ageScript pkgs "deploy-local";
+    deploy.remote = lib.mkIf (cfg.ssh.target != null) (
+      pkgs:
+      pkgs.writeScript "deploy-remote" ''
+        #!/bin/sh
+        set -euo pipefail
+        ${ageScript pkgs "deploy"} | ssh "${cfg.ssh.target}" -i "${cfg.ssh.identity}" '
+          # set -euo pipefail # <- Can't do this; the shell might not be bash :(
+          mkdir -p "${cfg.targetDirectory}.tmp"
+          tar xf - -C "${cfg.targetDirectory}.tmp"
+          mv "${cfg.targetDirectory}.tmp" -T "${cfg.targetDirectory}"
+        '
+      ''
+    );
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py b/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py
new file mode 100644
index 000000000000..e5226390fe48
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py
@@ -0,0 +1,150 @@
+import tempfile
+import sys
+import os
+import subprocess
+import argparse
+import json
+import tarfile
+from pathlib import Path
+
+parser = argparse.ArgumentParser(description="secrets-age-backend")
+parser.add_argument("config")
+
+subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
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
+fixup_parser.add_argument("filelist")
+
+deploy_local_parser = subparsers.add_parser("deploy-local")
+deploy_local_parser.add_argument("system_root", type=Path)
+
+deploy_parser = subparsers.add_parser("deploy")
+
+args = vars(parser.parse_args())
+
+with open(args["config"]) as f:
+    config = json.loads(f.read())
+
+host_directory = Path(config["hostDirectory"])
+target_directory = Path(config["targetDirectory"])
+
+
+def host_secret_path(generator, filename):
+    return host_directory / "generators" / generator / "files" / filename
+
+
+def target_secret_path(generator, filename):
+    return target_directory / generator / filename
+
+
+def list_host_secrets():
+    out = []
+    if host_directory.exists():
+        for generator in host_directory.iterdir():
+            for file in (generator / "files").iterdir():
+                out.append((generator.name, file.name))
+    return out
+
+
+def get_secret(generator, file, out_path):
+    identity = config["generators"][generator]["identity"]["host"]
+    command = [
+        "age",
+        "--decrypt",
+        "--identity",
+        identity,
+        "--output",
+        out_path,
+        host_secret_path(generator, file),
+    ]
+
+    subprocess.run(command, check=True)
+
+
+def set_secret(generator, filename, in_path):
+    out_path = host_secret_path(generator, filename)
+    out_path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+
+    command = ["age", "--encrypt", "--output", out_path]
+    for pub_key in config["generators"][generator]["publicKeys"]:
+        command += ["--recipient", pub_key]
+    command += [in_path]
+
+    subprocess.run(command, check=True)
+
+
+def parse_file_list(lines):
+    pairs = []
+    for line in lines:
+        if not line:
+            continue
+
+        parts = line.strip().split()
+        if len(parts) != 2:
+            raise Exception(f"Malformed file list line: {line}")
+
+        [generator, filename] = parts
+        pairs.append((generator, filename))
+
+    return pairs
+
+
+if args["command"] == "get":
+    generator = args["generator"]
+    get_secret(generator, args["filename"], os.environ["out"])
+elif args["command"] == "set":
+    set_secret(args["generator"], args["filename"], os.environ["in"])
+elif args["command"] == "exists":
+    if not host_secret_path(args["generator"], args["filename"]).exists():
+        sys.exit(42)
+elif args["command"] == "list":
+    for generator, filename in list_host_secrets():
+        print(f"{generator} {filename}")
+elif args["command"] == "delete":
+    host_secret_path(args["generator"], args["filename"]).unlink(missing_ok=True)
+elif args["command"] == "fixup":
+    with tempfile.NamedTemporaryFile() as fp:
+        fp = Path(fp.name)
+        for generator, filename in parse_file_list(args["filelist"].split("\n")):
+            get_secret(generator, filename, fp)
+            set_secret(generator, filename, fp)
+elif args["command"] == "deploy-local":
+    sys_root = args["system_root"]
+    if not sys_root.exists():
+        raise Exception(f"Directory '{sys_root}' does not exist")
+    for generator, filename in parse_file_list(sys.stdin):
+        in_path = host_secret_path(generator, filename)
+        if not in_path.exists():
+            raise Exception(f"Missing secret file '{generator}/{filename}'")
+
+        out_path = target_secret_path(generator, filename)
+        # TODO: is there a better way to do this?
+        out_path = Path(f"{sys_root}{out_path}")
+        out_path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+        in_path.copy(out_path)
+elif args["command"] == "deploy":
+    with tarfile.open("sample.tar.gz", "w|", fileobj=sys.stdout.buffer) as tar:
+        for generator, filename in parse_file_list(sys.stdin):
+            in_path = host_secret_path(generator, filename)
+            if not in_path.exists():
+                raise Exception(f"Missing secret file '{generator}/{filename}'")
+
+            tar.add(in_path, arcname=f"{generator}/{filename}")
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix
new file mode 100644
index 000000000000..40dd4d81817d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix
@@ -0,0 +1,101 @@
+{ lib, config, ... }:
+let
+  cfg = config.secrets.plain;
+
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
+  options.secrets.plain = {
+    hostDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/secrets-ng-ng-plain/host/${config.networking.hostName}";
+      description = ''
+        The directory where the plain backend will store variables on the host
+        machine.
+      '';
+    };
+
+    targetDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/secrets-ng-ng-plain/target";
+      description = ''
+        The directory where the age backend will store variables on the target
+        machine.
+      '';
+    };
+  };
+
+  config.secrets = {
+    defaultGeneratorBackend = "plain";
+    generatorBackends.plain = {
+      get = mkScript "get" ''
+        out=''${out:?} # Make shellcheck happy
+        cat ${cfg.hostDirectory}/generators/"$1"/files/"$2" > "$out"
+      '';
+      set = mkScript "set" ''
+        in=''${in:?} # Make shellcheck happy
+        mkdir -p ${cfg.hostDirectory}/generators/"$1"/files/
+        cat "$in" > ${cfg.hostDirectory}/generators/"$1"/files/"$2"
+      '';
+      exists = mkScript "exists" ''
+        if [[ ! -f ${cfg.hostDirectory}/generators/"$1"/files/"$2" ]]; then
+          exit 42
+        fi
+      '';
+
+      delete = mkScript "delete" ''
+        rm -rf ${cfg.hostDirectory}/generators/"$1"/files/"$2"
+      '';
+
+      # This example showcases that scripts can be written in any language
+      list =
+        pkgs:
+        pkgs.writers.writePython3 "list" { } ''
+          from pathlib import Path
+          base = Path("${cfg.hostDirectory}/generators")
+          if base.exists():
+              for generator in base.iterdir():
+                  for file in (generator / "files").iterdir():
+                      print(f"{generator.name} {file.name}")
+        '';
+
+      deploy.local = mkScript "deploy-local" ''
+        # NOTE: this script will not parse the input file list (my bash-fu is
+        # not strong enough...). It will instead push all the secrets to the
+        # target machine :p
+
+        if [[ ! -d "$1" ]]; then
+          echo "System root not found" 1>&2
+          exit 1
+        fi
+
+        if [[ -d "${cfg.hostDirectory}/generators" ]]; then
+          for generator in "${cfg.hostDirectory}/generators"/*; do
+            [[ -d "$generator" ]] || continue
+            files="$generator/files"
+            [[ -d "$files" ]] || continue
+            for file in "$files"/*; do
+              [[ -e "$file" ]] || continue
+              dir="$1/${cfg.targetDirectory}/$(basename "$generator")"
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
+          path = "${cfg.targetDirectory}/${generator.name}/${name}";
+        };
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix b/pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix
new file mode 100644
index 000000000000..1f41abac112c
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix
@@ -0,0 +1,37 @@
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
+  secrets = {
+    defaultPromptBackend = "simple";
+    promptBackends.simple.script = mkScript "prompt" ''
+      out=''${out:?} # Make shellcheck happy
+
+      prompt="$2"
+      if [[ ! -z "$3" ]]; then
+        prompt="$prompt ($3)"
+      fi
+
+      if [[ "$1" == "line" ]]; then
+        read -rp "$prompt: " text
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "hidden" ]]; then
+        read -srp "$prompt: " text
+        echo ""
+        echo -n "$text" > "$out"
+      elif [[ "$1" == "multiline" ]]; then
+        echo "<$prompt>" > "$out"
+        $EDITOR "$out"
+      else
+        exit 1
+      fi
+    '';
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/default.nix b/pkgs/by-name/ni/nixos-secrets/example/config/default.nix
new file mode 100644
index 000000000000..507a9ad2a6ab
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/default.nix
@@ -0,0 +1,68 @@
+{ lib, modulesPath, ... }:
+{
+  imports = [
+    "${modulesPath}/security/secrets.nix"
+    ./backend-plain.nix
+    ./backend-prompt.nix
+    ./backend-age.nix
+  ];
+
+  secrets = {
+    age.publicKeys = [
+      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
+      "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
+    ];
+
+    age.identity.host = ./key-host.txt;
+    age.identity.target = ./key-target.txt;
+
+    age.ssh.target = "root@lapetus.overlay.moonythm.dev";
+    age.ssh.identity = "/home/moon/.ssh/id_ed25519";
+
+    prompts.example.label = "Your name";
+    prompts.example.description = "the person to address the greeting to";
+    prompts.example.type = "multiline";
+
+    generators.example = {
+      prompts = [ "example" ];
+      files.example.local = true;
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
+    generators.derivedPlain = {
+      dependencies = [ "derived" ];
+      files.derived.local = true;
+      script =
+        pkgs:
+        pkgs.writeScript "gen-derived-plain" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          cat $in/derived/derived > $out/derived
+        '';
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt b/pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt
new file mode 100644
index 000000000000..01152af848dc
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt
@@ -0,0 +1,3 @@
+# created: 2026-07-14T16:25:42+02:00
+# public key: age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3
+AGE-SECRET-KEY-1CFFCTZ6AAG82DKYU0SNKDKHQ9FCYJM6CJNTNMT5AE78255JHH2CS33SSVC
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt b/pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt
new file mode 100644
index 000000000000..2e3cebb371c5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt
@@ -0,0 +1,3 @@
+# created: 2026-07-15T15:00:22+02:00
+# public key: age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat
+AGE-SECRET-KEY-1F32QQWYAPQFF76RQ4Q8ZLLCSYCZKEED89A8A880YT4LDJZZ2SGAQQHM3G9
diff --git a/pkgs/by-name/ni/nixos-secrets/example/flake/flake.lock b/pkgs/by-name/ni/nixos-secrets/example/flake/flake.lock
new file mode 100644
index 000000000000..bd5197e9fbbc
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/flake/flake.lock
@@ -0,0 +1,27 @@
+{
+  "nodes": {
+    "nixpkgs": {
+      "locked": {
+        "lastModified": 1786393488,
+        "narHash": "sha256-WFP4dchjwBn9Gf806sxrVA1OWsbGqpP/uwUHYPvX+aw=",
+        "owner": "starlitcanopy",
+        "repo": "nixpkgs",
+        "rev": "fa1db85d35c981df697a23dc27d226b63b63a75e",
+        "type": "github"
+      },
+      "original": {
+        "owner": "starlitcanopy",
+        "ref": "master",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "root": {
+      "inputs": {
+        "nixpkgs": "nixpkgs"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix b/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix
new file mode 100644
index 000000000000..8c0aa8890859
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix
@@ -0,0 +1,21 @@
+{
+  inputs.nixpkgs.url = "github:starlitcanopy/nixpkgs?ref=master";
+
+  outputs = inputs: {
+    nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
+      system = "aarch64-linux";
+
+      modules = [ ../config ];
+    };
+
+    # Example of how one can override the host package set!
+    secretConfigurations.differentArch =
+      let
+        pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
+      in
+      pkgsHost.nixos-secrets.jsonify {
+        inherit pkgsHost;
+        configuration = inputs.self.nixosConfigurations.example;
+      };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/package.nix b/pkgs/by-name/ni/nixos-secrets/package.nix
new file mode 100644
index 000000000000..bd872647ba33
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  mkShell,
+  nixosTests,
+  python3,
+  python3Packages,
+  ruff,
+  makeWrapper,
+  bubblewrap,
+}:
+
+python3Packages.buildPythonApplication {
+  __structuredAttrs = true;
+
+  name = "nixos-secrets";
+  format = "pyproject";
+  nativeBuildInputs = [
+    python3Packages.setuptools
+    makeWrapper
+  ];
+  src = ./src;
+
+  postFixup = ''
+    wrapProgram $out/bin/nixos-secrets \
+      --prefix PATH : ${bubblewrap}/bin
+  '';
+
+  passthru.devShell = mkShell {
+    packages = [
+      python3
+      bubblewrap
+      ruff
+    ];
+  };
+
+  passthru.tests = {
+    inherit (nixosTests)
+      nixos-secrets-basic-generators
+      ;
+  };
+
+  # This is perhaps not a good idea?
+  passthru.jsonify = import ./src/nixos_secrets/nix/jsonify.nix;
+
+  meta = {
+    description = "NixOS secret management abstraction";
+    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-secrets";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lassulus
+      prescientmoon
+    ];
+    mainProgram = "nixos-secrets";
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__init__.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__main__.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__main__.py
new file mode 100644
index 000000000000..9ae637f13cd5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/__main__.py
@@ -0,0 +1,4 @@
+from .cli import main
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/args.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/args.py
new file mode 100644
index 000000000000..d3469575dbb5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/args.py
@@ -0,0 +1,62 @@
+from dataclasses import dataclass
+from pathlib import Path
+from typing import Optional, Any, Self, Mapping, List
+from .error import SecretsError
+
+
+@dataclass
+class SecretsArgs:
+    file: Optional[Path]
+    flake: Optional[str]
+    json: Optional[str]
+    attr: Optional[str]
+    disable_sandbox: bool
+    dry_run: bool
+    local: Optional[str]  # "deploy" only
+    generators: List[str]  # "generate" only
+    set: Mapping[str, str]  # "generate" only
+    command: str  # gotta figure out how to type this properly
+    verbose: str
+
+    def from_dict(d: Mapping[str, Any]) -> Self:
+        # This one is only in the dict when the "generate" command is used.
+        # I wish we had proper sum types...
+        if "generators" not in d:
+            d["generators"] = []
+        if "local" not in d:
+            d["local"] = None
+
+        setArgDict = dict()
+        if "set" in d:
+            for arg in d["set"]:
+                try:
+                    key, value = arg.split(",")
+                    if key in setArgDict:
+                        raise SecretsError(
+                            f"Multiple --set arguments received for generator '{key}'"
+                        )
+                    setArgDict[key] = Path(value)
+                except ValueError:
+                    raise SecretsError(f"--set expects key=value pairs: '{arg}' given")
+        d["set"] = setArgDict
+
+        args = SecretsArgs(**d)
+
+        configSources = []
+
+        if args.file is not None:
+            configSources.append(args.file)
+        if args.flake is not None:
+            configSources.append(args.flake)
+        if args.json is not None:
+            configSources.append(args.json)
+
+        if len(configSources) != 1:
+            raise SecretsError(
+                "Precisely one of the --file, --flake, or --json flags must be provided"
+            )
+
+        if args.attr and not args.file:
+            raise SecretsError("--attr is only supported for --file")
+
+        return args
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py
new file mode 100644
index 000000000000..dd50aabc3ed6
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py
@@ -0,0 +1,131 @@
+import argparse
+import sys
+from pathlib import Path
+from .error import SecretsError
+from .eval import evaluate_config
+from .generate import generate_secrets
+from .gc import collect_garbage
+from .args import SecretsArgs
+from .deploy import deploy
+
+
+def common_args(parser: argparse.ArgumentParser):
+    parser.add_argument(
+        "-f",
+        "--file",
+        type=Path,
+        default=None,
+        metavar="<file>",
+        help="Path to config.nix",
+    )
+
+    parser.add_argument(
+        "-F",
+        "--flake",
+        type=str,
+        default=None,
+        metavar="<flake-uri#name>",
+        help="Flake-based alternative to --file",
+    )
+
+    parser.add_argument(
+        "-j",
+        "--json",
+        type=str,
+        default=None,
+        metavar="<file>",
+        help="Parse the secrets configuration from the given JSON file",
+    )
+
+    parser.add_argument(
+        "-A",
+        "--attr",
+        type=str,
+        metavar="<attr-path>",
+        help="Gets the attribute at the given path",
+    )
+
+    parser.add_argument(
+        "--dry-run",
+        action="store_true",
+        help="Print what would be done without executing",
+    )
+
+    parser.add_argument(
+        "--no-sandbox",
+        action="store_true",
+        dest="disable_sandbox",
+        help="Do not run the generator scripts inside bubblewrap",
+    )
+
+    parser.add_argument(
+        "-v",
+        "--verbose",
+        action="store_true",
+        help="Print all the logs generated by the various scripts",
+    )
+
+
+def main() -> None:
+    parser = argparse.ArgumentParser(description="nixos-secrets CLI")
+
+    # Global arguments
+    subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
+
+    eval_parser = subparsers.add_parser("evaluate")
+
+    common_args(eval_parser)
+    gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
+    common_args(gen_parser)
+    gen_parser.add_argument(
+        "-g",
+        "--generator",
+        dest="generators",
+        metavar="<generator>",
+        type=str,
+        default=[],
+        action="append",
+        help="Generator(s) to force the regeneration of.",
+    )
+    gen_parser.add_argument(
+        "-s",
+        "--set",
+        dest="set",
+        metavar="<generator=path>",
+        type=str,
+        default=[],
+        action="append",
+        help="Generator(s) to force the regeneration of.",
+    )
+
+    gc_parser = subparsers.add_parser("collect-garbage", help="Delete stale secrets")
+
+    common_args(gc_parser)
+    deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
+    common_args(deploy_parser)
+    deploy_parser.add_argument(
+        "-l",
+        "--local",
+        type=str,
+        metavar="<sytem-root>",
+        help="Deploy to a locally attached filesystem",
+    )
+
+    args = parser.parse_args()
+    args = SecretsArgs.from_dict(vars(args))
+
+    try:
+        config = evaluate_config(args)
+        if args.command == "evaluate":
+            print(config)
+        elif args.command == "generate":
+            generate_secrets(args, config)
+        elif args.command == "collect-garbage":
+            collect_garbage(args, config)
+        elif args.command == "deploy":
+            deploy(args, config)
+        else:
+            raise SecretsError(f"Command '{args.command}' is not implemented :(")
+    except SecretsError as e:
+        print(str(e), file=sys.stderr)
+        exit(1)
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
new file mode 100644
index 000000000000..553348bf51e1
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
@@ -0,0 +1,189 @@
+from dataclasses import dataclass
+
+from typing import Mapping, List, Any, Set, Self, Optional
+from .error import SecretsError
+import re
+
+
+safe_name_regex = re.compile("^[a-zA-Z0-9:_\\.-]*$")
+
+
+@dataclass
+class SecretsPromptBackend:
+    name: str
+    script: str
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return SecretsPromptBackend(name=name, script=json["script"])
+
+
+@dataclass
+class SecretsPrompt:
+    name: str
+    label: str
+    description: Optional[str]
+    backend: str
+    type: str  # There's probably a way to type this properly..
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return SecretsPrompt(
+            name=name,
+            label=json["label"],
+            description=json["description"],
+            backend=json["backend"],
+            type=json["type"],
+        )
+
+
+@dataclass
+class SecretsGeneratorBackend:
+    name: str
+    get: Optional[str]
+    set: str
+    exists: str
+    delete: Optional[str]
+    list: Optional[str]
+    fixup: Optional[str]
+    deployRemote: Optional[str]
+    deployLocal: Optional[str]
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return SecretsGeneratorBackend(
+            name=name,
+            get=json["get"],
+            set=json["set"],
+            exists=json["exists"],
+            delete=json.get("delete"),
+            list=json.get("list"),
+            fixup=json.get("fixup"),
+            deployRemote=json["deploy"].get("remote"),
+            deployLocal=json["deploy"].get("local"),
+        )
+
+
+@dataclass
+class SecretsFile:
+    name: str
+    local: bool
+
+    def from_jsom(name: str, json: Any) -> Self:
+        if safe_name_regex.search(name) is None:
+            raise SecretsError(
+                f"File '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
+            )
+
+        return SecretsFile(name=name, local=json["local"])
+
+
+@dataclass
+class SecretsGenerator:
+    name: str
+    backend: str
+    script: str
+    dependencies: List[str]
+    prompts: List[str]
+    files: Mapping[str, SecretsFile]
+
+    def from_jsom(name: str, json: Any) -> Self:
+        if safe_name_regex.search(name) is None:
+            raise SecretsError(
+                f"Generator '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
+            )
+
+        result = SecretsGenerator(
+            name=name,
+            backend=json["backend"],
+            script=json["script"],
+            dependencies=json["dependencies"],
+            prompts=json["prompts"],
+            files={},
+        )
+
+        for k, v in json["files"].items():
+            result.files[k] = SecretsFile.from_jsom(k, v)
+
+        return result
+
+
+@dataclass
+class SecretsConfig:
+    prompts: Mapping[str, SecretsPrompt]
+    promptBackends: Mapping[str, SecretsPromptBackend]
+
+    generators: Mapping[str, SecretsGenerator]
+    generatorBackends: Mapping[str, SecretsGeneratorBackend]
+
+    def from_jsom(json: Any) -> Self:
+        result = SecretsConfig({}, {}, {}, {})
+
+        for k, v in json["prompts"].items():
+            result.prompts[k] = SecretsPrompt.from_jsom(k, v)
+
+        for k, v in json["promptBackends"].items():
+            result.promptBackends[k] = SecretsPromptBackend.from_jsom(k, v)
+
+        for k, v in json["generators"].items():
+            result.generators[k] = SecretsGenerator.from_jsom(k, v)
+
+        for k, v in json["generatorBackends"].items():
+            result.generatorBackends[k] = SecretsGeneratorBackend.from_jsom(k, v)
+
+        referencedPrompts: Set[str] = set()
+        referencedGenerators: Set[str] = set()
+        referencedGeneratorBackends: Set[str] = set()
+        referencedPromptBackends: Set[str] = set()
+
+        for name, gen in result.generators.items():
+            referencedGenerators.update(gen.dependencies)
+            referencedPrompts.update(gen.prompts)
+            referencedGeneratorBackends.add(gen.backend)
+
+        for name, prompt in result.prompts.items():
+            referencedPromptBackends.add(prompt.backend)
+
+        if missingPromptBackends := referencedPromptBackends - set(
+            result.promptBackends.keys()
+        ):
+            missingList = ", ".join(sorted(missingPromptBackends))
+            raise SecretsError(
+                f"The following prompt backends are referenced but not defined: {missingList}"
+            )
+
+        if missingPrompts := referencedPrompts - set(result.prompts.keys()):
+            missingList = ", ".join(sorted(missingPrompts))
+            raise SecretsError(
+                f"The following prompts are referenced but not defined: {missingList}"
+            )
+
+        if missingGeneratorBackends := referencedGeneratorBackends - set(
+            result.generatorBackends.keys()
+        ):
+            missingList = ", ".join(sorted(missingGeneratorBackends))
+            raise SecretsError(
+                f"The following generator backends are referenced but not defined: {missingList}"
+            )
+
+        if missingGenerators := referencedGenerators - set(result.generators.keys()):
+            missingList = ", ".join(sorted(missingGenerators))
+            raise SecretsError(
+                f"The following generators are referenced but not defined: {missingList}"
+            )
+
+        return result
+
+    def files_for_backend(
+        self: Self,
+        backend: SecretsGeneratorBackend,
+        no_local: bool = False,
+    ) -> List[tuple[str, str]]:
+        files = []
+        for generator in self.generators.values():
+            if generator.backend != backend.name:
+                continue
+
+            for file in generator.files.values():
+                # Checks that no_local implies !file.local
+                if not no_local or no_local and not file.local:
+                    files.append((generator.name, file.name))
+
+        return files
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py
new file mode 100644
index 000000000000..630ce0d7b778
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py
@@ -0,0 +1,21 @@
+from .args import SecretsArgs
+from .config import SecretsConfig
+from .generate import generate_secrets
+from .exec import deploy_secrets
+
+
+def deploy(args: SecretsArgs, config: SecretsConfig):
+    generate_secrets(args, config)
+
+    print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
+
+    for backend in config.generatorBackends.values():
+        files = config.files_for_backend(backend, no_local=True)
+
+        if not files:
+            print(f"- Skipping '{backend.name}' (no files to deploy)")
+            continue
+
+        print(f"- '{backend.name}' ({len(files)} file(s))")
+        if not args.dry_run:
+            deploy_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/error.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/error.py
new file mode 100644
index 000000000000..70c1d0a39cce
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/error.py
@@ -0,0 +1,4 @@
+class SecretsError(Exception):
+    """Base exception for nixos-secrets errors."""
+
+    pass
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py
new file mode 100644
index 000000000000..6917c7e6dcbc
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py
@@ -0,0 +1,81 @@
+import json
+import subprocess
+import functools
+from pathlib import Path
+from typing import Any, Optional
+from .error import SecretsError
+from .args import SecretsArgs
+from .config import SecretsConfig
+
+jsonify_path = Path(__file__).parent / "nix" / "jsonify.nix"
+with open(jsonify_path) as f:
+    jsonify_source = f.read()
+
+
+def evaluate_config(args: SecretsArgs) -> SecretsConfig:
+    return SecretsConfig.from_jsom(evaluate_config_raw(args))
+
+
+def evaluate_config_raw(args: SecretsArgs) -> Any:
+    if args.json is not None:
+        try:
+            with open(args.json) as f:
+                return json.loads(f.read())
+        except json.decoder.JSONDecodeError as e:
+            raise SecretsError(f"Error parsing JSON: {e}")
+    elif args.flake is not None:
+        expr = f"configuration: ({jsonify_source}) {{ inherit configuration; }}"
+        evalCommand = [
+            "nix",
+            "eval",
+            "--json",
+            args.flake,
+            "--apply",
+            expr,
+        ]
+
+        if args.verbose:
+            evalCommand.append("--show-trace")
+    elif args.file is not None:
+        expr = f"""
+({jsonify_source}) {{
+    configuration = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
+    pkgsDefault = import {nixpkgs_path()} {{}};
+}}
+"""
+        evalCommand = [
+            "nix-instantiate",
+            "--eval",
+            "--json",
+            "--strict",
+            "--expr",
+            "--read-write-mode",
+            expr,
+        ]
+
+    try:
+        result = subprocess.run(
+            evalCommand,
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return json.loads(result.stdout)
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(f"Error evaluating nix expression:\n{e.stderr}")
+
+
+@functools.cache
+def nixpkgs_path() -> Optional[str]:
+    try:
+        result = subprocess.run(
+            ["nix-instantiate", "--find-file", "nixpkgs"],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return result.stdout.strip()
+    except subprocess.CalledProcessError:
+        return None
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py
new file mode 100644
index 000000000000..506f4a42942b
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py
@@ -0,0 +1,308 @@
+import os
+import subprocess
+import graphlib
+import functools
+from typing import List, Set
+from pathlib import Path
+from .config import (
+    SecretsConfig,
+    SecretsGeneratorBackend,
+    SecretsGenerator,
+    SecretsFile,
+    SecretsPrompt,
+)
+from .error import SecretsError
+from .args import SecretsArgs
+
+
+@functools.cache
+def build_binary(path: Path) -> Path:
+    try:
+        result = subprocess.run(
+            ["nix-store", "--realise", path],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return result.stdout.strip()
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(f"Error building '{path}':\n{e.stderr}")
+
+
+def file_exists(
+    args: SecretsArgs,
+    backend: SecretsGeneratorBackend,
+    generator: SecretsGenerator,
+    file: SecretsFile,
+) -> bool:
+    binary = build_binary(backend.exists)
+    result = subprocess.run(
+        [binary, generator.name, file.name],
+        capture_output=not args.verbose,
+        text=True,
+    )
+
+    if result.returncode == 42:
+        return False
+
+    try:
+        result.check_returncode()
+        return True
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
+        )
+
+
+def get_secret(
+    args: SecretsArgs,
+    config: SecretsConfig,
+    generator: SecretsGenerator,
+    file: SecretsFile,
+    out: Path,
+):
+    backend = config.generatorBackends[generator.backend]
+    if backend.get is None:
+        raise SecretsError(
+            f"Backend '{backend.name}' has no 'get' script, yet the generator ''{generator.name}' requires one"
+        )
+
+    binary = build_binary(backend.get)
+    try:
+        env = os.environ.copy()
+        env["out"] = out
+        subprocess.run(
+            [binary, generator.name, file.name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+            env=env,
+        )
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error getting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+def set_secret(
+    args: SecretsArgs,
+    config: SecretsConfig,
+    generator: SecretsGenerator,
+    file: SecretsFile,
+    at: Path,
+):
+    backend = config.generatorBackends[generator.backend]
+    binary = build_binary(backend.set)
+    try:
+        env = os.environ.copy()
+        env["in"] = at
+        subprocess.run(
+            [binary, generator.name, file.name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+            env=env,
+        )
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error setting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+# NOTE: we take strings here instead of proper SecretsBackend/SecretsFile object since
+# the secrets to be deleted might no longer exist in the configuration (e.g.
+# while garbage collecting).
+def delete_secret(
+    args: SecretsArgs,
+    config: SecretsConfig,
+    backend: SecretsGeneratorBackend,
+    gen_name: str,
+    file_name: str,
+):
+    binary = build_binary(backend.delete)
+    try:
+        subprocess.run(
+            [binary, gen_name, file_name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error deleting secret '{gen_name}/{file_name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+def list_secrets(
+    config: SecretsConfig, backend: SecretsGeneratorBackend
+) -> Set[tuple[str, str]]:
+    binary = build_binary(backend.list)
+    try:
+        pairs = set()
+        result = subprocess.run(
+            [binary],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        for line in result.stdout.strip().split("\n"):
+            if not line:
+                continue
+
+            parts = line.strip().split()
+            if len(parts) == 2:
+                pairs.add((parts[0], parts[1]))
+            else:
+                raise SecretsError(
+                    f"Malformed output for list script in backend '{backend.name}': {line}"
+                )
+
+        return pairs
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error listing secrets for the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+def deploy_secrets(
+    args: SecretsArgs,
+    config: SecretsConfig,
+    backend: SecretsGeneratorBackend,
+    files: List[tuple[str, str]],
+):
+    inputLines = []
+    for generator, filename in files:
+        inputLines.append(f"{generator} {filename}")
+
+    local = args.local is not None
+    script = backend.deployLocal if local else backend.deployRemote
+    if script is None:
+        scriptName = "deploy.local" if local else "deploy.remote"
+        raise SecretsError(f"Backend '{backend.name}' has no '{scriptName}' script")
+
+    binary = build_binary(script)
+    try:
+        subprocess.run(
+            [binary, args.local] if local else [binary],
+            input="\n".join(inputLines),
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error running deploy via the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+def run_prompt(config: SecretsConfig, prompt: SecretsPrompt, out: Path):
+    backend = config.promptBackends[prompt.backend]
+    binary = build_binary(backend.script)
+    try:
+        env = os.environ.copy()
+        env["out"] = out
+        command = [binary, prompt.type, prompt.label]
+        if prompt.description:
+            command.append(prompt.description)
+        subprocess.run(
+            command,
+            env=env,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise SecretsError(
+            f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+def execution_order(config: SecretsConfig) -> List[str]:
+    ts = graphlib.TopologicalSorter()
+
+    for name, gen in config.generators.items():
+        ts.add(name, *gen.dependencies)
+
+    try:
+        return list(ts.static_order())
+    except Exception as e:
+        raise SecretsError(f"Dependency cycle detected in configuration:\n{e}")
+
+
+# Returns a sublist of execution_order which only contains the generators
+# that need to be rebuilt.
+#
+# Optionally accepts a list of generators that must forcefully be included in
+# the returned list.
+def rebuild_order(
+    args: SecretsArgs,
+    config: SecretsConfig,
+    regenerate: List[str],
+) -> List[str]:
+    order = []
+
+    print("Rebuild order:")
+    for item in execution_order(config):
+        generator = config.generators[item]
+
+        if item in regenerate:
+            print(f"- '{item}' (forced)")
+            order.append(item)
+            continue
+
+        for dep in generator.dependencies:
+            if dep in order:
+                print(f"- '{item}' (dependency '{dep}' has changed)")
+                order.append(item)
+                break
+        else:
+            for file in generator.files.values():
+                backend = config.generatorBackends[generator.backend]
+                if not file_exists(args, backend, generator, file):
+                    print(f"- '{item}' (file '{file.name}' is missing)")
+                    order.append(item)
+                    break
+            else:
+                print(f"- Skipping '{item}'")
+
+    return order
+
+
+def fixup_all(args: SecretsArgs, config: SecretsConfig):
+    print("Running fixup scripts:")
+
+    errors = []
+    for backend in config.generatorBackends.values():
+        files = config.files_for_backend(backend)
+
+        if not backend.fixup:
+            print(f"- Skipping '{backend.name}' (no fixup script)")
+            continue
+        elif not files:
+            print(f"- Skipping '{backend.name}' (no files)")
+            continue
+        else:
+            print(f"- '{backend.name}' ({len(files)} file(s))")
+
+        if args.dry_run:
+            continue
+
+        inputLines = []
+        for generator, filename in files:
+            inputLines.append(f"{generator} {filename}")
+
+        binary = build_binary(backend.fixup)
+        try:
+            subprocess.run(
+                [binary, "\n".join(inputLines)],
+                capture_output=not args.verbose,
+                text=True,
+                check=True,
+            )
+        except subprocess.CalledProcessError as e:
+            errors.append(
+                f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
+            )
+
+    if errors:
+        raise SecretsError("\n".join(errors))
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/gc.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/gc.py
new file mode 100644
index 000000000000..0d080f26984b
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/gc.py
@@ -0,0 +1,32 @@
+from .args import SecretsArgs
+from .config import SecretsConfig
+from .exec import list_secrets, delete_secret, fixup_all
+
+
+def collect_garbage(args: SecretsArgs, config: SecretsConfig):
+    for backend in config.generatorBackends.values():
+        if not backend.list or not backend.delete:
+            print(f"Skipping '{backend.name}': missing 'list' or 'delete' script")
+
+            continue
+
+        secrets = list_secrets(config, backend)
+        specified = set()
+        for generator in config.generators.values():
+            for file in generator.files.values():
+                specified.add((generator.name, file.name))
+
+        unspecified = secrets - specified
+        if not unspecified:
+            print(f"Skipping '{backend.name}': nothing to collect")
+            continue
+
+        print(f"Backend '{backend.name}':")
+        for gen_name, file_name in sorted(unspecified):
+            if args.dry_run:
+                print(f"- Would delete '{gen_name}/{file_name}'")
+            else:
+                print(f"- Deleting '{gen_name}/{file_name}'")
+                delete_secret(args, file, backend, gen_name, file_name)
+
+    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
new file mode 100644
index 000000000000..b051f77e0539
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
@@ -0,0 +1,153 @@
+import os
+import tempfile
+import subprocess
+from pathlib import Path
+from .args import SecretsArgs
+from .config import SecretsConfig
+from .exec import (
+    rebuild_order,
+    build_binary,
+    get_secret,
+    set_secret,
+    fixup_all,
+    run_prompt,
+)
+from .error import SecretsError
+
+
+def generate_secrets(args: SecretsArgs, config: SecretsConfig):
+    order = rebuild_order(args, config, args.generators)
+
+    for gen_name in args.generators:
+        if gen_name not in config.generators:
+            raise SecretsError(f"Invalid generator '{gen_name}'")
+
+    # NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
+    # single temporary directory is not a concern.
+    with tempfile.TemporaryDirectory() as temp:
+        temp = Path(temp)
+
+        print("Evaluating prompts:")
+
+        prompt_dir = temp / "prompts"
+        os.makedirs(prompt_dir)
+
+        for prompt in config.prompts.values():
+            required_by = []
+            for gen_name in order:
+                generator = config.generators[gen_name]
+                if prompt.name in generator.prompts:
+                    required_by.append(gen_name)
+
+            if required_by:
+                requirements = ", ".join(f"'{r}'" for r in required_by)
+                print(f"- '{prompt.name}' (required by {requirements})")
+
+                if not args.dry_run:
+                    run_prompt(config, prompt, prompt_dir / prompt.name)
+            else:
+                print(f"- Skipping '{prompt.name}'")
+
+        for entry in order:
+            in_dir = temp / "generators" / entry / "in"
+            os.makedirs(in_dir)
+
+            out_dir = temp / "generators" / entry / "out"
+            os.makedirs(out_dir)
+
+            prompt_in_dir = temp / "generators" / entry / "prompts"
+            os.makedirs(prompt_in_dir)
+
+            generator = config.generators[entry]
+            binary = build_binary(generator.script)
+
+            print(f"Generating '{entry}'")
+            if args.dry_run:
+                continue
+
+            for name in generator.prompts:
+                (prompt_dir / name).copy(prompt_in_dir / name)
+
+            for dep_name in generator.dependencies:
+                dep = config.generators[dep_name]
+                os.makedirs(in_dir / dep_name)
+                for file in dep.files.values():
+                    try:
+                        get_secret(
+                            args,
+                            config,
+                            dep,
+                            file,
+                            in_dir / dep_name / file.name,
+                        )
+                    except subprocess.CalledProcessError as e:
+                        raise SecretsError(
+                            f"Error getting '{entry}/{file.name}': {e.stderr}"
+                        )
+
+            try:
+                env = os.environ.copy()
+                env["in"] = in_dir
+                env["out"] = out_dir
+
+                if args.disable_sandbox:
+                    subprocess.run(
+                        [binary],
+                        env=env,
+                        capture_output=not args.verbose,
+                        check=True,
+                        text=True,
+                    )
+                else:
+                    subprocess.run(
+                        [
+                            "bwrap",
+                            "--unshare-all",
+                            "--ro-bind",
+                            "/nix/store",
+                            "/nix/store",
+                            "--ro-bind",
+                            "/bin",
+                            "/bin",
+                            "--ro-bind",
+                            "/usr/bin",
+                            "/usr/bin",
+                            "--ro-bind",
+                            in_dir,
+                            in_dir,
+                            "--ro-bind",
+                            prompt_in_dir,
+                            prompt_in_dir,
+                            "--bind",
+                            out_dir,
+                            out_dir,
+                            "--clearenv",
+                            "--setenv",
+                            "in",
+                            in_dir,
+                            "--setenv",
+                            "out",
+                            out_dir,
+                            "--setenv",
+                            "prompts",
+                            prompt_in_dir,
+                            binary,
+                        ],
+                        capture_output=not args.verbose,
+                        check=True,
+                        text=True,
+                    )
+            except subprocess.CalledProcessError as e:
+                raise SecretsError(f"Error generating '{entry}': {e.stderr}")
+
+            for file in generator.files.values():
+                try:
+                    set_secret(args, config, generator, file, out_dir / file.name)
+                except subprocess.CalledProcessError as e:
+                    raise SecretsError(
+                        f"Error setting '{entry}/{file.name}': {e.stderr}"
+                    )
+
+    print(f"Successfully (re)run {len(order)} generator(s).")
+
+    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
new file mode 100644
index 000000000000..8004918441c7
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
@@ -0,0 +1,155 @@
+# Takes a configuration and prepares it to be consumed by the Python CLI.
+#
+# There's three kinds of supported configurations:
+# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
+#   instance)
+# - evaluated NixOS configurations (the options will be extracted from the
+#   respective NixOS module)
+# - evaluated secrets configurations (the script will then be a NO-OP), i.e.
+#   objects already matching the secrets schema (TODO: document this)
+#
+# Note that this file is *not* a Nix(OS) module! This will automatically be
+# evaluated by the secrets CLI.
+#
+# Parameters:
+# - `configuration`: The thing to actually turn into a secrets configuration.
+# - `phgsTarget`: the package set to use for the target system. Will fallback
+#   to the package set the configuration was evaluated with (for NixOS
+#   configurations) or to `pkgsDefault` otherwise.
+# - `pkgsDefault`: a default for when the `pkgsTarget` is not otherwise
+#   specified. Passed from the CLI.
+# - `pkgsHost`: the package set to use for the host system. Will fall back to
+#   the resolved package set for the target machine.
+#
+# People who want to write custom Nix(OS)-modules for use with the secrets CLI
+# should write an accompanying `jsonify`-esque function, and pass its output to
+# the CLI. As long as the output matches the secrets configuration schema (TODO:
+# document that), this function will leave said output untouched and let the
+# CLI do its thing.
+{
+  configuration,
+  pkgsTarget ? null,
+  pkgsHost ? null,
+  pkgsDefault ? null,
+}:
+let
+  pkgsTarget' =
+    if pkgsTarget != null then
+      pkgsTarget
+    else if configuration._type or null == "configuration" then
+      configuration.pkgs
+    else if pkgsDefault != null then
+      pkgsDefault
+    else
+      throw "Cannot infer the package set for the target machine.";
+
+  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
+
+  inherit (pkgsHost') lib;
+
+  # If the configuration has been evaluated already, simply keep it that way.
+  # Otherwise, evaluate it.
+  cfg =
+    if configuration._type or null == "configuration" then
+      configuration.config.secrets
+    else
+      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
+        modules = [ configuration ];
+      }).config.secrets;
+
+  # Generator scripts might have to run on a different system from the target
+  # machine's. As a result, they are not merely packages, but functions from
+  # package sets to packages.
+  #
+  # Note that, when possible, we want to be "lazy" about building said
+  # derivations. In particular, we want Nix to realise the derivation files on
+  # disk, but not build them. This works pretty nicely out of the box when using
+  # the .drvPath attribute of a derivation.
+  #
+  # Still, some people might not pass a derivation here, but instead a
+  # non-top-level store-path (for example, "${pkgs.foo}/bin/goo"). We want to
+  # support this as well, so we detect such paths and wrap them in a tiny proxy
+  # script. This feels a bit hacky, but we couldn't find a better way to not
+  # throw away the string's context when converting it to JSON (for consumption
+  # from the Python side).
+  evalDeferredPackage =
+    pkg:
+    if pkg == null then
+      null
+    else
+      let
+        forced = pkg pkgsHost';
+        drv =
+          if forced.type or null == "derivation" then
+            forced
+          else
+            pkgsHost'.writeScript "secrets-wrapper-script" ''
+              #!/bin/sh
+              exec ${forced} "$@"
+            '';
+      in
+      drv.drvPath;
+in
+# We want this function to be idempotent. That is, we want running it repeatedly
+# to produce the same result as only running it once. This is useful since
+# advanced users might prefer to manually call this in order to override the
+# various package sets involved. The Python CLI has no way of knowing whether
+# that has taken place, so it runs this function by itself nonetheless, hence
+# why we have to turn that into a no-op.
+#
+# Last but not least, as specified in the top-level comment, we also want to
+# support people writing their own Nix(OS)-modules / `jsonify`-esque functions
+# for use with the CLI, which this also accomplishes.
+if configuration._type or null == "secrets-configuration" then
+  configuration
+else
+  {
+    _type = "secrets-configuration";
+
+    promptBackends = lib.mapAttrs' (_: backend: {
+      inherit (backend) name;
+      value = {
+        script = evalDeferredPackage backend.script;
+      };
+    }) cfg.promptBackends;
+
+    prompts = lib.mapAttrs' (_: prompt: {
+      inherit (prompt) name;
+      value = {
+        inherit (prompt)
+          label
+          description
+          type
+          backend
+          ;
+      };
+    }) cfg.prompts;
+
+    generatorBackends = lib.mapAttrs' (_: backend: {
+      inherit (backend) name;
+      value = {
+        get = evalDeferredPackage backend.get;
+        set = evalDeferredPackage backend.set;
+        exists = evalDeferredPackage backend.exists;
+        delete = evalDeferredPackage backend.delete;
+        list = evalDeferredPackage backend.list;
+        fixup = evalDeferredPackage backend.fixup;
+        deploy.local = evalDeferredPackage backend.deploy.local;
+        deploy.remote = evalDeferredPackage backend.deploy.remote;
+      };
+    }) cfg.generatorBackends;
+
+    generators = lib.mapAttrs' (_: generator: {
+      inherit (generator) name;
+      value = {
+        inherit (generator) prompts dependencies backend;
+        script = evalDeferredPackage generator.script;
+        files = lib.mapAttrs' (_: file: {
+          inherit (file) name;
+          value = {
+            inherit (file) local;
+          };
+        }) generator.files;
+      };
+    }) cfg.generators;
+  }
diff --git a/pkgs/by-name/ni/nixos-secrets/src/pyproject.toml b/pkgs/by-name/ni/nixos-secrets/src/pyproject.toml
new file mode 100644
index 000000000000..690fe3530ecf
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/src/pyproject.toml
@@ -0,0 +1,9 @@
+[project]
+name = "nixos-secrets"
+version = "0.1.0"
+
+[project.scripts]
+nixos-secrets = "nixos_secrets.cli:main"
+
+[tool.setuptools.package-data]
+nixos_secrets = ["nix/*"]
diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
deleted file mode 100644
index 3865d6e415af..000000000000
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ /dev/null
@@ -1,287 +0,0 @@
-# Vars
-
-NixOS-vars (final name TBD!) is meant to provide a unified interface secret handling tools like [agenix](https://github.com/ryantm/agenix) and [sops-nix](https://github.com/mic92/sops-nix) can plug into. This document is meant to explain the design ideas behind this project, together with its current state and the interface that's currently available. I come from a mathematics background, so I'm a bit too used to overusing the royal "we" :p
-
-## Generators and files
-
-A _generator_ represents a collection of secret files, usually generated by a script. In case the generation is not meant to be done programmatically, the files can also be imported manually via the CLI's `--set` flag (more on this later (TODO)).
-
-The secrets associated with each generator must be handled by a _backend_. A single vars configuration can contain multiple backends.
-
-There are many ways to provide a vars configuration to the CLI, but for now we'll start with the most basic. That is, by using the provided [NixOS module](../../../../nixos/modules/security/vars.nix). Since vars is still in its early stages, the module must be imported manually:
-
-```nix
-{ modulesPath, ... }:
-{
-  imports = [ "${modulesPath}/security/vars.nix" ];
-}
-```
-
-Here's how a basic generator might look like:
-
-```nix
-{
-  vars.generators.example = {
-    backend = "plain";
-    files.example = { };
-    script =
-      pkgs:
-      pkgs.writeScript "gen-example" ''
-        #!/bin/sh
-        echo "Hewwo world!" > "$out/example"
-      '';
-  };
-}
-```
-
-For now, think of the backend field as a black box. We'll go over how backends work a bit later.
-
-One important thing to note is that we didn't directly set `script` to the path to a script. Indeed, we instead created a function from a package set to the given script. This might seem a bit odd at first — don't NixOS modules already have access to `pkgs` via the module system? They do! Still, the generator scripts might need to run on a different architecture than the one the NixOS system is about to be deployed to. As a result, scripts must use the package set they are given as an argument.
-
-Scripts (be it generator or backend scripts) can be written in any language. Throughout this document we will be mostly using Bash, although that's not a hard requirement for using vars.
-
-### Generating secrets using the CLI
-
-The CLI accepts a few different kinds of inputs. The two most important ones are `--file` and `--flake`. We'll be using the former in this document. To generate the secret described above, one can use the `generate` command:
-
-```
-$ nix-cli generate -f /path/to/config
-Rebuild order:
-- 'example' (file 'example' is missing)
-Evaluating prompts:
-Generating 'example'
-Successfully (re)run 1 generator(s).
-Running fixup scripts:
-- 'example' (1 files)
-```
-
-Note that this will do nothing on further re-runs! To force a generator to be re-run, one can use the `-g` flag:
-
-```
-$ nix-cli generate -f /path/to/config -g example
-Rebuild order:
-- 'example' (forced)
-Evaluating prompts:
-Generating 'example'
-Successfully (re)run 1 generator(s).
-Running fixup scripts:
-- 'example' (1 files)
-```
-
-### Generator dependencies
-
-Generators can depend on other generators. The inputs for a given generator will be available in the `$in` directory for the respective script. For example:
-
-```nix
-{
-  vars.generators.derived = {
-    dependencies = [ "example" ];
-    files.derived = { };
-    script =
-      pkgs:
-      pkgs.writeScript "gen-derived" ''
-        #!/bin/sh
-        export PATH="${
-          lib.makeBinPath [
-            pkgs.coreutils
-            pkgs.cowsay
-          ]
-        }"
-
-        cat $in/example/example | cowsay > $out/derived
-      '';
-  };
-}
-```
-
-Note that we did not manually specify a backend this time! In such scenarios, the module will automatically use the `vars.defaultGeneratorBackend` backend. Running the CLI should generate the new secret:
-
-```
-$ nix-cli generate -f /path/to/config
-Rebuild order:
-- Skipping 'example'
-- 'derived' (file 'derived' is missing)
-Evaluating prompts:
-Successfully (re)run 1 generator(s).
-Running fixup scripts:
-- 'example' (1 files)
-- 'derived' (1 files)
-```
-
-## Prompts
-
-It is often useful for generators to allow human (or otherwise external) input. This can be achieved using _prompts_. As for generators, prompts are also provided by a set of customizable backends:
-
-```nix
-{
-  vars = {
-    prompts.name = {
-      label = "Your name";
-      description = "The person to address the greeting to";
-      type = "line";
-      backend = "plain";
-    };
-
-    generators.example = {
-      files.example = { };
-      prompts = [ "name" ];
-      script =
-        pkgs:
-        pkgs.writeScript "gen-example" ''
-          #!/bin/sh
-          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          echo "Hi! My name is $(cat "$prompts/name")." > "$out/example"
-        '';
-    };
-  };
-}
-```
-
-Running the above through the CLI (with the `-g` flag!) will ask the user to type in their name. Note that a prompt backend could choose to return data from any external source, be it a hard-coded string (for testing) or some kind of GUI.
-
-### Prompt backends
-
-Before jumping in to the more complex idea of generator backends, we'll go over how one can specify prompt backends:
-
-```nix
-{
-  vars.promptBackends.plain.script =
-    pkgs:
-    pkgs.writeScript "simple-prompt" ''
-      #!/bin/sh
-      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-
-      prompt="$2"
-      if [[ ! -z "$3" ]]; then
-        prompt="$prompt ($3)"
-      fi
-
-      if [[ "$1" == "line" ]]; then
-        read -rp "$prompt: " text
-        echo -n "$text" > "$out"
-      elif [[ "$1" == "hidden" ]]; then
-        read -srp "$prompt: " text
-        echo ""
-        echo -n "$text" > "$out"
-      elif [[ "$1" == "multiline" ]]; then
-        echo "<$prompt>" > "$out"
-        $EDITOR "$out"
-      else
-        exit 1
-      fi
-    '';
-}
-```
-
-That's about it! The script receives the type of prompt as its first argument, the label of the prompt as the second, and an optional description as the third. One thing to note is that prompt (and by extension, generator) backends will not be sandboxed (unlike generator scripts). Be careful with what backends you pass to the CLI!
-
-## Generator backends
-
-Generator backends are specified in a similar manner to prompt backends:
-
-```nix
-{
-  # For a full example, see the example directory
-  vars.generatorBackends.plain = {
-    get =
-      pkgs:
-      pkgs.writeScript "vars-plain-get" ''
-        #!/bin/sh
-        export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-        cat /var/lib/nixos-vars-plain/generators/"$1"/files/"$2" > "$out"
-      '';
-    # ...
-  };
-}
-```
-
-Unlike prompt backends, generator backends must provide a number of different scripts. The most basic of said scripts are `get` and `set`. The former is given the generator name and the file name as an argument, and must return the content of said backend to `$out`. The CLI needs to be able to access any of the secrets at any point in order for generator dependencies to work out. The `get` script can be omitted as long as the backend is never used as a dependency for another generator.
-
-The `set` script, on the other hand, is mandatory. As with the `get` script, the `set` script is given a generator name and a file name as an argument, together with a secret at `$in`, and is responsible for saving said secret for later.
-
-The CLI also needs to know when it actually needs to run the various scripts. For this, a backend must support the `exists` script. This script is given a generator name and a file name as an argument, and must exit with code `0` if the file exists or `42` otherwise (actual code TBD). The `exists` script must perform no side effects (bad things might happen otherwise!).
-
-### Garbage collection
-
-The user might remove generators from their configuration, yet the respective secrets will still exist on disk. The CLI offers the `collect-garbage` command for handling this exact scenario. In order to support garbage collection, a backend must provide the `list` and `delete` scripts.
-
-The `delete` script is given a generator and a file name as an argument, and must delete the given file (you might notice a theme here).
-
-The `list` argument must print (to standard out) a list of every file it currently finds on disk (or in the cloud, or wherever the secrets are stored). The format of the output goes as follows: every line contains a space separated list where the first element is the generator name, and the second element is the file name (_not_ the full file path!). For example, the output of `list` could look like this:
-
-```txt
-gen-foo file-1
-gen-foo file-2
-gen-bar file-3
-gen-goo file-4
-```
-
-These operations are not difficult to implement for in the easy case of managing a single machine. One thing to note is that backends might want to share secrets across multiple machines. The aforementioned `list` command must then only return secrets related to the given machine/configuration! (otherwise the CLI will ask the backend to delete every one of the files it finds in the list but not in the given machine/configuration).
-
-### Performing automatic updates
-
-Backends might need to perform maintenance work on the secret files on disk. Think re-keying when using `age` keys and a new recipient is added, or perhaps rotating API keys when storing the secrets remotely. A backend can provide a `fixup` script, which will be run after each `generate` command (even if the generator & file in question has not changed this run!). Said script can perform side effects, yet must remain idempotent. The script is expected to perform the necessary updates to every file within a single invocation, and is given a list of files to act on as argument, in the same format as the output of the `list` script.
-
-### Deployment
-
-Backends can also provide `deploy.local` and `deploy.remote` scripts. Note that each secret file has a `local` flag that is off by default. Users can choose to disable deployment for any of their secrets by setting said flag to `true`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
-
-The names of the two scripts might give away their intended purpose. The former is meant for deploying the secrets to a system that has its system root mounted to the current machine's filesystem and will therefore receive a path to the system root as its first argument. The latter is meant for deploying to fully remote systems.
-
-The former will usually receive `/` as its first argument (when deploying to the current machine), although this is not always the case. For example, consider a live CD where `nixos-install` has finished running, yet the newly constructed machine is not currently running (and thus cannot be accessible over SSH or whatnot).
-
-Both scripts receive a list of secrets to deploy, via standard input. The list is given in the same format used for the output of the `list` script (although the actual content might of course be different). Deployment scripts break the pattern of taking in a generator and a file name as arguments. This is because batched operations are preferred in scenarios like that of a person using passphrase-protected SSH keys or touch-protected hardware keys.
-
-### Output paths
-
-Last but not least, backends can set an optional `fileModule` that will be imported by each file corresponding to the given backend. This module is usually responsible for setting the `path` attribute, representing the location the file will be deployed to on the target machine (this can, for example, be referenced from other parts of the given NixOS config).
-
-### Per-backend generator options
-
-Backends will commonly need to define custom per-generator or per-file options. While the latter can already be achieved with the aforementioned `fileModule`, the former needs to currently be done by hand. Since the NixOS module system merges submodules defined in the same location, one can achieve the above as follows:
-
-```nix
-{
-  # Extracted from the age backend
-  options.vars.generators = lib.mkOption {
-    type = lib.types.attrsOf (
-      lib.types.submodule {
-        options.age.identity.host = lib.mkOption {
-          default = config.vars.age.identity.host;
-          type = lib.types.oneOf [
-            lib.types.str
-            lib.types.path
-          ];
-          description = ''
-            Path to the age private key file for decryption on the host machine
-          '';
-        };
-      }
-    );
-  };
-}
-```
-
-## The vars schema
-
-Earlier on we observed that the vars CLI can take in NixOS configurations as argument. Of course, this by itself can be read in multiple ways. For example — do the configurations in question need to be evaluated already? If not, where is Nixpkgs taken from?
-
-The CLI does accept pre-evaluated configurations (like one would, for example, expect when using flakes). When given a non-evaluated configuration, the CLI will evaluate it using the Nixpkgs available in the `NIX_PATH`.
-
-Once the configuration is evaluated, the CLI will extract the data it needs into a Nix attrset that can be directly serialized as JSON (this implies the package set-reliant script functions are evaluated with the host package set as an argument, for example) before being taken in by the Python code.
-
-This is done by calling to the so-called [`jsonify.nix`](./nixos_vars/nix/jsonify.nix) function (proper name TBD). If we were to assign a type signature to the aforementioned function, it would look something like this:
-
-```
-jsonify : { config, pkgsTarget ? null, pkgsHost ? null } -> VarsConfiguration
-```
-
-We've already seen what happens if `config` is given to be a (possibly evaluated) NixOS instance. If this function receives a `VarsConfiguration` as the config argument, then the function will simply return the configuration it is given. This means one can side-step the `jsonify.nix` logic and produce a Nix attrset containing the needed data by whichever means they desire (for example, as part of a tool that's totally disconnected from the NixOS module system). The aforementioned function can (and should) also be called when `pkgsHost` needs to be set to a different architecture than `pkgsTarget`.
-
-The actual schema of `VarsConfiguration` is not yet documented anywhere, although that's something that would need to be done before merging this proposal.
-
-One can also sidestep going through Nix-lang altogether by using the `--json` flag to pass a JSON string satisfying the aforementioned schema
-
-## Available backends
-
-We are currently not planning to ship a production-ready backend alongside the CLI. The goal of the interface is to be lean enough such that anyone can write a simple backend meeting their needs in their language of choice. Still, two (currently somewhat scuffed) example backends can be found in [`example/config`](./example/config)
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
deleted file mode 100644
index 7276cf37a44c..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ /dev/null
@@ -1,199 +0,0 @@
-{
-  config,
-  lib,
-  ...
-}:
-let
-  cfg = config.vars.age;
-
-  # This data will get encoded as JSON, and passed to every invocation of the
-  # backend's CLI.
-  ageNixConfig = {
-    generators = lib.pipe config.vars.generators [
-      (lib.filterAttrs (_: generator: generator.backend == "age"))
-      (lib.mapAttrs (
-        _: generator: {
-          inherit (generator.age) publicKeys;
-          identity = { inherit (generator.age.identity) target host; };
-        }
-      ))
-    ];
-
-    inherit (cfg) hostDirectory targetDirectory;
-  };
-
-  # We bake the configuration and required command into the script that calls
-  # the CLI. I'm not sure if doing it this way is better than overriding the
-  # Python writer directly. I guess this method shared the original Python
-  # script derivation, but that might not be meaningful for such a small script.
-  ageScript =
-    pkgs: command:
-    let
-      ageJSONConfig = pkgs.writeText "age.json" (builtins.toJSON ageNixConfig);
-      scriptSource = builtins.readFile ./backend-age.py;
-      raw = pkgs.writers.writePython3Bin "vars-age-backend" {
-        flakeIgnore = [
-          "W191"
-          "E501"
-        ];
-      } scriptSource;
-    in
-    lib.getExe (
-      pkgs.symlinkJoin {
-        name = "vars-age-backend";
-        paths = [ raw ];
-        buildInputs = [ pkgs.makeWrapper ];
-        postBuild = ''
-          wrapProgram $out/bin/vars-age-backend \
-            --set PATH ${cfg.package pkgs}/bin \
-            --add-flags "${ageJSONConfig} ${command}"
-        '';
-      }
-    );
-in
-{
-  options.vars.age = {
-    package = lib.mkOption {
-      type = lib.types.functionTo lib.types.pathInStore;
-      default = pkgs: pkgs.age;
-      description = "The package to use for the 'age' CLI";
-    };
-
-    hostDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/vars-ng-ng-age/host/${config.networking.hostName}";
-      description = ''
-        The directory where the age backend will store encrypted variables on the
-        host machine.
-      '';
-    };
-
-    targetDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/vars-ng-ng-age/target";
-      description = ''
-        The directory where the age backend will store encrypted variables on the
-        target machine.
-      '';
-    };
-
-    publicKeys = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      description = "Age public keys to encrypt to";
-    };
-
-    identity.target = lib.mkOption {
-      type = lib.types.oneOf [
-        lib.types.str
-        lib.types.path
-      ];
-
-      description = ''
-        Path to the age private key file for decryption on the target machine
-      '';
-
-      example = "/var/lib/nixos-vars/age.key";
-    };
-
-    identity.host = lib.mkOption {
-      type = lib.types.oneOf [
-        lib.types.str
-        lib.types.path
-      ];
-
-      description = ''
-        Path to the age private key file for decryption on the host machine
-      '';
-    };
-
-    ssh.identity = lib.mkOption {
-      type = lib.types.nullOr lib.types.str;
-      default = null;
-      description = ''
-        The private key to use when deploying over SSH.
-      '';
-    };
-
-    ssh.target = lib.mkOption {
-      type = lib.types.nullOr lib.types.str;
-      default = null;
-      example = "eve@example.com";
-      description = ''
-        The target to deploy files over SSH to.
-      '';
-    };
-  };
-
-  options.vars.generators = lib.mkOption {
-    type = lib.types.attrsOf (
-      lib.types.submodule {
-        options.age = {
-          publicKeys = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = cfg.publicKeys;
-            description = "Age public keys to encrypt to";
-          };
-
-          identity.target = lib.mkOption {
-            default = cfg.identity.target;
-
-            type = lib.types.oneOf [
-              lib.types.str
-              lib.types.path
-            ];
-
-            description = ''
-              Path to the age private key file for decryption on the target
-              machine
-            '';
-          };
-
-          identity.host = lib.mkOption {
-            default = cfg.identity.host;
-
-            type = lib.types.oneOf [
-              lib.types.str
-              lib.types.path
-            ];
-
-            description = ''
-              Path to the age private key file for decryption on the host machine
-            '';
-          };
-        };
-      }
-    );
-  };
-
-  config.vars.generatorBackends.age = {
-    get = pkgs: ageScript pkgs "get";
-    set = pkgs: ageScript pkgs "set";
-    exists = pkgs: ageScript pkgs "exists";
-    list = pkgs: ageScript pkgs "list";
-    delete = pkgs: ageScript pkgs "delete";
-    fixup = pkgs: ageScript pkgs "fixup";
-    deploy.local = pkgs: ageScript pkgs "deploy-local";
-    deploy.remote = lib.mkIf (cfg.ssh.target != null) (
-      pkgs:
-      pkgs.writeScript "deploy-remote" ''
-        #!/bin/sh
-        set -euo pipefail
-        ${ageScript pkgs "deploy"} | ssh "${cfg.ssh.target}" -i "${cfg.ssh.identity}" '
-          # set -euo pipefail # <- Can't do this; the shell might not be bash :(
-          mkdir -p "${cfg.targetDirectory}.tmp"
-          tar xf - -C "${cfg.targetDirectory}.tmp"
-          mv "${cfg.targetDirectory}.tmp" -T "${cfg.targetDirectory}"
-        '
-      ''
-    );
-
-    fileModule =
-      { generator, name, ... }:
-      {
-        path = "${cfg.targetDirectory}/${generator.name}/${name}";
-      };
-  };
-
-  # TODO: write a service that decrypts the files at runtime! (or something...)
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
deleted file mode 100644
index cd1843e43839..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
+++ /dev/null
@@ -1,150 +0,0 @@
-import tempfile
-import sys
-import os
-import subprocess
-import argparse
-import json
-import tarfile
-from pathlib import Path
-
-parser = argparse.ArgumentParser(description="vars-age-backend")
-parser.add_argument("config")
-
-subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
-
-get_parser = subparsers.add_parser("get")
-get_parser.add_argument("generator")
-get_parser.add_argument("filename")
-
-set_parser = subparsers.add_parser("set")
-set_parser.add_argument("generator")
-set_parser.add_argument("filename")
-
-exists_parser = subparsers.add_parser("exists")
-exists_parser.add_argument("generator")
-exists_parser.add_argument("filename")
-
-list_parser = subparsers.add_parser("list")
-
-delete_parser = subparsers.add_parser("delete")
-delete_parser.add_argument("generator")
-delete_parser.add_argument("filename")
-
-fixup_parser = subparsers.add_parser("fixup")
-fixup_parser.add_argument("filelist")
-
-deploy_local_parser = subparsers.add_parser("deploy-local")
-deploy_local_parser.add_argument("system_root", type=Path)
-
-deploy_parser = subparsers.add_parser("deploy")
-
-args = vars(parser.parse_args())
-
-with open(args["config"]) as f:
-    config = json.loads(f.read())
-
-host_directory = Path(config["hostDirectory"])
-target_directory = Path(config["targetDirectory"])
-
-
-def host_secret_path(generator, filename):
-    return host_directory / "generators" / generator / "files" / filename
-
-
-def target_secret_path(generator, filename):
-    return target_directory / generator / filename
-
-
-def list_host_secrets():
-    out = []
-    if host_directory.exists():
-        for generator in host_directory.iterdir():
-            for file in (generator / "files").iterdir():
-                out.append((generator.name, file.name))
-    return out
-
-
-def get_secret(generator, file, out_path):
-    identity = config["generators"][generator]["identity"]["host"]
-    command = [
-        "age",
-        "--decrypt",
-        "--identity",
-        identity,
-        "--output",
-        out_path,
-        host_secret_path(generator, file),
-    ]
-
-    subprocess.run(command, check=True)
-
-
-def set_secret(generator, filename, in_path):
-    out_path = host_secret_path(generator, filename)
-    out_path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
-
-    command = ["age", "--encrypt", "--output", out_path]
-    for pub_key in config["generators"][generator]["publicKeys"]:
-        command += ["--recipient", pub_key]
-    command += [in_path]
-
-    subprocess.run(command, check=True)
-
-
-def parse_file_list(lines):
-    pairs = []
-    for line in lines:
-        if not line:
-            continue
-
-        parts = line.strip().split()
-        if len(parts) != 2:
-            raise Exception(f"Malformed file list line: {line}")
-
-        [generator, filename] = parts
-        pairs.append((generator, filename))
-
-    return pairs
-
-
-if args["command"] == "get":
-    generator = args["generator"]
-    get_secret(generator, args["filename"], os.environ["out"])
-elif args["command"] == "set":
-    set_secret(args["generator"], args["filename"], os.environ["in"])
-elif args["command"] == "exists":
-    if not host_secret_path(args["generator"], args["filename"]).exists():
-        sys.exit(42)
-elif args["command"] == "list":
-    for generator, filename in list_host_secrets():
-        print(f"{generator} {filename}")
-elif args["command"] == "delete":
-    host_secret_path(args["generator"], args["filename"]).unlink(missing_ok=True)
-elif args["command"] == "fixup":
-    with tempfile.NamedTemporaryFile() as fp:
-        fp = Path(fp.name)
-        for generator, filename in parse_file_list(args["filelist"].split("\n")):
-            get_secret(generator, filename, fp)
-            set_secret(generator, filename, fp)
-elif args["command"] == "deploy-local":
-    sys_root = args["system_root"]
-    if not sys_root.exists():
-        raise Exception(f"Directory '{sys_root}' does not exist")
-    for generator, filename in parse_file_list(sys.stdin):
-        in_path = host_secret_path(generator, filename)
-        if not in_path.exists():
-            raise Exception(f"Missing secret file '{generator}/{filename}'")
-
-        out_path = target_secret_path(generator, filename)
-        # TODO: is there a better way to do this?
-        out_path = Path(f"{sys_root}{out_path}")
-        out_path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
-        in_path.copy(out_path)
-elif args["command"] == "deploy":
-    with tarfile.open("sample.tar.gz", "w|", fileobj=sys.stdout.buffer) as tar:
-        for generator, filename in parse_file_list(sys.stdin):
-            in_path = host_secret_path(generator, filename)
-            if not in_path.exists():
-                raise Exception(f"Missing secret file '{generator}/{filename}'")
-
-            tar.add(in_path, arcname=f"{generator}/{filename}")
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
deleted file mode 100644
index aad90ee5564d..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ lib, config, ... }:
-let
-  cfg = config.vars.plain;
-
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
-  options.vars.plain = {
-    hostDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/vars-ng-ng-plain/host/${config.networking.hostName}";
-      description = ''
-        The directory where the plain backend will store variables on the host
-        machine.
-      '';
-    };
-
-    targetDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/vars-ng-ng-plain/target";
-      description = ''
-        The directory where the age backend will store variables on the target
-        machine.
-      '';
-    };
-  };
-
-  config.vars = {
-    defaultGeneratorBackend = "plain";
-    generatorBackends.plain = {
-      get = mkScript "get" ''
-        out=''${out:?} # Make shellcheck happy
-        cat ${cfg.hostDirectory}/generators/"$1"/files/"$2" > "$out"
-      '';
-      set = mkScript "set" ''
-        in=''${in:?} # Make shellcheck happy
-        mkdir -p ${cfg.hostDirectory}/generators/"$1"/files/
-        cat "$in" > ${cfg.hostDirectory}/generators/"$1"/files/"$2"
-      '';
-      exists = mkScript "exists" ''
-        if [[ ! -f ${cfg.hostDirectory}/generators/"$1"/files/"$2" ]]; then
-          exit 42
-        fi
-      '';
-
-      delete = mkScript "delete" ''
-        rm -rf ${cfg.hostDirectory}/generators/"$1"/files/"$2"
-      '';
-
-      # This example showcases that scripts can be written in any language
-      list =
-        pkgs:
-        pkgs.writers.writePython3 "list" { } ''
-          from pathlib import Path
-          base = Path("${cfg.hostDirectory}/generators")
-          if base.exists():
-              for generator in base.iterdir():
-                  for file in (generator / "files").iterdir():
-                      print(f"{generator.name} {file.name}")
-        '';
-
-      deploy.local = mkScript "deploy-local" ''
-        # NOTE: this script will not parse the input file list (my bash-fu is
-        # not strong enough...). It will instead push all the secrets to the
-        # target machine :p
-
-        if [[ ! -d "$1" ]]; then
-          echo "System root not found" 1>&2
-          exit 1
-        fi
-
-        if [[ -d "${cfg.hostDirectory}/generators" ]]; then
-          for generator in "${cfg.hostDirectory}/generators"/*; do
-            [[ -d "$generator" ]] || continue
-            files="$generator/files"
-            [[ -d "$files" ]] || continue
-            for file in "$files"/*; do
-              [[ -e "$file" ]] || continue
-              dir="$1/${cfg.targetDirectory}/$(basename "$generator")"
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
-          path = "${cfg.targetDirectory}/${generator.name}/${name}";
-        };
-    };
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
deleted file mode 100644
index 061fd63260b0..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-let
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
-    defaultPromptBackend = "simple";
-    promptBackends.simple.script = mkScript "prompt" ''
-      out=''${out:?} # Make shellcheck happy
-
-      prompt="$2"
-      if [[ ! -z "$3" ]]; then
-        prompt="$prompt ($3)"
-      fi
-
-      if [[ "$1" == "line" ]]; then
-        read -rp "$prompt: " text
-        echo -n "$text" > "$out"
-      elif [[ "$1" == "hidden" ]]; then
-        read -srp "$prompt: " text
-        echo ""
-        echo -n "$text" > "$out"
-      elif [[ "$1" == "multiline" ]]; then
-        echo "<$prompt>" > "$out"
-        $EDITOR "$out"
-      else
-        exit 1
-      fi
-    '';
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
deleted file mode 100644
index b69930506d0e..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib, modulesPath, ... }:
-{
-  imports = [
-    "${modulesPath}/security/vars.nix"
-    ./backend-plain.nix
-    ./backend-prompt.nix
-    ./backend-age.nix
-  ];
-
-  vars = {
-    age.publicKeys = [
-      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
-      "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
-    ];
-
-    age.identity.host = ./key-host.txt;
-    age.identity.target = ./key-target.txt;
-
-    age.ssh.target = "root@lapetus.overlay.moonythm.dev";
-    age.ssh.identity = "/home/moon/.ssh/id_ed25519";
-
-    prompts.example.label = "Your name";
-    prompts.example.description = "the person to address the greeting to";
-    prompts.example.type = "multiline";
-
-    generators.example = {
-      prompts = [ "example" ];
-      files.example.local = true;
-      script =
-        pkgs:
-        pkgs.writeScript "gen-example" ''
-          #!/bin/sh
-          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          echo "Hewwo $(cat "$prompts/example")!" > "$out/example"
-        '';
-    };
-
-    generators.derived = {
-      backend = "age";
-      dependencies = [ "example" ];
-      files.derived = { };
-      script =
-        pkgs:
-        pkgs.writeScript "gen-derived" ''
-          #!/bin/sh
-          export PATH="${
-            lib.makeBinPath [
-              pkgs.coreutils
-              pkgs.cowsay
-            ]
-          }"
-          cat $in/example/example | cowsay > $out/derived
-        '';
-    };
-
-    generators.derivedPlain = {
-      dependencies = [ "derived" ];
-      files.derived.local = true;
-      script =
-        pkgs:
-        pkgs.writeScript "gen-derived-plain" ''
-          #!/bin/sh
-          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          cat $in/derived/derived > $out/derived
-        '';
-    };
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/key-host.txt b/pkgs/by-name/ni/nixos-vars/example/config/key-host.txt
deleted file mode 100644
index 01152af848dc..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/key-host.txt
+++ /dev/null
@@ -1,3 +0,0 @@
-# created: 2026-07-14T16:25:42+02:00
-# public key: age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3
-AGE-SECRET-KEY-1CFFCTZ6AAG82DKYU0SNKDKHQ9FCYJM6CJNTNMT5AE78255JHH2CS33SSVC
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/key-target.txt b/pkgs/by-name/ni/nixos-vars/example/config/key-target.txt
deleted file mode 100644
index 2e3cebb371c5..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config/key-target.txt
+++ /dev/null
@@ -1,3 +0,0 @@
-# created: 2026-07-15T15:00:22+02:00
-# public key: age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat
-AGE-SECRET-KEY-1F32QQWYAPQFF76RQ4Q8ZLLCSYCZKEED89A8A880YT4LDJZZ2SGAQQHM3G9
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock b/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
deleted file mode 100644
index bd5197e9fbbc..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  "nodes": {
-    "nixpkgs": {
-      "locked": {
-        "lastModified": 1786393488,
-        "narHash": "sha256-WFP4dchjwBn9Gf806sxrVA1OWsbGqpP/uwUHYPvX+aw=",
-        "owner": "starlitcanopy",
-        "repo": "nixpkgs",
-        "rev": "fa1db85d35c981df697a23dc27d226b63b63a75e",
-        "type": "github"
-      },
-      "original": {
-        "owner": "starlitcanopy",
-        "ref": "master",
-        "repo": "nixpkgs",
-        "type": "github"
-      }
-    },
-    "root": {
-      "inputs": {
-        "nixpkgs": "nixpkgs"
-      }
-    }
-  },
-  "root": "root",
-  "version": 7
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
deleted file mode 100644
index 16845bd3a974..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  inputs.nixpkgs.url = "github:starlitcanopy/nixpkgs?ref=master";
-
-  outputs = inputs: {
-    nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
-      system = "aarch64-linux";
-
-      modules = [ ../config ];
-    };
-
-    # Example of how one can override the host package set!
-    varsConfigurations.differentArch =
-      let
-        pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
-      in
-      pkgsHost.nixos-vars.jsonify {
-        inherit pkgsHost;
-        configuration = inputs.self.nixosConfigurations.example;
-      };
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
deleted file mode 100644
index c7f13b04b9f4..000000000000
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  mkShell,
-  nixosTests,
-  python3,
-  python3Packages,
-  ruff,
-  makeWrapper,
-  bubblewrap,
-}:
-
-python3Packages.buildPythonApplication {
-  __structuredAttrs = true;
-
-  name = "nixos-vars";
-  format = "pyproject";
-  nativeBuildInputs = [
-    python3Packages.setuptools
-    makeWrapper
-  ];
-  src = ./src;
-
-  postFixup = ''
-    wrapProgram $out/bin/nixos-vars \
-      --prefix PATH : ${bubblewrap}/bin
-  '';
-
-  passthru.devShell = mkShell {
-    packages = [
-      python3
-      bubblewrap
-      ruff
-    ];
-  };
-
-  passthru.tests = {
-    inherit (nixosTests)
-      nixos-vars-basic-generators
-      ;
-  };
-
-  # This is perhaps not a good idea?
-  passthru.jsonify = import ./src/nixos_vars/nix/jsonify.nix;
-
-  meta = {
-    description = "NixOS secret management abstraction";
-    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-vars";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      lassulus
-      prescientmoon
-    ];
-    mainProgram = "nixos-vars";
-  };
-}
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__init__.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__init__.py
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py
deleted file mode 100644
index 9ae637f13cd5..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py
+++ /dev/null
@@ -1,4 +0,0 @@
-from .cli import main
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py
deleted file mode 100644
index 30eb89941859..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py
+++ /dev/null
@@ -1,62 +0,0 @@
-from dataclasses import dataclass
-from pathlib import Path
-from typing import Optional, Any, Self, Mapping, List
-from .error import VarsError
-
-
-@dataclass
-class VarsArgs:
-    file: Optional[Path]
-    flake: Optional[str]
-    json: Optional[str]
-    attr: Optional[str]
-    disable_sandbox: bool
-    dry_run: bool
-    local: Optional[str]  # "deploy" only
-    generators: List[str]  # "generate" only
-    set: Mapping[str, str]  # "generate" only
-    command: str  # gotta figure out how to type this properly
-    verbose: str
-
-    def from_dict(d: Mapping[str, Any]) -> Self:
-        # This one is only in the dict when the "generate" command is used.
-        # I wish we had proper sum types...
-        if "generators" not in d:
-            d["generators"] = []
-        if "local" not in d:
-            d["local"] = None
-
-        setArgDict = dict()
-        if "set" in d:
-            for arg in d["set"]:
-                try:
-                    key, value = arg.split(",")
-                    if key in setArgDict:
-                        raise VarsError(
-                            f"Multiple --set arguments received for generator '{key}'"
-                        )
-                    setArgDict[key] = Path(value)
-                except ValueError:
-                    raise VarsError(f"--set expects key=value pairs: '{arg}' given")
-        d["set"] = setArgDict
-
-        args = VarsArgs(**d)
-
-        configSources = []
-
-        if args.file is not None:
-            configSources.append(args.file)
-        if args.flake is not None:
-            configSources.append(args.flake)
-        if args.json is not None:
-            configSources.append(args.json)
-
-        if len(configSources) != 1:
-            raise VarsError(
-                "Precisely one of the --file, --flake, or --json flags must be provided"
-            )
-
-        if args.attr and not args.file:
-            raise VarsError("--attr is only supported for --file")
-
-        return args
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py
deleted file mode 100644
index 65038bde7304..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py
+++ /dev/null
@@ -1,131 +0,0 @@
-import argparse
-import sys
-from pathlib import Path
-from .error import VarsError
-from .eval import evaluate_config
-from .generate import generate_vars
-from .gc import collect_garbage
-from .args import VarsArgs
-from .deploy import deploy
-
-
-def common_args(parser: argparse.ArgumentParser):
-    parser.add_argument(
-        "-f",
-        "--file",
-        type=Path,
-        default=None,
-        metavar="<file>",
-        help="Path to config.nix",
-    )
-
-    parser.add_argument(
-        "-F",
-        "--flake",
-        type=str,
-        default=None,
-        metavar="<flake-uri#name>",
-        help="Flake-based alternative to --file",
-    )
-
-    parser.add_argument(
-        "-j",
-        "--json",
-        type=str,
-        default=None,
-        metavar="<file>",
-        help="Parse the vars configuration from the given JSON file",
-    )
-
-    parser.add_argument(
-        "-A",
-        "--attr",
-        type=str,
-        metavar="<attr-path>",
-        help="Gets the attribute at the given path",
-    )
-
-    parser.add_argument(
-        "--dry-run",
-        action="store_true",
-        help="Print what would be done without executing",
-    )
-
-    parser.add_argument(
-        "--no-sandbox",
-        action="store_true",
-        dest="disable_sandbox",
-        help="Do not run the generator scripts inside bubblewrap",
-    )
-
-    parser.add_argument(
-        "-v",
-        "--verbose",
-        action="store_true",
-        help="Print all the logs generated by the various scripts",
-    )
-
-
-def main() -> None:
-    parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
-
-    # Global arguments
-    subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
-
-    eval_parser = subparsers.add_parser("evaluate")
-
-    common_args(eval_parser)
-    gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
-    common_args(gen_parser)
-    gen_parser.add_argument(
-        "-g",
-        "--generator",
-        dest="generators",
-        metavar="<generator>",
-        type=str,
-        default=[],
-        action="append",
-        help="Generator(s) to force the regeneration of.",
-    )
-    gen_parser.add_argument(
-        "-s",
-        "--set",
-        dest="set",
-        metavar="<generator=path>",
-        type=str,
-        default=[],
-        action="append",
-        help="Generator(s) to force the regeneration of.",
-    )
-
-    gc_parser = subparsers.add_parser("collect-garbage", help="Delete stale secrets")
-
-    common_args(gc_parser)
-    deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
-    common_args(deploy_parser)
-    deploy_parser.add_argument(
-        "-l",
-        "--local",
-        type=str,
-        metavar="<sytem-root>",
-        help="Deploy to a locally attached filesystem",
-    )
-
-    args = parser.parse_args()
-    args = VarsArgs.from_dict(vars(args))
-
-    try:
-        config = evaluate_config(args)
-        if args.command == "evaluate":
-            print(config)
-        elif args.command == "generate":
-            generate_vars(args, config)
-        elif args.command == "collect-garbage":
-            collect_garbage(args, config)
-        elif args.command == "deploy":
-            deploy(args, config)
-        else:
-            raise VarsError(f"Command '{args.command}' is not implemented :(")
-    except VarsError as e:
-        print(str(e), file=sys.stderr)
-        exit(1)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
deleted file mode 100644
index e2ecb7958e40..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
+++ /dev/null
@@ -1,188 +0,0 @@
-from dataclasses import dataclass
-from typing import Mapping, List, Any, Set, Self, Optional
-from .error import VarsError
-import re
-
-
-safe_name_regex = re.compile("^[a-zA-Z0-9:_\\.-]*$")
-
-
-@dataclass
-class VarsPromptBackend:
-    name: str
-    script: str
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsPromptBackend(name=name, script=json["script"])
-
-
-@dataclass
-class VarsPrompt:
-    name: str
-    label: str
-    description: Optional[str]
-    backend: str
-    type: str  # There's probably a way to type this properly..
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsPrompt(
-            name=name,
-            label=json["label"],
-            description=json["description"],
-            backend=json["backend"],
-            type=json["type"],
-        )
-
-
-@dataclass
-class VarsGeneratorBackend:
-    name: str
-    get: Optional[str]
-    set: str
-    exists: str
-    delete: Optional[str]
-    list: Optional[str]
-    fixup: Optional[str]
-    deployRemote: Optional[str]
-    deployLocal: Optional[str]
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsGeneratorBackend(
-            name=name,
-            get=json["get"],
-            set=json["set"],
-            exists=json["exists"],
-            delete=json.get("delete"),
-            list=json.get("list"),
-            fixup=json.get("fixup"),
-            deployRemote=json["deploy"].get("remote"),
-            deployLocal=json["deploy"].get("local"),
-        )
-
-
-@dataclass
-class VarsFile:
-    name: str
-    local: bool
-
-    def from_jsom(name: str, json: Any) -> Self:
-        if safe_name_regex.search(name) is None:
-            raise VarsError(
-                f"File '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
-            )
-
-        return VarsFile(name=name, local=json["local"])
-
-
-@dataclass
-class VarsGenerator:
-    name: str
-    backend: str
-    script: str
-    dependencies: List[str]
-    prompts: List[str]
-    files: Mapping[str, VarsFile]
-
-    def from_jsom(name: str, json: Any) -> Self:
-        if safe_name_regex.search(name) is None:
-            raise VarsError(
-                f"Generator '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
-            )
-
-        result = VarsGenerator(
-            name=name,
-            backend=json["backend"],
-            script=json["script"],
-            dependencies=json["dependencies"],
-            prompts=json["prompts"],
-            files={},
-        )
-
-        for k, v in json["files"].items():
-            result.files[k] = VarsFile.from_jsom(k, v)
-
-        return result
-
-
-@dataclass
-class VarsConfig:
-    prompts: Mapping[str, VarsPrompt]
-    promptBackends: Mapping[str, VarsPromptBackend]
-
-    generators: Mapping[str, VarsGenerator]
-    generatorBackends: Mapping[str, VarsGeneratorBackend]
-
-    def from_jsom(json: Any) -> Self:
-        result = VarsConfig({}, {}, {}, {})
-
-        for k, v in json["prompts"].items():
-            result.prompts[k] = VarsPrompt.from_jsom(k, v)
-
-        for k, v in json["promptBackends"].items():
-            result.promptBackends[k] = VarsPromptBackend.from_jsom(k, v)
-
-        for k, v in json["generators"].items():
-            result.generators[k] = VarsGenerator.from_jsom(k, v)
-
-        for k, v in json["generatorBackends"].items():
-            result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(k, v)
-
-        referencedPrompts: Set[str] = set()
-        referencedGenerators: Set[str] = set()
-        referencedGeneratorBackends: Set[str] = set()
-        referencedPromptBackends: Set[str] = set()
-
-        for name, gen in result.generators.items():
-            referencedGenerators.update(gen.dependencies)
-            referencedPrompts.update(gen.prompts)
-            referencedGeneratorBackends.add(gen.backend)
-
-        for name, prompt in result.prompts.items():
-            referencedPromptBackends.add(prompt.backend)
-
-        if missingPromptBackends := referencedPromptBackends - set(
-            result.promptBackends.keys()
-        ):
-            missingList = ", ".join(sorted(missingPromptBackends))
-            raise VarsError(
-                f"The following prompt backends are referenced but not defined: {missingList}"
-            )
-
-        if missingPrompts := referencedPrompts - set(result.prompts.keys()):
-            missingList = ", ".join(sorted(missingPrompts))
-            raise VarsError(
-                f"The following prompts are referenced but not defined: {missingList}"
-            )
-
-        if missingGeneratorBackends := referencedGeneratorBackends - set(
-            result.generatorBackends.keys()
-        ):
-            missingList = ", ".join(sorted(missingGeneratorBackends))
-            raise VarsError(
-                f"The following generator backends are referenced but not defined: {missingList}"
-            )
-
-        if missingGenerators := referencedGenerators - set(result.generators.keys()):
-            missingList = ", ".join(sorted(missingGenerators))
-            raise VarsError(
-                f"The following generators are referenced but not defined: {missingList}"
-            )
-
-        return result
-
-    def files_for_backend(
-        self: Self,
-        backend: VarsGeneratorBackend,
-        no_local: bool = False,
-    ) -> List[tuple[str, str]]:
-        files = []
-        for generator in self.generators.values():
-            if generator.backend != backend.name:
-                continue
-
-            for file in generator.files.values():
-                # Checks that no_local implies !file.local
-                if not no_local or no_local and not file.local:
-                    files.append((generator.name, file.name))
-
-        return files
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
deleted file mode 100644
index ffabf2a6858a..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
+++ /dev/null
@@ -1,21 +0,0 @@
-from .args import VarsArgs
-from .config import VarsConfig
-from .generate import generate_vars
-from .exec import deploy_secrets
-
-
-def deploy(args: VarsArgs, config: VarsConfig):
-    generate_vars(args, config)
-
-    print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
-
-    for backend in config.generatorBackends.values():
-        files = config.files_for_backend(backend, no_local=True)
-
-        if not files:
-            print(f"- Skipping '{backend.name}' (no files to deploy)")
-            continue
-
-        print(f"- '{backend.name}' ({len(files)} file(s))")
-        if not args.dry_run:
-            deploy_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py
deleted file mode 100644
index 275a7d4dbe80..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py
+++ /dev/null
@@ -1,4 +0,0 @@
-class VarsError(Exception):
-    """Base exception for vars-ng errors."""
-
-    pass
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
deleted file mode 100644
index a8133d70f451..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
+++ /dev/null
@@ -1,81 +0,0 @@
-import json
-import subprocess
-import functools
-from pathlib import Path
-from typing import Any, Optional
-from .error import VarsError
-from .args import VarsArgs
-from .config import VarsConfig
-
-jsonify_path = Path(__file__).parent / "nix" / "jsonify.nix"
-with open(jsonify_path) as f:
-    jsonify_source = f.read()
-
-
-def evaluate_config(args: VarsArgs) -> VarsConfig:
-    return VarsConfig.from_jsom(evaluate_config_raw(args))
-
-
-def evaluate_config_raw(args: VarsArgs) -> Any:
-    if args.json is not None:
-        try:
-            with open(args.json) as f:
-                return json.loads(f.read())
-        except json.decoder.JSONDecodeError as e:
-            raise VarsError(f"Error parsing JSON: {e}")
-    elif args.flake is not None:
-        expr = f"configuration: ({jsonify_source}) {{ inherit configuration; }}"
-        evalCommand = [
-            "nix",
-            "eval",
-            "--json",
-            args.flake,
-            "--apply",
-            expr,
-        ]
-
-        if args.verbose:
-            evalCommand.append("--show-trace")
-    elif args.file is not None:
-        expr = f"""
-({jsonify_source}) {{
-    configuration = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
-    pkgsDefault = import {nixpkgs_path()} {{}};
-}}
-"""
-        evalCommand = [
-            "nix-instantiate",
-            "--eval",
-            "--json",
-            "--strict",
-            "--expr",
-            "--read-write-mode",
-            expr,
-        ]
-
-    try:
-        result = subprocess.run(
-            evalCommand,
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        return json.loads(result.stdout)
-    except subprocess.CalledProcessError as e:
-        raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
-
-
-@functools.cache
-def nixpkgs_path() -> Optional[str]:
-    try:
-        result = subprocess.run(
-            ["nix-instantiate", "--find-file", "nixpkgs"],
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        return result.stdout.strip()
-    except subprocess.CalledProcessError:
-        return None
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
deleted file mode 100644
index 81dc958851d5..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
+++ /dev/null
@@ -1,308 +0,0 @@
-import os
-import subprocess
-import graphlib
-import functools
-from typing import List, Set
-from pathlib import Path
-from .config import (
-    VarsConfig,
-    VarsGeneratorBackend,
-    VarsGenerator,
-    VarsFile,
-    VarsPrompt,
-)
-from .error import VarsError
-from .args import VarsArgs
-
-
-@functools.cache
-def build_binary(path: Path) -> Path:
-    try:
-        result = subprocess.run(
-            ["nix-store", "--realise", path],
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        return result.stdout.strip()
-    except subprocess.CalledProcessError as e:
-        raise VarsError(f"Error building '{path}':\n{e.stderr}")
-
-
-def file_exists(
-    args: VarsArgs,
-    backend: VarsGeneratorBackend,
-    generator: VarsGenerator,
-    file: VarsFile,
-) -> bool:
-    binary = build_binary(backend.exists)
-    result = subprocess.run(
-        [binary, generator.name, file.name],
-        capture_output=not args.verbose,
-        text=True,
-    )
-
-    if result.returncode == 42:
-        return False
-
-    try:
-        result.check_returncode()
-        return True
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
-        )
-
-
-def get_secret(
-    args: VarsArgs,
-    config: VarsConfig,
-    generator: VarsGenerator,
-    file: VarsFile,
-    out: Path,
-):
-    backend = config.generatorBackends[generator.backend]
-    if backend.get is None:
-        raise VarsError(
-            f"Backend '{backend.name}' has no 'get' script, yet the generator ''{generator.name}' requires one"
-        )
-
-    binary = build_binary(backend.get)
-    try:
-        env = os.environ.copy()
-        env["out"] = out
-        subprocess.run(
-            [binary, generator.name, file.name],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-            env=env,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error getting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def set_secret(
-    args: VarsArgs,
-    config: VarsConfig,
-    generator: VarsGenerator,
-    file: VarsFile,
-    at: Path,
-):
-    backend = config.generatorBackends[generator.backend]
-    binary = build_binary(backend.set)
-    try:
-        env = os.environ.copy()
-        env["in"] = at
-        subprocess.run(
-            [binary, generator.name, file.name],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-            env=env,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error setting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-# NOTE: we take strings here instead of proper VarsBackend/VarsFile object since
-# the secrets to be deleted might no longer exist in the configuration (e.g.
-# while garbage collecting).
-def delete_secret(
-    args: VarsArgs,
-    config: VarsConfig,
-    backend: VarsGeneratorBackend,
-    gen_name: str,
-    file_name: str,
-):
-    binary = build_binary(backend.delete)
-    try:
-        subprocess.run(
-            [binary, gen_name, file_name],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error deleting secret '{gen_name}/{file_name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def list_secrets(
-    config: VarsConfig, backend: VarsGeneratorBackend
-) -> Set[tuple[str, str]]:
-    binary = build_binary(backend.list)
-    try:
-        pairs = set()
-        result = subprocess.run(
-            [binary],
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        for line in result.stdout.strip().split("\n"):
-            if not line:
-                continue
-
-            parts = line.strip().split()
-            if len(parts) == 2:
-                pairs.add((parts[0], parts[1]))
-            else:
-                raise VarsError(
-                    f"Malformed output for list script in backend '{backend.name}': {line}"
-                )
-
-        return pairs
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error listing secrets for the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def deploy_secrets(
-    args: VarsArgs,
-    config: VarsConfig,
-    backend: VarsGeneratorBackend,
-    files: List[tuple[str, str]],
-):
-    inputLines = []
-    for generator, filename in files:
-        inputLines.append(f"{generator} {filename}")
-
-    local = args.local is not None
-    script = backend.deployLocal if local else backend.deployRemote
-    if script is None:
-        scriptName = "deploy.local" if local else "deploy.remote"
-        raise VarsError(f"Backend '{backend.name}' has no '{scriptName}' script")
-
-    binary = build_binary(script)
-    try:
-        subprocess.run(
-            [binary, args.local] if local else [binary],
-            input="\n".join(inputLines),
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running deploy via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
-    backend = config.promptBackends[prompt.backend]
-    binary = build_binary(backend.script)
-    try:
-        env = os.environ.copy()
-        env["out"] = out
-        command = [binary, prompt.type, prompt.label]
-        if prompt.description:
-            command.append(prompt.description)
-        subprocess.run(
-            command,
-            env=env,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def execution_order(config: VarsConfig) -> List[str]:
-    ts = graphlib.TopologicalSorter()
-
-    for name, gen in config.generators.items():
-        ts.add(name, *gen.dependencies)
-
-    try:
-        return list(ts.static_order())
-    except Exception as e:
-        raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
-
-
-# Returns a sublist of execution_order which only contains the generators
-# that need to be rebuilt.
-#
-# Optionally accepts a list of generators that must forcefully be included in
-# the returned list.
-def rebuild_order(
-    args: VarsArgs,
-    config: VarsConfig,
-    regenerate: List[str],
-) -> List[str]:
-    order = []
-
-    print("Rebuild order:")
-    for item in execution_order(config):
-        generator = config.generators[item]
-
-        if item in regenerate:
-            print(f"- '{item}' (forced)")
-            order.append(item)
-            continue
-
-        for dep in generator.dependencies:
-            if dep in order:
-                print(f"- '{item}' (dependency '{dep}' has changed)")
-                order.append(item)
-                break
-        else:
-            for file in generator.files.values():
-                backend = config.generatorBackends[generator.backend]
-                if not file_exists(args, backend, generator, file):
-                    print(f"- '{item}' (file '{file.name}' is missing)")
-                    order.append(item)
-                    break
-            else:
-                print(f"- Skipping '{item}'")
-
-    return order
-
-
-def fixup_all(args: VarsArgs, config: VarsConfig):
-    print("Running fixup scripts:")
-
-    errors = []
-    for backend in config.generatorBackends.values():
-        files = config.files_for_backend(backend)
-
-        if not backend.fixup:
-            print(f"- Skipping '{backend.name}' (no fixup script)")
-            continue
-        elif not files:
-            print(f"- Skipping '{backend.name}' (no files)")
-            continue
-        else:
-            print(f"- '{backend.name}' ({len(files)} file(s))")
-
-        if args.dry_run:
-            continue
-
-        inputLines = []
-        for generator, filename in files:
-            inputLines.append(f"{generator} {filename}")
-
-        binary = build_binary(backend.fixup)
-        try:
-            subprocess.run(
-                [binary, "\n".join(inputLines)],
-                capture_output=not args.verbose,
-                text=True,
-                check=True,
-            )
-        except subprocess.CalledProcessError as e:
-            errors.append(
-                f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
-            )
-
-    if errors:
-        raise VarsError("\n".join(errors))
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py
deleted file mode 100644
index cf889779d573..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py
+++ /dev/null
@@ -1,32 +0,0 @@
-from .args import VarsArgs
-from .config import VarsConfig
-from .exec import list_secrets, delete_secret, fixup_all
-
-
-def collect_garbage(args: VarsArgs, config: VarsConfig):
-    for backend in config.generatorBackends.values():
-        if not backend.list or not backend.delete:
-            print(f"Skipping '{backend.name}': missing 'list' or 'delete' script")
-
-            continue
-
-        secrets = list_secrets(config, backend)
-        specified = set()
-        for generator in config.generators.values():
-            for file in generator.files.values():
-                specified.add((generator.name, file.name))
-
-        unspecified = secrets - specified
-        if not unspecified:
-            print(f"Skipping '{backend.name}': nothing to collect")
-            continue
-
-        print(f"Backend '{backend.name}':")
-        for gen_name, file_name in sorted(unspecified):
-            if args.dry_run:
-                print(f"- Would delete '{gen_name}/{file_name}'")
-            else:
-                print(f"- Deleting '{gen_name}/{file_name}'")
-                delete_secret(args, file, backend, gen_name, file_name)
-
-    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py
deleted file mode 100644
index 063ff3b7bcc3..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py
+++ /dev/null
@@ -1,151 +0,0 @@
-import os
-import tempfile
-import subprocess
-from pathlib import Path
-from .args import VarsArgs
-from .config import VarsConfig
-from .exec import (
-    rebuild_order,
-    build_binary,
-    get_secret,
-    set_secret,
-    fixup_all,
-    run_prompt,
-)
-from .error import VarsError
-
-
-def generate_vars(args: VarsArgs, config: VarsConfig):
-    order = rebuild_order(args, config, args.generators)
-
-    for gen_name in args.generators:
-        if gen_name not in config.generators:
-            raise VarsError(f"Invalid generator '{gen_name}'")
-
-    # NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
-    # single temporary directory is not a concern.
-    with tempfile.TemporaryDirectory() as temp:
-        temp = Path(temp)
-
-        print("Evaluating prompts:")
-
-        prompt_dir = temp / "prompts"
-        os.makedirs(prompt_dir)
-
-        for prompt in config.prompts.values():
-            required_by = []
-            for gen_name in order:
-                generator = config.generators[gen_name]
-                if prompt.name in generator.prompts:
-                    required_by.append(gen_name)
-
-            if required_by:
-                requirements = ", ".join(f"'{r}'" for r in required_by)
-                print(f"- '{prompt.name}' (required by {requirements})")
-
-                if not args.dry_run:
-                    run_prompt(config, prompt, prompt_dir / prompt.name)
-            else:
-                print(f"- Skipping '{prompt.name}'")
-
-        for entry in order:
-            in_dir = temp / "generators" / entry / "in"
-            os.makedirs(in_dir)
-
-            out_dir = temp / "generators" / entry / "out"
-            os.makedirs(out_dir)
-
-            prompt_in_dir = temp / "generators" / entry / "prompts"
-            os.makedirs(prompt_in_dir)
-
-            generator = config.generators[entry]
-            binary = build_binary(generator.script)
-
-            print(f"Generating '{entry}'")
-            if args.dry_run:
-                continue
-
-            for name in generator.prompts:
-                (prompt_dir / name).copy(prompt_in_dir / name)
-
-            for dep_name in generator.dependencies:
-                dep = config.generators[dep_name]
-                os.makedirs(in_dir / dep_name)
-                for file in dep.files.values():
-                    try:
-                        get_secret(
-                            args,
-                            config,
-                            dep,
-                            file,
-                            in_dir / dep_name / file.name,
-                        )
-                    except subprocess.CalledProcessError as e:
-                        raise VarsError(
-                            f"Error getting '{entry}/{file.name}': {e.stderr}"
-                        )
-
-            try:
-                env = os.environ.copy()
-                env["in"] = in_dir
-                env["out"] = out_dir
-
-                if args.disable_sandbox:
-                    subprocess.run(
-                        [binary],
-                        env=env,
-                        capture_output=not args.verbose,
-                        check=True,
-                        text=True,
-                    )
-                else:
-                    subprocess.run(
-                        [
-                            "bwrap",
-                            "--unshare-all",
-                            "--ro-bind",
-                            "/nix/store",
-                            "/nix/store",
-                            "--ro-bind",
-                            "/bin",
-                            "/bin",
-                            "--ro-bind",
-                            "/usr/bin",
-                            "/usr/bin",
-                            "--ro-bind",
-                            in_dir,
-                            in_dir,
-                            "--ro-bind",
-                            prompt_in_dir,
-                            prompt_in_dir,
-                            "--bind",
-                            out_dir,
-                            out_dir,
-                            "--clearenv",
-                            "--setenv",
-                            "in",
-                            in_dir,
-                            "--setenv",
-                            "out",
-                            out_dir,
-                            "--setenv",
-                            "prompts",
-                            prompt_in_dir,
-                            binary,
-                        ],
-                        capture_output=not args.verbose,
-                        check=True,
-                        text=True,
-                    )
-            except subprocess.CalledProcessError as e:
-                raise VarsError(f"Error generating '{entry}': {e.stderr}")
-
-            for file in generator.files.values():
-                try:
-                    set_secret(args, config, generator, file, out_dir / file.name)
-                except subprocess.CalledProcessError as e:
-                    raise VarsError(f"Error setting '{entry}/{file.name}': {e.stderr}")
-
-    print(f"Successfully (re)run {len(order)} generator(s).")
-
-    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
deleted file mode 100644
index 87b3f96c93ef..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-# Takes a configuration and prepares it to be consumed by the Python CLI.
-#
-# There's three kinds of supported configurations:
-# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
-#   instance)
-# - evaluated NixOS configurations (the options will be extracted from the
-#   respective NixOS module)
-# - evaluated vars configurations (the script will then be a NO-OP), i.e.
-#   objects already matching the vars schema (TODO: document this)
-#
-# Note that this file is *not* a Nix(OS) module! This will automatically be
-# evaluated by the vars CLI.
-#
-# Parameters:
-# - `configuration`: The thing to actually turn into a vars configuration.
-# - `phgsTarget`: the package set to use for the target system. Will fallback
-#   to the package set the configuration was evaluated with (for NixOS
-#   configurations) or to `pkgsDefault` otherwise.
-# - `pkgsDefault`: a default for when the `pkgsTarget` is not otherwise
-#   specified. Passed from the CLI.
-# - `pkgsHost`: the package set to use for the host system. Will fall back to
-#   the resolved package set for the target machine.
-#
-# People who want to write custom Nix(OS)-modules for use with the vars CLI
-# should write an accompanying `jsonify`-esque function, and pass its output to
-# the CLI. As long as the output matches the vars configuration schema (TODO:
-# document that), this function will leave said output untouched and let the
-# CLI do its thing.
-{
-  configuration,
-  pkgsTarget ? null,
-  pkgsHost ? null,
-  pkgsDefault ? null,
-}:
-let
-  pkgsTarget' =
-    if pkgsTarget != null then
-      pkgsTarget
-    else if configuration._type or null == "configuration" then
-      configuration.pkgs
-    else if pkgsDefault != null then
-      pkgsDefault
-    else
-      throw "Cannot infer the package set for the target machine.";
-
-  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
-
-  inherit (pkgsHost') lib;
-
-  # If the configuration has been evaluated already, simply keep it that way.
-  # Otherwise, evaluate it.
-  cfg =
-    if configuration._type or null == "configuration" then
-      configuration.config.vars
-    else
-      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
-        modules = [ configuration ];
-      }).config.vars;
-
-  # Generator scripts might have to run on a different system from the target
-  # machine's. As a result, they are not merely packages, but functions from
-  # package sets to packages.
-  #
-  # Note that, when possible, we want to be "lazy" about building said
-  # derivations. In particular, we want Nix to realise the derivation files on
-  # disk, but not build them. This works pretty nicely out of the box when using
-  # the .drvPath attribute of a derivation.
-  #
-  # Still, some people might not pass a derivation here, but instead a
-  # non-top-level store-path (for example, "${pkgs.foo}/bin/goo"). We want to
-  # support this as well, so we detect such paths and wrap them in a tiny proxy
-  # script. This feels a bit hacky, but we couldn't find a better way to not
-  # throw away the string's context when converting it to JSON (for consumption
-  # from the Python side).
-  evalDeferredPackage =
-    pkg:
-    if pkg == null then
-      null
-    else
-      let
-        forced = pkg pkgsHost';
-        drv =
-          if forced.type or null == "derivation" then
-            forced
-          else
-            pkgsHost'.writeScript "vars-wrapper-script" ''
-              #!/bin/sh
-              exec ${forced} "$@"
-            '';
-      in
-      drv.drvPath;
-in
-# We want this function to be idempotent. That is, we want running it repeatedly
-# to produce the same result as only running it once. This is useful since
-# advanced users might prefer to manually call this in order to override the
-# various package sets involved. The Python CLI has no way of knowing whether
-# that has taken place, so it runs this function by itself nonetheless, hence
-# why we have to turn that into a no-op.
-#
-# Last but not least, as specified in the top-level comment, we also want to
-# support people writing their own Nix(OS)-modules / `jsonify`-esque functions
-# for use with the CLI, which this also accomplishes.
-if configuration._type or null == "vars-configuration" then
-  configuration
-else
-  {
-    _type = "vars-configuration";
-
-    promptBackends = lib.mapAttrs' (_: backend: {
-      inherit (backend) name;
-      value = {
-        script = evalDeferredPackage backend.script;
-      };
-    }) cfg.promptBackends;
-
-    prompts = lib.mapAttrs' (_: prompt: {
-      inherit (prompt) name;
-      value = {
-        inherit (prompt)
-          label
-          description
-          type
-          backend
-          ;
-      };
-    }) cfg.prompts;
-
-    generatorBackends = lib.mapAttrs' (_: backend: {
-      inherit (backend) name;
-      value = {
-        get = evalDeferredPackage backend.get;
-        set = evalDeferredPackage backend.set;
-        exists = evalDeferredPackage backend.exists;
-        delete = evalDeferredPackage backend.delete;
-        list = evalDeferredPackage backend.list;
-        fixup = evalDeferredPackage backend.fixup;
-        deploy.local = evalDeferredPackage backend.deploy.local;
-        deploy.remote = evalDeferredPackage backend.deploy.remote;
-      };
-    }) cfg.generatorBackends;
-
-    generators = lib.mapAttrs' (_: generator: {
-      inherit (generator) name;
-      value = {
-        inherit (generator) prompts dependencies backend;
-        script = evalDeferredPackage generator.script;
-        files = lib.mapAttrs' (_: file: {
-          inherit (file) name;
-          value = {
-            inherit (file) local;
-          };
-        }) generator.files;
-      };
-    }) cfg.generators;
-  }
diff --git a/pkgs/by-name/ni/nixos-vars/src/pyproject.toml b/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
deleted file mode 100644
index 13ae096c7d97..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
+++ /dev/null
@@ -1,9 +0,0 @@
-[project]
-name = "nixos-vars"
-version = "0.1.0"
-
-[project.scripts]
-nixos-vars = "nixos_vars.cli:main"
-
-[tool.setuptools.package-data]
-nixos_vars = ["nix/*"]
