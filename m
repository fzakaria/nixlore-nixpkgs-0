From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudprober: init module
Date: Fri, 29 Aug 2025 23:05:52 +0000
Message-ID: <438421.patch.abb85745da89@nixpkgs.nixlore.dev>
In-Reply-To: <438421@nixpkgs.nixlore.dev>
References: <438421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438421/commits/abb85745da89468fa863dbacd8b0ccd2613660fc
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/monitoring/cloudprober.nix       | 100 ++++++++++++++++++
 3 files changed, 103 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/cloudprober.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ede6b54dbd7b..6758768fad2d 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -35,6 +35,8 @@
 
 - Options under [networking.getaddrinfo](#opt-networking.getaddrinfo.enable) are now allowed to declaratively configure address selection and sorting behavior of `getaddrinfo` in dual-stack networks.
 
+- [Cloudprober](https://cloudprober.org/), an open-source active monitoring tool designed to detect failures in software systems and services in real-time.
+
 - [Homebridge](https://github.com/homebridge/homebridge), a lightweight Node.js server you can run on your home network that emulates the iOS HomeKit API. Available as [services.homebridge](#opt-services.homebridge.enable).
 
 - [LACT](https://github.com/ilya-zlobintsev/LACT), a GPU monitoring and configuration tool, can now be enabled through [services.lact.enable](#opt-services.lact.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b4d2ebc3c7ae..1efdca0b5cc9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -963,6 +963,7 @@
   ./services/monitoring/bosun.nix
   ./services/monitoring/cadvisor.nix
   ./services/monitoring/certspotter.nix
+  ./services/monitoring/cloudprober.nix
   ./services/monitoring/cockpit.nix
   ./services/monitoring/collectd.nix
   ./services/monitoring/das_watchdog.nix
diff --git a/nixos/modules/services/monitoring/cloudprober.nix b/nixos/modules/services/monitoring/cloudprober.nix
new file mode 100644
index 000000000000..484e4e4bb4f5
--- /dev/null
+++ b/nixos/modules/services/monitoring/cloudprober.nix
@@ -0,0 +1,100 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  inherit (lib)
+    filterAttrsRecursive
+    getExe
+    maintainers
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    mkOption
+    types
+    ;
+  inherit (utils) escapeSystemdExecArgs;
+  cfg = config.services.cloudprober;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.cloudprober = {
+    enable = mkEnableOption "cloudprober";
+
+    package = mkPackageOption pkgs "cloudprober" { };
+
+    extraArgs = mkOption {
+      description = ''
+        Extra arguments passed to cloudprober.";
+      '';
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "--logfmt=json" ];
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
+      description = ''
+        Configuration for cloudprober.
+        See the official documentation for details: <https://cloudprober.org/docs/config/latest/overview/>
+        or take a look at the examples at <https://github.com/cloudprober/cloudprober/tree/main/examples>
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.cloudprober = {
+      description = "Cloudprober: Reliable System Monitoring, Simplified!";
+      documentation = [ "https://cloudprober.org/docs/" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = escapeSystemdExecArgs (
+          [
+            (getExe cfg.package)
+            "--config_file=${
+              settingsFormat.generate "cloudprober.yaml" (filterAttrsRecursive (n: v: v != null) cfg.settings)
+            }"
+          ]
+          ++ cfg.extraArgs
+        );
+        Restart = "on-failure";
+        CapabilityBoundingSet = [ "" ];
+        DynamicUser = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        StateDirectory = "cloudprober";
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
+        UMask = "0027";
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ xgwq ];
+}
