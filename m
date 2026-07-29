From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] nixos-vars: Add a basic NixOS test
Date: Wed, 29 Jul 2026 18:51:30 +0000
Message-ID: <547171.patch.a272c57ad4b2@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/a272c57ad4b2388550beac58cdda813bf7cc0954
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the test requires disabling the Nix sandbox to run, as
internet connectivity is currently a prerequisite for running the CLI.
We'll discuss this in today's meetup.

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix_vars/eval.py   |  4 +-
 .../tests/basic-generators/config/backend.nix | 51 +++++++++++++++++++
 .../tests/basic-generators/config/config1.nix | 24 +++++++++
 .../tests/basic-generators/config/config2.nix | 25 +++++++++
 .../tests/basic-generators/test.nix           | 37 ++++++++++++++
 5 files changed, 139 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
index d135e7013a78..80daf94fc0d1 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/eval.py
@@ -27,10 +27,10 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
 	elif args.file is not None:
 		expr = f"""
 import {jsonify} {{
-	config = (import ./{args.file}){"" if args.attr is None else f".{args.attr}"};
+	config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
-		evalCommand = ["--impure", "-E", expr]
+		evalCommand = ["--impure", "--expr", expr]
 
 	try:
 		result = subprocess.run(
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
new file mode 100644
index 000000000000..233f31e32df7
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
@@ -0,0 +1,51 @@
+let
+  noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
+  root = "/tmp/vars-demo";
+  mkBackendScript =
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
+    defaultGeneratorBackend = "example";
+    generatorBackends.example = {
+      get = mkBackendScript "get" ''
+        out=''${out:?} # Make shellcheck happy
+        cat ${root}/generators/"$1"/files/"$2" > "$out"
+      '';
+      set = mkBackendScript "set" ''
+        in=''${in:?} # Make shellcheck happy
+        mkdir -p ${root}/generators/"$1"/files/
+        cat "$in" > ${root}/generators/"$1"/files/"$2"
+      '';
+      exists = mkBackendScript "exists" ''
+        if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
+          exit 42
+        fi
+      '';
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
+      deploy = noop;
+      fixup = noop; # This one's optional, but I wanted to make sure that works
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
new file mode 100644
index 000000000000..0b866ac00d67
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
@@ -0,0 +1,24 @@
+{
+  imports = [ ./backend.nix ];
+  vars = {
+    generators.example = {
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeShellScript "gen-example" ''
+          echo "Hewwo!" > $out/example
+        '';
+    };
+
+    generators.derived = {
+      dependencies = [ "example" ];
+      files.derived = { };
+      script =
+        pkgs:
+        pkgs.writeShellScript "gen-derived" ''
+          ${pkgs.coreutils}/bin/cat $in/example/example \
+            | ${pkgs.lib.getExe pkgs.cowsay} > $out/derived
+        '';
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
new file mode 100644
index 000000000000..a04469a33fe1
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
@@ -0,0 +1,25 @@
+{
+  imports = [ ./backend.nix ];
+
+  vars = {
+    generators.example = {
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeShellScript "gen-example" ''
+          echo "Hewwo!" > $out/example
+        '';
+    };
+
+    generators.derived = {
+      dependencies = [ "example" ];
+      files.derived2 = { };
+      script =
+        pkgs:
+        pkgs.writeShellScript "gen-derived" ''
+          ${pkgs.coreutils}/bin/cat $in/example/example \
+            | ${pkgs.lib.getExe pkgs.cowsay} > $out/derived2
+        '';
+    };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
new file mode 100644
index 000000000000..d4862b8cc00e
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -0,0 +1,37 @@
+let
+  sources = import ../../npins;
+  pkgs = import sources.nixpkgs { };
+  nix-vars = pkgs.python3Packages.callPackage ../../nix-vars.nix { };
+in
+
+pkgs.testers.runNixOSTest {
+  name = "basic-generators";
+
+  nodes.machine = {
+    nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
+    environment.systemPackages = [ nix-vars ];
+    environment.etc."nixos".source = ./config;
+    nix.settings.experimental-features = [
+      "nix-command"
+      "flakes"
+    ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    # We ensure this works even if there's nothing there to garbage collect
+    machine.succeed("nix-vars -f /etc/nixos/config1.nix collect-garbage")
+    machine.succeed("nix-vars -f /etc/nixos/config1.nix generate")
+    t.assertEqual("Hewwo!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
+    t.assertIn("< Hewwo! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
+
+    machine.succeed("nix-vars -f /etc/nixos/config2.nix collect-garbage")
+    machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
+
+    machine.succeed("nix-vars -f /etc/nixos/config2.nix generate")
+    t.assertIn("< Hewwo! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
+
+    # Should be a no-op
+    machine.succeed("nix-vars -f /etc/nixos/config2.nix collect-garbage")
+  '';
+}
