From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/octoapp: init module
Date: Fri, 06 Feb 2026 21:25:35 +0000
Message-ID: <487758.patch.3aa92704ee26@nixpkgs.nixlore.dev>
In-Reply-To: <487758@nixpkgs.nixlore.dev>
References: <487758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487758/commits/3aa92704ee26fca4ec71e6aff9b96dc9f57aa0e3
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add NixOS module, NixOS test, and release note for OctoApp companion
service. The module integrates with services.moonraker and
services.klipper, running as the moonraker user by default.
---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/octoapp.nix       | 83 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/octoapp.nix                       | 42 ++++++++++
 5 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/services/misc/octoapp.nix
 create mode 100644 nixos/tests/octoapp.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index d1fe153f0df1..8b23efa49cb2 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -52,6 +52,8 @@
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
+- [OctoApp](https://octoapp.eu/), a companion service for Klipper/Moonraker providing push notifications, remote monitoring, and AI-powered print failure detection. Available as [services.octoapp](#opt-services.octoapp.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cdd258e5b176..ba82cc907cee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -903,6 +903,7 @@
   ./services/misc/ntfy-sh.nix
   ./services/misc/nzbget.nix
   ./services/misc/nzbhydra2.nix
+  ./services/misc/octoapp.nix
   ./services/misc/octoprint.nix
   ./services/misc/ollama.nix
   ./services/misc/ombi.nix
diff --git a/nixos/modules/services/misc/octoapp.nix b/nixos/modules/services/misc/octoapp.nix
new file mode 100644
index 000000000000..4bf9401b1272
--- /dev/null
+++ b/nixos/modules/services/misc/octoapp.nix
@@ -0,0 +1,83 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.octoapp;
+  pkg = cfg.package;
+
+  moonrakerCfg = config.services.moonraker;
+  moonrakerStateDir = moonrakerCfg.stateDir;
+  configDir = "${moonrakerStateDir}/config";
+  logDir = "${moonrakerStateDir}/logs";
+
+  jsonConfig = builtins.toJSON {
+    ConfigFolder = configDir;
+    LogFolder = logDir;
+    LocalFileStoragePath = "/var/lib/octoapp";
+    ServiceName = "octoapp";
+    VirtualEnvPath = "/var/lib/octoapp/venv";
+    RepoRootFolder = "${pkg}/lib/octoapp";
+    IsCompanion = false;
+    MoonrakerConfigFile = "${configDir}/moonraker-temp.cfg";
+  };
+in
+{
+  options.services.octoapp = {
+    enable = lib.mkEnableOption "OctoApp, a companion service for Moonraker providing push notifications and remote monitoring via the OctoApp mobile app";
+
+    package = lib.mkPackageOption pkgs "octoapp" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = moonrakerCfg.user;
+      defaultText = lib.literalExpression "config.services.moonraker.user";
+      description = "User account under which OctoApp runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = moonrakerCfg.group;
+      defaultText = lib.literalExpression "config.services.moonraker.group";
+      description = "Group account under which OctoApp runs.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.moonraker.enable;
+        message = "services.octoapp requires Moonraker to be enabled (services.moonraker.enable).";
+      }
+    ];
+
+    systemd.services.octoapp = {
+      description = "OctoApp Companion for Moonraker";
+      after = [
+        "network-online.target"
+        "moonraker.service"
+      ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = "${pkg}/lib/octoapp";
+        ExecStart = pkgs.writeShellScript "start-octoapp" ''
+          CONFIG_B64=$(echo -n '${jsonConfig}' | ${pkgs.coreutils}/bin/base64 -w0)
+          exec ${pkg}/bin/octoapp "$CONFIG_B64"
+        '';
+        Restart = "always";
+        RestartSec = 10;
+        StateDirectory = "octoapp";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ imadnyc ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9cefb763d6b6..2bd732d3b64e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1154,6 +1154,7 @@ in
   oci-containers = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./oci-containers.nix { };
   ocis = runTest ./ocis.nix;
   ocsinventory-agent = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./ocsinventory-agent.nix { };
+  octoapp = runTest ./octoapp.nix;
   octoprint = runTest ./octoprint.nix;
   oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix { };
   odoo = runTest ./odoo.nix;
diff --git a/nixos/tests/octoapp.nix b/nixos/tests/octoapp.nix
new file mode 100644
index 000000000000..43683a11a119
--- /dev/null
+++ b/nixos/tests/octoapp.nix
@@ -0,0 +1,42 @@
+{ pkgs, ... }:
+{
+  name = "octoapp";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ imadnyc ];
+  };
+
+  nodes = {
+    printer =
+      { config, pkgs, ... }:
+      {
+        services.octoapp.enable = true;
+
+        services.moonraker = {
+          enable = true;
+          settings = {
+            authorization = {
+              trusted_clients = [
+                "127.0.0.0/8"
+                "::1/128"
+              ];
+            };
+          };
+        };
+
+        services.klipper = {
+          enable = true;
+          user = "moonraker";
+          group = "moonraker";
+          settings = { };
+        };
+      };
+  };
+
+  testScript = ''
+    printer.start()
+
+    printer.wait_for_unit("klipper.service")
+    printer.wait_for_unit("moonraker.service")
+    printer.wait_for_unit("octoapp.service")
+  '';
+}
