From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos-vars: move test to the proper spot + fix some dangling paths
Date: Wed, 29 Jul 2026 18:52:07 +0000
Message-ID: <547171.patch.ac0ae2312ed8@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/ac0ae2312ed8f6397c370a19c84c838a24c1badb
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../basic-generators/config/backend.nix       | 93 +++++++++++++++++++
 .../basic-generators/config/config1.nix       | 40 ++++++++
 .../basic-generators/config/config2.nix       | 41 ++++++++
 .../nixos-vars/basic-generators/default.nix   | 56 +++++++++++
 .../tests/nixos-vars/collect-vars-scripts.nix | 32 +++++++
 .../ni/nixos-vars/example/flake/flake.nix     |  2 +-
 pkgs/by-name/ni/nixos-vars/package.nix        | 10 ++
 .../tests/basic-generators/config/backend.nix | 93 -------------------
 .../tests/basic-generators/config/config1.nix | 36 -------
 .../tests/basic-generators/config/config2.nix | 38 --------
 .../tests/basic-generators/test.nix           | 61 ------------
 .../nixos-vars/tests/collect-vars-scripts.nix | 32 -------
 13 files changed, 274 insertions(+), 261 deletions(-)
 create mode 100644 nixos/tests/nixos-vars/basic-generators/config/backend.nix
 create mode 100644 nixos/tests/nixos-vars/basic-generators/config/config1.nix
 create mode 100644 nixos/tests/nixos-vars/basic-generators/config/config2.nix
 create mode 100644 nixos/tests/nixos-vars/basic-generators/default.nix
 create mode 100644 nixos/tests/nixos-vars/collect-vars-scripts.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 65e5fcbfa3b7..77d36ff42eb9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1307,6 +1307,7 @@ in
   nixos-rebuild-target-host = runTest {
     imports = [ ./nixos-rebuild-target-host.nix ];
   };
+  nixos-vars-basic-generators = runTest ./nixos-vars/basic-generators;
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixpkgs-config-allow-unfree =
     pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix
diff --git a/nixos/tests/nixos-vars/basic-generators/config/backend.nix b/nixos/tests/nixos-vars/basic-generators/config/backend.nix
new file mode 100644
index 000000000000..668a30824a64
--- /dev/null
+++ b/nixos/tests/nixos-vars/basic-generators/config/backend.nix
@@ -0,0 +1,93 @@
+{ lib, ... }:
+let
+  noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
+  rootHost = "/tmp/vars-demo";
+  rootTarget = "/tmp/vars-demo"; # Absolute in the context of the target system!
+  mkBackendScript =
+    name: text: pkgs:
+    pkgs.writeScript name ''
+      #!/bin/sh
+      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+      ${text}
+    '';
+in
+{
+  vars = {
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
+      deploy = mkBackendScript "deploy" ''
+        echo "Not implemented :(" 1>&2
+        exit 1
+      '';
+
+      deployLocal = mkBackendScript "deployLocal" ''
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
diff --git a/nixos/tests/nixos-vars/basic-generators/config/config1.nix b/nixos/tests/nixos-vars/basic-generators/config/config1.nix
new file mode 100644
index 000000000000..0c8a0cce7e55
--- /dev/null
+++ b/nixos/tests/nixos-vars/basic-generators/config/config1.nix
@@ -0,0 +1,40 @@
+{ lib, modulesPath, ... }:
+{
+  imports = [
+    ./backend.nix
+    "${modulesPath}/security/vars.nix"
+  ];
+
+  vars = {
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
diff --git a/nixos/tests/nixos-vars/basic-generators/config/config2.nix b/nixos/tests/nixos-vars/basic-generators/config/config2.nix
new file mode 100644
index 000000000000..e3325b1f7a43
--- /dev/null
+++ b/nixos/tests/nixos-vars/basic-generators/config/config2.nix
@@ -0,0 +1,41 @@
+{ lib, modulesPath, ... }:
+{
+  imports = [
+    ./backend.nix
+    "${modulesPath}/security/vars.nix"
+  ];
+
+  vars = {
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
diff --git a/nixos/tests/nixos-vars/basic-generators/default.nix b/nixos/tests/nixos-vars/basic-generators/default.nix
new file mode 100644
index 000000000000..b5a1f27dcefe
--- /dev/null
+++ b/nixos/tests/nixos-vars/basic-generators/default.nix
@@ -0,0 +1,56 @@
+{
+  name = "nixos-vars-basic-generators";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
+      environment.systemPackages = [ pkgs.nixos-vars ];
+      environment.etc."nixos".source = ./config;
+      nix.settings.experimental-features = [
+        "nix-command"
+        "flakes"
+      ];
+
+      system.extraDependencies = [
+        (import ../collect-vars-scripts.nix {
+          inherit pkgs;
+          config = ./config/config1.nix;
+        })
+        (import ../collect-vars-scripts.nix {
+          inherit pkgs;
+          config = ./config/config2.nix;
+        })
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    # We ensure this works even if there's nothing there to garbage collect
+    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config1.nix")
+    machine.succeed("nix-vars generate -f /etc/nixos/config1.nix")
+    t.assertEqual("Hewwo placeholder!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
+    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
+
+    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix")
+    machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
+
+    machine.succeed("nix-vars generate -f /etc/nixos/config2.nix")
+    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
+
+    # Should be a no-op
+    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
+
+    # "derived" depends on "example"
+    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
+
+    machine.succeed("mkdir /tmp/system")
+    machine.succeed("nix-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
+    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/vars-demo/derived/derived2"))
+
+    # We haven't yet implemented this!
+    machine.fail("nix-vars deploy -f /etc/nixos/config2.nix")
+  '';
+}
diff --git a/nixos/tests/nixos-vars/collect-vars-scripts.nix b/nixos/tests/nixos-vars/collect-vars-scripts.nix
new file mode 100644
index 000000000000..7298149b112f
--- /dev/null
+++ b/nixos/tests/nixos-vars/collect-vars-scripts.nix
@@ -0,0 +1,32 @@
+# The vars CLI needs to call Nix at runtime. This would usually fail inside a
+# NixOS test, as the VM has no network access.
+#
+# This module takes a NixOS configuration, collects every vars-related
+# derivation, and returns their combined closures. Said closure can later be
+# added to `system.extraDependencies`.
+{ pkgs, config }:
+let
+  inherit (pkgs) lib;
+  evaluated = pkgs.nixos-vars.jsonify {
+    inherit config;
+    pkgsHost = pkgs;
+    pkgsTarget = pkgs;
+  };
+  derivations = [
+    (lib.mapAttrsToList (_: x: [
+      x.delete
+      x.deploy
+      x.deployLocal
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
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index b9460f874049..bdd318dd465c 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -5,7 +5,7 @@
     nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
       system = "aarch64-linux";
 
-      modules = [ ../config.nix ];
+      modules = [ ../config ];
     };
 
     # Example of how one can override the host package set!
diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 99a8780bf502..0fd9994354e0 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkShell,
+  nixosTests,
   python3,
   python3Packages,
   ruff,
@@ -37,4 +38,13 @@ python3Packages.buildPythonApplication {
       age # Here to ease playing with the age backend
     ];
   };
+
+  passthru.tests = {
+    inherit (nixosTests)
+      nixos-vars-basic-generators
+      ;
+  };
+
+  # This is maybe not a good idea?
+  passthru.jsonify = import ./nix_vars/nix/jsonify.nix;
 }
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
deleted file mode 100644
index a582ad0479a4..000000000000
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/backend.nix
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
-      deploy = mkBackendScript "deploy" ''
-        echo "Not implemented :(" 1>&2 
-        exit 1
-      '';
-
-      deployLocal = mkBackendScript "deployLocal" ''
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
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
deleted file mode 100644
index b55bf25943d0..000000000000
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, ... }:
-{
-  imports = [ ./backend.nix ];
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
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
deleted file mode 100644
index e54039be4469..000000000000
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, ... }:
-{
-  imports = [ ./backend.nix ];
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
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
deleted file mode 100644
index bf4462082903..000000000000
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-let
-  pkgs' = import ../../../../../.. { };
-  nix-vars = pkgs: pkgs.python314Packages.callPackage ../../package.nix { };
-in
-
-pkgs'.testers.runNixOSTest {
-  name = "basic-generators";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      nix.nixPath = [ "nixpkgs=${pkgs.path}" ];
-      environment.systemPackages = [ (nix-vars pkgs) ];
-      environment.etc."nixos".source = ./config;
-      nix.settings.experimental-features = [
-        "nix-command"
-        "flakes"
-      ];
-
-      system.extraDependencies = [
-        (import ../collect-vars-scripts.nix {
-          inherit pkgs;
-          config = ./config/config1.nix;
-        })
-        (import ../collect-vars-scripts.nix {
-          inherit pkgs;
-          config = ./config/config2.nix;
-        })
-      ];
-    };
-
-  testScript = ''
-    machine.wait_for_unit("default.target")
-    # We ensure this works even if there's nothing there to garbage collect
-    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config1.nix")
-    machine.succeed("nix-vars generate -f /etc/nixos/config1.nix")
-    t.assertEqual("Hewwo placeholder!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
-    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
-
-    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix")
-    machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
-
-    machine.succeed("nix-vars generate -f /etc/nixos/config2.nix")
-    t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
-
-    # Should be a no-op
-    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
-
-    # "derived" depends on "example"
-    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
-
-    machine.succeed("mkdir /tmp/system")
-    machine.succeed("nix-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
-    t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/vars-demo/derived/derived2"))
-
-    # We haven't yet implemented this!
-    machine.fail("nix-vars deploy -f /etc/nixos/config2.nix")
-  '';
-}
diff --git a/pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix b/pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix
deleted file mode 100644
index 439825756399..000000000000
--- a/pkgs/by-name/ni/nixos-vars/tests/collect-vars-scripts.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-# The vars CLI needs to call Nix at runtime. This would usually fail inside a
-# NixOS test, as the VM has no network access.
-#
-# This module takes a NixOS configuration, collects every vars-related
-# derivation, and returns their combined closures. Said closure can later be
-# added to `system.extraDependencies`.
-{ pkgs, config }:
-let
-  inherit (pkgs) lib;
-  evaluated = import ../nix_vars/nix/jsonify.nix {
-    inherit config;
-    pkgsHost = pkgs;
-    pkgsTarget = pkgs;
-  };
-  derivations = [
-    (lib.mapAttrsToList (_: x: [
-      x.delete
-      x.deploy
-      x.deployLocal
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
