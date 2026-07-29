From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] nixos-secrets: extract common example backends into their own directory
Date: Wed, 29 Jul 2026 18:52:44 +0000
Message-ID: <547171.patch.bf2ca64f5f37@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/bf2ca64f5f37e93b1e27472a0f576705e5219b8f
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-secrets/README.md       |   2 +-
 .../example/basic-config/default.nix          |  70 ++++++
 .../example/common/backend-age.nix            | 199 ++++++++++++++++++
 .../example/common/backend-age.py             | 150 +++++++++++++
 .../example/common/backend-plain.nix          | 101 +++++++++
 .../example/common/backend-prompt.nix         |  37 ++++
 .../nixos-secrets/example/common/key-host.txt |   3 +
 .../example/common/key-target.txt             |   3 +
 .../example/config/backend-age.nix            | 199 ------------------
 .../example/config/backend-age.py             | 150 -------------
 .../example/config/backend-plain.nix          | 101 ---------
 .../example/config/backend-prompt.nix         |  37 ----
 .../nixos-secrets/example/config/default.nix  |  68 ------
 .../nixos-secrets/example/config/key-host.txt |   3 -
 .../example/config/key-target.txt             |   3 -
 .../ni/nixos-secrets/example/flake/flake.nix  |   2 +-
 16 files changed, 565 insertions(+), 563 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/common/backend-age.py
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/common/key-host.txt
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/common/key-target.txt
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/default.nix
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt
 delete mode 100644 pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt

diff --git a/pkgs/by-name/ni/nixos-secrets/README.md b/pkgs/by-name/ni/nixos-secrets/README.md
index 1b06a6ba5b2d..2c553f1c3028 100644
--- a/pkgs/by-name/ni/nixos-secrets/README.md
+++ b/pkgs/by-name/ni/nixos-secrets/README.md
@@ -284,4 +284,4 @@ One can also sidestep going through Nix-lang altogether by using the `--json` fl
 
 ## Available backends
 
-We are currently not planning to ship a production-ready backend alongside the CLI. The goal of the interface is to be lean enough such that anyone can write a simple backend meeting their needs in their language of choice. Still, two (currently somewhat scuffed) example backends can be found in [`example/config`](./example/config)
+We are currently not planning to ship a production-ready backend alongside the CLI. The goal of the interface is to be lean enough such that anyone can write a simple backend meeting their needs in their language of choice. Still, two (currently somewhat scuffed) example backends can be found in [`example/common`](./example/common).
diff --git a/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix b/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix
new file mode 100644
index 000000000000..23ced641c493
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix
@@ -0,0 +1,70 @@
+{ lib, modulesPath, ... }:
+{
+  imports = [
+    "${modulesPath}/security/secrets.nix"
+    ../common/backend-plain.nix
+    ../common/backend-prompt.nix
+    ../common/backend-age.nix
+  ];
+
+  secrets = {
+    age.publicKeys = [
+      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
+      "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
+    ];
+
+    age.identity.host = ../common/key-host.txt;
+    age.identity.target = ../common/key-target.txt;
+
+    # I should probably set these to something else... These are the values I
+    # used while testing things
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
new file mode 100644
index 000000000000..a7cc421e1b0e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.py b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.py
new file mode 100644
index 000000000000..e5226390fe48
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.py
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix
new file mode 100644
index 000000000000..40dd4d81817d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix
new file mode 100644
index 000000000000..1f41abac112c
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/key-host.txt b/pkgs/by-name/ni/nixos-secrets/example/common/key-host.txt
new file mode 100644
index 000000000000..01152af848dc
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/key-host.txt
@@ -0,0 +1,3 @@
+# created: 2026-07-14T16:25:42+02:00
+# public key: age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3
+AGE-SECRET-KEY-1CFFCTZ6AAG82DKYU0SNKDKHQ9FCYJM6CJNTNMT5AE78255JHH2CS33SSVC
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/key-target.txt b/pkgs/by-name/ni/nixos-secrets/example/common/key-target.txt
new file mode 100644
index 000000000000..2e3cebb371c5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/key-target.txt
@@ -0,0 +1,3 @@
+# created: 2026-07-15T15:00:22+02:00
+# public key: age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat
+AGE-SECRET-KEY-1F32QQWYAPQFF76RQ4Q8ZLLCSYCZKEED89A8A880YT4LDJZZ2SGAQQHM3G9
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix
deleted file mode 100644
index a7cc421e1b0e..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.nix
+++ /dev/null
@@ -1,199 +0,0 @@
-{
-  config,
-  lib,
-  ...
-}:
-let
-  cfg = config.secrets.age;
-
-  # This data will get encoded as JSON, and passed to every invocation of the
-  # backend's CLI.
-  ageNixConfig = {
-    generators = lib.pipe config.secrets.generators [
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
-      raw = pkgs.writers.writePython3Bin "secrets-age-backend" {
-        flakeIgnore = [
-          "W191"
-          "E501"
-        ];
-      } scriptSource;
-    in
-    lib.getExe (
-      pkgs.symlinkJoin {
-        name = "secrets-age-backend";
-        paths = [ raw ];
-        buildInputs = [ pkgs.makeWrapper ];
-        postBuild = ''
-          wrapProgram $out/bin/secrets-age-backend \
-            --set PATH ${cfg.package pkgs}/bin \
-            --add-flags "${ageJSONConfig} ${command}"
-        '';
-      }
-    );
-in
-{
-  options.secrets.age = {
-    package = lib.mkOption {
-      type = lib.types.functionTo lib.types.pathInStore;
-      default = pkgs: pkgs.age;
-      description = "The package to use for the 'age' CLI";
-    };
-
-    hostDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/secrets-ng-ng-age/host/${config.networking.hostName}";
-      description = ''
-        The directory where the age backend will store encrypted variables on the
-        host machine.
-      '';
-    };
-
-    targetDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/secrets-ng-ng-age/target";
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
-      example = "/var/lib/nixos-secrets/age.key";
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
-  options.secrets.generators = lib.mkOption {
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
-  config.secrets.generatorBackends.age = {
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py b/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py
deleted file mode 100644
index e5226390fe48..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/backend-age.py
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
-parser = argparse.ArgumentParser(description="secrets-age-backend")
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix
deleted file mode 100644
index 40dd4d81817d..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/backend-plain.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ lib, config, ... }:
-let
-  cfg = config.secrets.plain;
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
-  options.secrets.plain = {
-    hostDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/secrets-ng-ng-plain/host/${config.networking.hostName}";
-      description = ''
-        The directory where the plain backend will store variables on the host
-        machine.
-      '';
-    };
-
-    targetDirectory = lib.mkOption {
-      type = lib.types.str;
-      default = "/var/lib/secrets-ng-ng-plain/target";
-      description = ''
-        The directory where the age backend will store variables on the target
-        machine.
-      '';
-    };
-  };
-
-  config.secrets = {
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix b/pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix
deleted file mode 100644
index 1f41abac112c..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/backend-prompt.nix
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
-  secrets = {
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/default.nix b/pkgs/by-name/ni/nixos-secrets/example/config/default.nix
deleted file mode 100644
index 507a9ad2a6ab..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib, modulesPath, ... }:
-{
-  imports = [
-    "${modulesPath}/security/secrets.nix"
-    ./backend-plain.nix
-    ./backend-prompt.nix
-    ./backend-age.nix
-  ];
-
-  secrets = {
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
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt b/pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt
deleted file mode 100644
index 01152af848dc..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/key-host.txt
+++ /dev/null
@@ -1,3 +0,0 @@
-# created: 2026-07-14T16:25:42+02:00
-# public key: age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3
-AGE-SECRET-KEY-1CFFCTZ6AAG82DKYU0SNKDKHQ9FCYJM6CJNTNMT5AE78255JHH2CS33SSVC
diff --git a/pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt b/pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt
deleted file mode 100644
index 2e3cebb371c5..000000000000
--- a/pkgs/by-name/ni/nixos-secrets/example/config/key-target.txt
+++ /dev/null
@@ -1,3 +0,0 @@
-# created: 2026-07-15T15:00:22+02:00
-# public key: age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat
-AGE-SECRET-KEY-1F32QQWYAPQFF76RQ4Q8ZLLCSYCZKEED89A8A880YT4LDJZZ2SGAQQHM3G9
diff --git a/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix b/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix
index 8c0aa8890859..ce814800ffb4 100644
--- a/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-secrets/example/flake/flake.nix
@@ -5,7 +5,7 @@
     nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
       system = "aarch64-linux";
 
-      modules = [ ../config ];
+      modules = [ ../basic-config ];
     };
 
     # Example of how one can override the host package set!
