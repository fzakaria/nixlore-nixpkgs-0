From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tools: add system.tools.nixos-rebuild.useNom option
Date: Mon, 27 Jul 2026 18:41:13 +0000
Message-ID: <546382.patch.f56f20445c30@nixpkgs.nixlore.dev>
In-Reply-To: <546382@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382/commits/f56f20445c306ed4409a046226a6f8089b48317a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabled, nixos-rebuild is built with useNom = true, pinning nix-output-monitor in its wrapper and using it to display local builds on a terminal.

Add a NixOS test covering the wrapper pinning, the non-terminal fallback to plain Nix, nom activation under a pty (via script(1)), and the NIXOS_REBUILD_USE_NOM=0 override.
---
 nixos/modules/installer/tools/tools.nix      |  7 +++
 nixos/tests/all-tests.nix                    |  3 ++
 nixos/tests/nixos-rebuild/use-nom.nix        | 49 ++++++++++++++++++++
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix |  1 +
 4 files changed, 60 insertions(+)
 create mode 100644 nixos/tests/nixos-rebuild/use-nom.nix

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index da2e3288936d..cd213f740b37 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -75,6 +75,7 @@ let
   nixos-install = pkgs.nixos-install.override { };
   nixos-rebuild-ng = pkgs.nixos-rebuild-ng.override {
     nix = config.nix.package;
+    useNom = config.system.tools.nixos-rebuild.useNom;
   };
 
   defaultFlakeTemplate = ''
@@ -322,6 +323,12 @@ in
       (
         { config, ... }:
         {
+          options.system.tools.nixos-rebuild.useNom = lib.mkEnableOption ''
+            using nix-output-monitor (nom) to display local builds in
+            nixos-rebuild. A pinned nom is added to nixos-rebuild's
+            wrapper, and used whenever stderr is a terminal
+          '';
+
           options.system.tools.nixos-rebuild.enableRun0Elevation = lib.mkEnableOption ''
             support for being targeted by `nixos-rebuild --elevate=run0
             --ask-elevate-password`.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f07ccfa273f0..a6c3c565ae78 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1201,6 +1201,9 @@ in
   nixos-rebuild-target-host = runTest {
     imports = [ ./nixos-rebuild/target-host.nix ];
   };
+  nixos-rebuild-use-nom = runTestOn [ "x86_64-linux" ] {
+    imports = [ ./nixos-rebuild/use-nom.nix ];
+  };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixpkgs-config-allow-unfree =
     pkgs.callPackage ../modules/misc/nixpkgs/test-nixpkgs-config-allow-unfree.nix
diff --git a/nixos/tests/nixos-rebuild/use-nom.nix b/nixos/tests/nixos-rebuild/use-nom.nix
new file mode 100644
index 000000000000..0a283ca0070e
--- /dev/null
+++ b/nixos/tests/nixos-rebuild/use-nom.nix
@@ -0,0 +1,49 @@
+{ mkConfigFile, ... }:
+{
+  name = "nixos-rebuild-use-nom";
+
+  imports = [ ./common.nix ];
+
+  nodes.machine = {
+    system.tools.nixos-rebuild.useNom = true;
+  };
+
+  testScript =
+    let
+      configFile = mkConfigFile ''
+        system.tools.nixos-rebuild.useNom = true;
+      '';
+
+      # The debug log line emitted when nix-output-monitor is selected
+      marker = "to monitor the build";
+    in
+    # python
+    ''
+      machine.start()
+      machine.succeed("udevadm settle")
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("nixos-generate-config")
+      machine.copy_from_host(
+          "${configFile}",
+          "/etc/nixos/configuration.nix",
+      )
+
+      with subtest("nom is pinned in the wrapper PATH"):
+          machine.succeed("grep -q nix-output-monitor \"$(type -P nixos-rebuild)\"")
+
+      with subtest("Falls back to plain Nix when stderr is not a terminal"):
+          output = machine.succeed("nixos-rebuild build -v 2>&1")
+          assert "${marker}" not in output, f"nom used without a terminal: {output}"
+
+      with subtest("Uses nom on a terminal"):
+          output = machine.succeed("script -qec 'nixos-rebuild build -v' /dev/null")
+          assert "${marker}" in output, f"nom not used on a terminal: {output}"
+
+      with subtest("NIXOS_REBUILD_USE_NOM=0 disables nom on a terminal"):
+          output = machine.succeed(
+              "NIXOS_REBUILD_USE_NOM=0 script -qec 'nixos-rebuild build -v' /dev/null"
+          )
+          assert "${marker}" not in output, f"nom used despite NIXOS_REBUILD_USE_NOM=0: {output}"
+    '';
+}
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 3b80ced875de..dfc183c1fb2d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -98,6 +98,7 @@ python3Packages.buildPythonApplication rec {
           nixos-rebuild-specialisations
           nixos-rebuild-store-path
           nixos-rebuild-target-host
+          nixos-rebuild-use-nom
           ;
         repl = callPackage ./tests/repl.nix { };
         # NOTE: this is a passthru test rather than a build-time test because we
