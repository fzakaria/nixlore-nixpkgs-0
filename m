From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/autokuma: init module
Date: Mon, 13 Apr 2026 12:42:04 +0000
Message-ID: <509556.patch.9756c102a8d3@nixpkgs.nixlore.dev>
In-Reply-To: <509556@nixpkgs.nixlore.dev>
References: <509556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509556/commits/9756c102a8d3d0f88de73494e73e6b6baf00d495
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/monitoring/autokuma.nix  | 181 ++++++++++++++++++
 3 files changed, 184 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/autokuma.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 5220d49e71e2..a98aecffe816 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -108,6 +108,8 @@
 
 - [tabbyAPI](https://github.com/theroyallab/tabbyAPI), the official OpenAI compatible API server for Exllama. Available as [services.tabbyapi](#opt-services.tabbyapi.enable).
 
+- [Autokuma](https://github.com/BigBoot/AutoKuma), automatically setting up uptime-kuma monitors from docker container labels and from files, now also configurable using nix as [services.autokuma](#opt-services.autokuma.enable)
+
 - [Tdarr](https://tdarr.io), Audio/Video Library Analytics & Transcode/Remux Automation. Available as [services.tdarr](#opt-services.tdarr.enable)
 
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3347adb1d145..f979e9ccd1be 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -999,6 +999,7 @@
   ./services/monitoring/amazon-cloudwatch-agent.nix
   ./services/monitoring/apcupsd.nix
   ./services/monitoring/arbtt.nix
+  ./services/monitoring/autokuma.nix
   ./services/monitoring/below.nix
   ./services/monitoring/beszel-agent.nix
   ./services/monitoring/beszel-hub.nix
diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
new file mode 100644
index 000000000000..9458d135f71d
--- /dev/null
+++ b/nixos/modules/services/monitoring/autokuma.nix
@@ -0,0 +1,181 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.autokuma;
+  monitorDir = pkgs.callPackage (
+    { runCommand, jq }:
+    runCommand "autokuma-monitors"
+      {
+        nativeBuildInputs = [ jq ];
+        value = builtins.toJSON cfg.staticMonitors;
+        passAsFile = [ "value" ];
+        preferLocalBuild = true;
+      }
+      ''
+        mkdir $out
+        jq -r "to_entries | .[] | [.key,.value] | .[]" $valuePath | while read filename ; do
+          read > "$out/$filename.json"
+        done
+      ''
+  ) { };
+in
+{
+  options.services.autokuma = {
+    enable = lib.mkEnableOption "autokuma";
+    docker = {
+      enable = lib.mkEnableOption "reading monitor configuration from docker labels";
+      hosts = lib.mkOption {
+        type =
+          with lib.types;
+          oneOf [
+            str
+            (listOf str)
+            (listOf (attrsOf str))
+          ];
+        default = [ ];
+        description = ''
+          docker hosts to watch for container labels, either a semicolon-separated string, a list of strings or a list of attrsets according to https://github.com/BigBoot/AutoKuma
+                  will be set to the docker and/or podman sockets if the respective service is enabled'';
+      };
+    };
+    package = lib.mkPackageOption pkgs "autokuma" { };
+
+    localUptimeKuma = lib.mkOption {
+      description = "use local uptime-kuma.service as After; set automatically if service.uptime-kuma.enable";
+      type = lib.types.bool;
+      default = false;
+    };
+
+    settings = lib.mkOption {
+      description = "settings for autokuma, passed as environment variables. do not set secrets here; use proper secret management using services.autokuma.environmentFile";
+      type =
+        with lib.types;
+        attrsOf (oneOf [
+          str
+          int
+          bool
+        ]);
+      default = { };
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "file with environment variables passed to the systemd service, see systemd documentation for format";
+    };
+
+    staticMonitorsDir = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "the directory in which static monitor definitions reside. set per default to static monitor directory generated from services.autokuma.staticMonitors, can be set to a custom directory with files placed manually";
+    };
+
+    staticMonitors = lib.mkOption {
+      description = "every element of this list is a file, containing an array of static monitors, see https://github.com/BigBoot/AutoKuma/blob/master/monitors for examples. for example `{thefile = [{...}]} is written to a file called `thefile.json`, so if one wants to use the first defined item (e. g. group), one needs to use `\"thefile[0]\"`. this is very jank but autokuma doesn't support anything else afaik";
+      type = with lib.types; attrsOf (listOf attrs);
+      default = [ ];
+    };
+
+    kumaUrl = lib.mkOption {
+      description = "the url of the uptime kuma instance to access";
+      type = lib.types.str;
+      default = "";
+    };
+    kumaUser = lib.mkOption {
+      description = "the username of the uptime kuma instance to access";
+      type = lib.types.str;
+      default = "";
+    };
+    kumaPassword = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "the password of the uptime kuma instance to access; do not use this field to set the password in production because it will be world readable; use proper secret management, this is just for testing";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    services.autokuma = {
+      docker.hosts =
+        (if config.virtualisation.docker.enable then config.virtualisation.docker.listenOptions else [ ])
+        ++ (lib.optional config.virtualisation.podman.enable "/run/podman/podman.sock");
+      localUptimeKuma = config.services.uptime-kuma.enable;
+      staticMonitorsDir = if cfg.staticMonitors == [ ] then "" else monitorDir.outPath;
+      settings = {
+        AUTOKUMA__STATIC_MONITORS = cfg.staticMonitorsDir;
+        AUTOKUMA__KUMA__URL = cfg.kumaUrl;
+        AUTOKUMA__KUMA__USERNAME = cfg.kumaUser;
+        AUTOKUMA__KUMA__PASSWORD = cfg.kumaPassword;
+        AUTOKUMA__DOCKER__ENABLED = if cfg.docker.enable then "true" else "false";
+        AUTOKUMA__DOCKER__HOSTS =
+          if lib.isString cfg.docker.hosts then
+            cfg.docker.hosts
+          else if lib.isList cfg.docker.hosts then
+            if cfg.docker.hosts == [ ] then
+              ""
+            else if lib.isString (builtins.elemAt 0 cfg.docker.hosts) then
+              lib.join ";" cfg.docker.hosts
+            else
+              builtins.toJSON cfg.docker.hosts
+          else
+            "";
+        AUTOKUMA__FILES__ENABLED = if cfg.staticMonitorsDir == "" then "false" else "true";
+        AUTOKUMA__LOG_DIR = "/var/log/autokuma"; # set for systemd LogsDirectory to work
+        XDG_CONFIG_HOME = "/etc"; # set for systemd ConfigurationDirectory to work
+      };
+    };
+
+    systemd.services.autokuma = {
+      description = "Autokuma";
+      after = [ "network.target" ] ++ lib.optionals cfg.localUptimeKuma [ "uptime-kuma.service" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
+
+      serviceConfig = {
+        Type = "simple";
+        EnvironmentFile = cfg.environmentFile;
+
+        ExecStart = "${cfg.package.outPath}/bin/autokuma";
+        Restart = "on-failure";
+
+        DynamicUser = true;
+        LogsDirectory = "autokuma";
+        ConfigurationDirectory = "autokuma";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false;
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = 0027;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ kruemmelspalter ];
+}
