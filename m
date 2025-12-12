From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/nspawn-container: run-nspawn as cli application
Date: Fri, 12 Dec 2025 21:20:53 +0000
Message-ID: <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
In-Reply-To: <470248@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248/commits/1e3c78f75d1cba608d2a57c95859f8f5924f8c97
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nspawn-container/default.nix              | 42 +++++------------
 .../nspawn-container/run-nspawn/package.nix   |  8 +++-
 .../run-nspawn/src/pyproject.toml             |  5 +-
 .../run-nspawn/src/run_nspawn/__init__.py     | 46 ++++++++++++++++++-
 4 files changed, 66 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index f7f7016289e0..c3dc37f1f269 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -220,37 +220,17 @@ in
 
     system.build.nspawn =
       let
-        toPythonStr =
-          s:
-          assert builtins.typeOf s == "string";
-          # Hack: JSON strings are (AFAIK) valid Python expressions that
-          # represent the exact same string.
-          builtins.toJSON s;
-
-        toPythonExpression = data: /* python */ "json.loads(${toPythonStr (builtins.toJSON data)})";
+        run-nspawn = pkgs.callPackage ./run-nspawn { };
+        commandLineOptions = lib.cli.toCommandLineShellGNU { } {
+          container-name = config.system.name;
+          root-dir = cfg.rootDir;
+          interfaces-json = builtins.toJSON (lib.attrValues cfg.allInterfaces);
+          init = "${config.system.build.toplevel}/init";
+          cmdline-json = builtins.toJSON cfg.cmdline;
+        };
       in
-      pkgs.writers.writePython3Bin "run-${config.system.name}-nspawn"
-        {
-          libraries = ps: [
-            (pkgs.callPackage ./run-nspawn { python3Packages = ps; })
-          ];
-        }
-        ''
-          import json
-          import os
-          import sys
-          from pathlib import Path
-
-          import run_nspawn
-
-          run_nspawn.run(
-            container_name=${toPythonStr config.system.name},  # noqa
-            root_dir_str=Path(os.environ.get("RUN_NSPAWN_ROOT_DIR", ${toPythonStr cfg.rootDir})),  # noqa
-            interfaces=${toPythonExpression (lib.attrValues cfg.allInterfaces)},  # noqa
-            nspawn_options=${toPythonExpression config.virtualisation.systemd-nspawn.options} + sys.argv[1:],  # noqa
-            init=${toPythonStr "${config.system.build.toplevel}/init"},  # noqa
-            cmdline=${toPythonExpression cfg.cmdline},  # noqa
-          )
-        '';
+      pkgs.writers.writeDashBin "run-${config.system.name}-nspawn" ''
+        exec ${lib.getExe run-nspawn} ${commandLineOptions} ${lib.escapeShellArgs config.virtualisation.systemd-nspawn.options} "$@"
+      '';
   };
 }
diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/package.nix b/nixos/modules/virtualisation/nspawn-container/run-nspawn/package.nix
index 08b07c6b8cfa..4f7a0e68748b 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/package.nix
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/package.nix
@@ -1,5 +1,5 @@
 {
-  buildPythonPackage,
+  buildPythonApplication,
   e2fsprogs,
   iproute2,
   lib,
@@ -9,7 +9,7 @@
   systemd,
 }:
 
-buildPythonPackage {
+buildPythonApplication {
   pname = "run-nspawn";
   version = "1.0";
   pyproject = true;
@@ -47,4 +47,8 @@ buildPythonPackage {
     echo -e "\x1b[32m## run ruff format\x1b[0m"
     ruff format --check --diff .
   '';
+
+  meta = {
+    mainProgram = "run-nspawn";
+  };
 }
diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/pyproject.toml b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/pyproject.toml
index e67bb76c3c24..6fb4fe4336dc 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/pyproject.toml
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/pyproject.toml
@@ -4,7 +4,10 @@ build-backend = "setuptools.build_meta"
 
 [project]
 name = "run-nspawn"
-version = "0.0.0"
+version = "1.0"
+
+[project.scripts]
+run-nspawn = "run_nspawn:main"
 
 [tool.setuptools.packages]
 find = {}
diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index 333bd5634366..99f50038fd7c 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -11,7 +11,6 @@ from pathlib import Path
 
 logger = logging.getLogger()
 
-
 # Install a SIGTERM handler so all our context managers get a chance to
 # clean up.
 signal.signal(signal.SIGTERM, lambda _signum, _frame: sys.exit(0))
@@ -204,3 +203,48 @@ def run(
             )
 
         sys.exit(exit_code)
+
+
+def main():
+    import argparse
+    import json
+
+    arg_parser = argparse.ArgumentParser()
+    arg_parser.add_argument(
+        "--container-name", required=True, help="Name of the container"
+    )
+    arg_parser.add_argument(
+        "--root-dir",
+        required=True,
+        help="Path to container root directory (overridable with RUN_NSPAWN_ROOT_DIR)",
+    )
+    arg_parser.add_argument(
+        "--interfaces-json",
+        dest="interfaces",
+        type=json.loads,
+        required=True,
+        help="JSON-encoded list of interfaces, each with 'name' and 'vlan' fields",
+    )
+    arg_parser.add_argument("--init", required=True, help="Path to init binary")
+    arg_parser.add_argument(
+        "--cmdline-json",
+        dest="cmdline",
+        type=json.loads,
+        default=[],
+        help="JSON-encoded list of command line arguments to pass to init",
+    )
+    # Parse only known args to allow for extra args to be passed to systemd-nspawn.
+    args, nspawn_options = arg_parser.parse_known_args()
+
+    run(
+        container_name=args.container_name,
+        root_dir_str=os.getenv("RUN_NSPAWN_ROOT_DIR", default=args.root_dir),
+        interfaces=args.interfaces,
+        nspawn_options=nspawn_options,
+        init=args.init,
+        cmdline=args.cmdline,
+    )
+
+
+if __name__ == "__main__":
+    main()
