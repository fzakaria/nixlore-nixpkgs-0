From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/asusd: restore declarative configs on restart
Date: Sat, 01 Aug 2026 10:21:57 +0000
Message-ID: <548037.patch.50d104b51ebc@nixpkgs.nixlore.dev>
In-Reply-To: <548037@nixpkgs.nixlore.dev>
References: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037/commits/50d104b51ebcdd6141d15eb37588b00adcc55027
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (openai/gpt-5.6-sol)
---
 nixos/modules/services/hardware/asusd.nix | 77 ++++++++++++++++-------
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/asusd.nix                     | 49 +++++++++++++++
 3 files changed, 106 insertions(+), 21 deletions(-)
 create mode 100644 nixos/tests/asusd.nix

diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index 4956c86a1602..0e70c94444a7 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -7,6 +7,22 @@
 
 let
   cfg = config.services.asusd;
+  configFiles = {
+    "anime.ron" = cfg.animeConfig;
+    "asusd.ron" = cfg.asusdConfig;
+    "profile.ron" = cfg.profileConfig;
+    "fan_curves.ron" = cfg.fanCurvesConfig;
+    "asusd_user_ledmodes.ron" = cfg.userLedModesConfig;
+  }
+  // lib.mapAttrs' (
+    productId: value: lib.nameValuePair "aura_${productId}.ron" value
+  ) cfg.auraConfigs;
+  managedConfigFiles = lib.filterAttrs (_: value: value != null) configFiles;
+  configPath = name: "asusd/${name}";
+  managedConfigDescription = ''
+    The declared content is restored before each asusd start. Changes made at runtime
+    persist until the service restarts.
+  '';
 in
 {
   imports = [
@@ -62,6 +78,7 @@ in
           description = ''
             The content of /etc/asusd/anime.ron.
             See <https://asus-linux.org/manual/asusctl-manual/#anime-control>.
+            ${managedConfigDescription}
           '';
         };
 
@@ -71,6 +88,7 @@ in
           description = ''
             The content of /etc/asusd/asusd.ron.
             See <https://asus-linux.org/manual/asusctl-manual/>.
+            ${managedConfigDescription}
           '';
         };
 
@@ -80,6 +98,7 @@ in
           description = ''
             The content of /etc/asusd/aura_<name>.ron.
             See <https://asus-linux.org/manual/asusctl-manual/#led-keyboard-control>.
+            ${managedConfigDescription}
           '';
         };
 
@@ -89,6 +108,7 @@ in
           description = ''
             The content of /etc/asusd/profile.ron.
             See <https://asus-linux.org/manual/asusctl-manual/#profiles>.
+            ${managedConfigDescription}
           '';
         };
 
@@ -98,6 +118,7 @@ in
           description = ''
             The content of /etc/asusd/fan_curves.ron.
             See <https://asus-linux.org/manual/asusctl-manual/#fan-curves>.
+            ${managedConfigDescription}
           '';
         };
 
@@ -107,6 +128,7 @@ in
           description = ''
             The content of /etc/asusd/asusd-user-ledmodes.ron.
             See <https://asus-linux.org/manual/asusctl-manual/#led-keyboard-control>.
+            ${managedConfigDescription}
           '';
         };
       };
@@ -115,27 +137,40 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
-    environment.etc =
-      let
-        maybeConfig =
-          name: cfg:
-          lib.mkIf (cfg != null) (
-            (if (cfg.source != null) then { source = cfg.source; } else { text = cfg.text; })
-            // {
-              mode = "0644";
-            }
-          );
-      in
-      {
-        "asusd/anime.ron" = maybeConfig "anime.ron" cfg.animeConfig;
-        "asusd/asusd.ron" = maybeConfig "asusd.ron" cfg.asusdConfig;
-        "asusd/profile.ron" = maybeConfig "profile.ron" cfg.profileConfig;
-        "asusd/fan_curves.ron" = maybeConfig "fan_curves.ron" cfg.fanCurvesConfig;
-        "asusd/asusd_user_ledmodes.ron" = maybeConfig "asusd_user_ledmodes.ron" cfg.userLedModesConfig;
-      }
-      // lib.attrsets.concatMapAttrs (prod_id: value: {
-        "asusd/aura_${prod_id}.ron" = maybeConfig "aura_${prod_id}.ron" value;
-      }) cfg.auraConfigs;
+    assertions = lib.mapAttrsToList (name: file: {
+      assertion = file.mode != "symlink";
+      message = ''
+        `/etc/${name}` must be writable by asusd. Use the matching
+        `services.asusd.*Config` option or set `environment.etc."${name}".mode` to a regular file mode.
+      '';
+    }) (lib.filterAttrs (name: _: lib.hasPrefix "asusd/" name) config.environment.etc);
+
+    environment.etc = lib.mapAttrs' (
+      name: value:
+      lib.nameValuePair (configPath name) (
+        (if value.source != null then { source = value.source; } else { text = value.text; })
+        // {
+          mode = "0644";
+        }
+      )
+    ) managedConfigFiles;
+
+    systemd.services.asusd = lib.mkIf (managedConfigFiles != { }) {
+      preStart = lib.concatMapStringsSep "\n" (
+        name:
+        let
+          path = configPath name;
+        in
+        ''
+          ${lib.getExe' pkgs.coreutils "install"} -m 0644 -- ${
+            lib.escapeShellArg (toString config.environment.etc.${path}.source)
+          } ${lib.escapeShellArg "/etc/${path}"}
+        ''
+      ) (lib.attrNames managedConfigFiles);
+      restartTriggers = map (name: config.environment.etc.${configPath name}.source) (
+        lib.attrNames managedConfigFiles
+      );
+    };
 
     services.dbus.enable = true;
     systemd.packages = [ cfg.package ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 47c566171e56..cc8637c185cd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -242,6 +242,7 @@ in
   aria2 = runTest ./aria2.nix;
   armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
+  asusd = runTest ./asusd.nix;
   atd = runTest ./atd.nix;
   atop = import ./atop.nix { inherit pkgs runTest; };
   atticd = runTest ./atticd.nix;
diff --git a/nixos/tests/asusd.nix b/nixos/tests/asusd.nix
new file mode 100644
index 000000000000..4156ef7eb6eb
--- /dev/null
+++ b/nixos/tests/asusd.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  expectedConfig = "declarative fan curves";
+  emptyAsusctl = pkgs.runCommand "asusctl-test-package" { } ''
+    mkdir -p "$out"
+  '';
+  checkConfig = pkgs.writeShellScript "check-asusd-config" ''
+    ${lib.getExe pkgs.gnugrep} -Fx ${lib.escapeShellArg expectedConfig} /etc/asusd/fan_curves.ron
+  '';
+in
+{
+  name = "asusd";
+
+  nodes.machine = {
+    services.asusd = {
+      enable = true;
+      package = emptyAsusctl;
+      fanCurvesConfig.text = expectedConfig;
+    };
+
+    systemd.services.asusd = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = checkConfig;
+        ConfigurationDirectory = "asusd";
+        ProtectSystem = "strict";
+        ReadWritePaths = [ "/etc/asusd" ];
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("asusd.service")
+    machine.succeed("test -f /etc/asusd/fan_curves.ron")
+    machine.succeed("test ! -L /etc/asusd/fan_curves.ron")
+    machine.succeed("printf '%s' 'runtime fan curves' > /etc/asusd/fan_curves.ron")
+    machine.succeed("systemctl restart asusd.service")
+    machine.wait_for_unit("asusd.service")
+    machine.succeed("grep -Fx '${expectedConfig}' /etc/asusd/fan_curves.ron")
+  '';
+}
