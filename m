From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/esphome: convert to new device builder
Date: Fri, 07 Aug 2026 17:15:21 +0000
Message-ID: <550245.patch.0b57a2b1bc28@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245/commits/0b57a2b1bc28581c216ab7f4f263425218a045f7
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../services/home-automation/esphome.nix      | 108 ++++++++++++++----
 nixos/tests/esphome.nix                       |  15 +++
 3 files changed, 104 insertions(+), 21 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d626c7d7b85d..8a5f75b76163 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -470,6 +470,8 @@ The above example can be migrated via the following structured code block:
 
 - The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares an {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
 
+- `services.esphome` has been rewritten to use the new [ESPHome Device Builder](https://github.com/esphome/device-builder) which replaces the previous ESPHome dashboard. Most settings have been converted to equivalent or comparable Device Builder settings. The option `services.esphome.usePing` has been removed since the Device Builder does not have such an option.
+
 - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
 
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
index f172a3179d32..13403d36cb8c 100644
--- a/nixos/modules/services/home-automation/esphome.nix
+++ b/nixos/modules/services/home-automation/esphome.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -11,6 +12,7 @@ let
     mkEnableOption
     mkIf
     mkOption
+    mkRemovedOptionModule
     types
     ;
 
@@ -18,19 +20,35 @@ let
 
   stateDir = "/var/lib/esphome";
 
-  esphomeParams =
+  esphomeHttpParams =
     if cfg.enableUnixSocket then
-      "--socket /run/esphome/esphome.sock"
+      [ "--socket=/run/esphome/esphome.sock" ]
     else
-      "--address ${cfg.address} --port ${toString cfg.port}";
+      [
+        "--host=${cfg.address}"
+        "--port=${toString cfg.port}"
+      ];
+
+  esphomeParams =
+    esphomeHttpParams
+    ++ [
+      "--log-level=${cfg.logLevel}"
+      "--remote-build-host=${cfg.remoteBuildAddress}"
+      "--remote-build-port=${toString cfg.remoteBuildPort}"
+    ]
+    ++ lib.optional cfg.remoteBuildOnly "--remote-build-only"
+    ++ lib.optional (
+      cfg.trustedDomains != [ ]
+    ) "--trusted-domains=${lib.concatStringsSep "," cfg.trustedDomains}"
+    ++ cfg.extraArgs;
 in
 {
   meta.maintainers = with maintainers; [ oddlama ];
 
   options.services.esphome = {
-    enable = mkEnableOption "esphome, for making custom firmwares for ESP32/ESP8266";
+    enable = mkEnableOption "ESPHome Device Builder, for making custom firmwares for ESP32/ESP8266";
 
-    package = lib.mkPackageOption pkgs "esphome" { };
+    package = lib.mkPackageOption pkgs "esphome-device-builder" { };
 
     enableUnixSocket = mkOption {
       type = types.bool;
@@ -40,14 +58,43 @@ in
 
     address = mkOption {
       type = types.str;
-      default = "localhost";
-      description = "esphome address";
+      default = "0.0.0.0";
+      description = "ESPHome Device Builder HTTP address";
     };
 
     port = mkOption {
       type = types.port;
       default = 6052;
-      description = "esphome port";
+      description = "ESPHome Device Builder HTTP port";
+    };
+
+    remoteBuildOnly = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Only run a headless remote build server and disable the local web dashboard";
+    };
+
+    remoteBuildAddress = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      description = "Address of the remote build server";
+    };
+
+    remoteBuildPort = mkOption {
+      type = types.port;
+      default = 6055;
+      description = "Port of the remote build server";
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "debug"
+        "info"
+        "warning"
+        "error"
+      ];
+      default = "info";
+      description = "Log level of the ESPHome Device Builder";
     };
 
     openFirewall = mkOption {
@@ -56,6 +103,12 @@ in
       description = "Whether to open the firewall for the specified port.";
     };
 
+    trustedDomains = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Hostnames the WebSocket handshake trusts (case-insensitive, port-tolerant)";
+    };
+
     allowedDevices = mkOption {
       default = [
         "char-ttyS"
@@ -65,7 +118,7 @@ in
         "/dev/serial/by-id/usb-Silicon_Labs_CP2102_USB_to_UART_Bridge_Controller_0001-if00-port0"
       ];
       description = ''
-        A list of device nodes to which {command}`esphome` has access to.
+        A list of device nodes to which {command}`esphome-device-builder` has access to.
         Refer to DeviceAllow in {manpage}`systemd.resource-control(5)` for more information.
         Beware that if a device is referred to by an absolute path instead of a device category,
         it will only allow devices that already are plugged in when the service is started.
@@ -73,12 +126,6 @@ in
       type = types.listOf types.str;
     };
 
-    usePing = mkOption {
-      default = false;
-      type = types.bool;
-      description = "Use ping to check online status of devices instead of mDNS";
-    };
-
     environment = mkOption {
       default = { };
       type = types.attrsOf types.str;
@@ -87,8 +134,7 @@ in
         using the {option}`services.esphome.environmentFile` option.
       '';
       example = {
-        USERNAME = "reimu";
-        PASSWORD = "gensokyo9";
+        ESPHOME_TRUSTED_DOMAINS = "dashboard.example.com";
       };
     };
 
@@ -100,10 +146,29 @@ in
         Use this option for setting the dashboard password.
       '';
     };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Extra command line arguments for the ESPHome Device Builder.
+      '';
+    };
   };
 
+  imports = [
+    (mkRemovedOptionModule [ "services" "esphome" "usePing" ] ''
+      This option is no longer used by the ESPHome Device Builder which replaced the legacy ESPHome dashboard.
+    '')
+  ];
+
   config = mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall && !cfg.enableUnixSocket) [ cfg.port ];
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall (
+      [ cfg.remoteBuildPort ]
+      ++ lib.optionals (!cfg.enableUnixSocket) [
+        cfg.port
+      ]
+    );
 
     # Use a static system user instead of DynamicUser.
     # DynamicUser creates a /var/lib/esphome -> /var/lib/private/esphome symlink
@@ -118,7 +183,7 @@ in
     users.groups.esphome = { };
 
     systemd.services.esphome = {
-      description = "ESPHome dashboard";
+      description = "ESPHome Device Builder";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [ cfg.package ];
@@ -130,11 +195,12 @@ in
         # platformio needs a writable HOME for its configuration
         HOME = stateDir;
       }
-      // lib.optionalAttrs cfg.usePing { ESPHOME_DASHBOARD_USE_PING = "true"; }
       // cfg.environment;
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/esphome dashboard ${esphomeParams} ${stateDir}";
+        ExecStart = utils.escapeSystemdExecArgs (
+          [ (lib.getExe cfg.package) ] ++ esphomeParams ++ [ stateDir ]
+        );
         User = "esphome";
         Group = "esphome";
         WorkingDirectory = stateDir;
diff --git a/nixos/tests/esphome.nix b/nixos/tests/esphome.nix
index 8a84213f971d..bc3b77ae93d5 100644
--- a/nixos/tests/esphome.nix
+++ b/nixos/tests/esphome.nix
@@ -2,6 +2,7 @@
 
 let
   testPort = 6052;
+  remoteBuildPort = 6055;
   unixSocket = "/run/esphome/esphome.sock";
 in
 {
@@ -28,6 +29,17 @@ in
           enableUnixSocket = true;
         };
       };
+
+    esphomeRemoteBuild =
+      { ... }:
+      {
+        services.esphome = {
+          enable = true;
+          remoteBuildOnly = true;
+          inherit remoteBuildPort;
+          openFirewall = true;
+        };
+      };
   };
 
   testScript = ''
@@ -38,5 +50,8 @@ in
     esphomeUnix.wait_for_unit("esphome.service")
     esphomeUnix.wait_for_file("${unixSocket}")
     esphomeUnix.succeed("curl --fail --unix-socket ${unixSocket} http://localhost/")
+
+    esphomeRemoteBuild.wait_for_unit("esphome.service")
+    esphomeRemoteBuild.wait_for_open_port(${toString remoteBuildPort})
   '';
 }
