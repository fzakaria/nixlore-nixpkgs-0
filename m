From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/asusd: make config restoration optional
Date: Sat, 01 Aug 2026 10:21:58 +0000
Message-ID: <548037.patch.c76a902bca9b@nixpkgs.nixlore.dev>
In-Reply-To: <548037@nixpkgs.nixlore.dev>
References: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037/commits/c76a902bca9b1e3cbe48f44c9a21b6dfc638dc99
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/asusd.nix | 37 +++++++++++++-------
 nixos/tests/asusd.nix                     | 41 +++++++++++++----------
 2 files changed, 48 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index 0e70c94444a7..0e26c49bb369 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -20,8 +20,8 @@ let
   managedConfigFiles = lib.filterAttrs (_: value: value != null) configFiles;
   configPath = name: "asusd/${name}";
   managedConfigDescription = ''
-    The declared content is restored before each asusd start. Changes made at runtime
-    persist until the service restarts.
+    By default, the declared content is restored before each asusd start. Set
+    {option}`services.asusd.restoreConfigs` to `false` to preserve runtime changes.
   '';
 in
 {
@@ -72,6 +72,15 @@ in
 
         package = lib.mkPackageOption pkgs "asusctl" { };
 
+        restoreConfigs = lib.mkOption {
+          type = bool;
+          default = true;
+          description = ''
+            Whether to restore declared configuration files before each asusd start.
+            Disable this to preserve runtime changes across service restarts.
+          '';
+        };
+
         animeConfig = lib.mkOption {
           type = nullOr configType;
           default = null;
@@ -156,17 +165,19 @@ in
     ) managedConfigFiles;
 
     systemd.services.asusd = lib.mkIf (managedConfigFiles != { }) {
-      preStart = lib.concatMapStringsSep "\n" (
-        name:
-        let
-          path = configPath name;
-        in
-        ''
-          ${lib.getExe' pkgs.coreutils "install"} -m 0644 -- ${
-            lib.escapeShellArg (toString config.environment.etc.${path}.source)
-          } ${lib.escapeShellArg "/etc/${path}"}
-        ''
-      ) (lib.attrNames managedConfigFiles);
+      preStart = lib.mkIf cfg.restoreConfigs (
+        lib.concatMapStringsSep "\n" (
+          name:
+          let
+            path = configPath name;
+          in
+          ''
+            ${lib.getExe' pkgs.coreutils "install"} -m 0644 -- ${
+              lib.escapeShellArg (toString config.environment.etc.${path}.source)
+            } ${lib.escapeShellArg "/etc/${path}"}
+          ''
+        ) (lib.attrNames managedConfigFiles)
+      );
       restartTriggers = map (name: config.environment.etc.${configPath name}.source) (
         lib.attrNames managedConfigFiles
       );
diff --git a/nixos/tests/asusd.nix b/nixos/tests/asusd.nix
index 4156ef7eb6eb..f96dfb4df3e8 100644
--- a/nixos/tests/asusd.nix
+++ b/nixos/tests/asusd.nix
@@ -9,14 +9,7 @@ let
   emptyAsusctl = pkgs.runCommand "asusctl-test-package" { } ''
     mkdir -p "$out"
   '';
-  checkConfig = pkgs.writeShellScript "check-asusd-config" ''
-    ${lib.getExe pkgs.gnugrep} -Fx ${lib.escapeShellArg expectedConfig} /etc/asusd/fan_curves.ron
-  '';
-in
-{
-  name = "asusd";
-
-  nodes.machine = {
+  commonNode = {
     services.asusd = {
       enable = true;
       package = emptyAsusctl;
@@ -28,22 +21,36 @@ in
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
-        ExecStart = checkConfig;
+        ExecStart = lib.getExe' pkgs.coreutils "true";
         ConfigurationDirectory = "asusd";
         ProtectSystem = "strict";
         ReadWritePaths = [ "/etc/asusd" ];
       };
     };
   };
+in
+{
+  name = "asusd";
+
+  nodes = {
+    restored = commonNode;
+    mutable = {
+      imports = [ commonNode ];
+      services.asusd.restoreConfigs = false;
+    };
+  };
 
   testScript = ''
-    machine.start()
-    machine.wait_for_unit("asusd.service")
-    machine.succeed("test -f /etc/asusd/fan_curves.ron")
-    machine.succeed("test ! -L /etc/asusd/fan_curves.ron")
-    machine.succeed("printf '%s' 'runtime fan curves' > /etc/asusd/fan_curves.ron")
-    machine.succeed("systemctl restart asusd.service")
-    machine.wait_for_unit("asusd.service")
-    machine.succeed("grep -Fx '${expectedConfig}' /etc/asusd/fan_curves.ron")
+    start_all()
+    for machine in (restored, mutable):
+        machine.wait_for_unit("asusd.service")
+        machine.succeed("test -f /etc/asusd/fan_curves.ron")
+        machine.succeed("test ! -L /etc/asusd/fan_curves.ron")
+        machine.succeed("printf '%s' 'runtime fan curves' > /etc/asusd/fan_curves.ron")
+        machine.succeed("systemctl restart asusd.service")
+        machine.wait_for_unit("asusd.service")
+
+    restored.succeed("grep -Fx '${expectedConfig}' /etc/asusd/fan_curves.ron")
+    mutable.succeed("grep -Fx 'runtime fan curves' /etc/asusd/fan_curves.ron")
   '';
 }
