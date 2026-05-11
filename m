From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gocron: init
Date: Mon, 11 May 2026 22:33:56 +0000
Message-ID: <519182.patch.190aab7c576c@nixpkgs.nixlore.dev>
In-Reply-To: <519182@nixpkgs.nixlore.dev>
References: <519182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519182/commits/190aab7c576c2ce7d49039f22150d19fb6a42c1c
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/scheduling/gocron.nix | 173 +++++++++++++++++++
 2 files changed, 174 insertions(+)
 create mode 100644 nixos/modules/services/scheduling/gocron.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2535896d4790..692b4462c928 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1491,6 +1491,7 @@
   ./services/scheduling/atd.nix
   ./services/scheduling/cron.nix
   ./services/scheduling/fcron.nix
+  ./services/scheduling/gocron.nix
   ./services/scheduling/prefect.nix
   ./services/scheduling/scx-loader.nix
   ./services/scheduling/scx.nix
diff --git a/nixos/modules/services/scheduling/gocron.nix b/nixos/modules/services/scheduling/gocron.nix
new file mode 100644
index 000000000000..9916d9fd9da7
--- /dev/null
+++ b/nixos/modules/services/scheduling/gocron.nix
@@ -0,0 +1,173 @@
+{
+  options,
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.gocron;
+  settingsFormat = pkgs.formats.yaml { };
+  gocronConf = settingsFormat.generate "gocron.yaml" cfg.settings;
+  defaultUser = "gocron";
+  defaultGroup = "gocron";
+  timeZone = config.time.timeZone;
+
+  hardeningOptions = lib.mkOption {
+    description = "Configuration for hardening the systemd service.";
+    type = lib.types.submodule {
+      options = {
+        ProtectHome = lib.mkOption {
+          description = ''
+            Whether to make the home directories inaccessible to the service.
+            See <link xlink:href="https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectHome="/> for more details.
+          '';
+          type = lib.types.either lib.types.str lib.types.bool;
+          default = true;
+          example = "read-only";
+        };
+        ProtectSystem = lib.mkOption {
+          description = ''
+            Whether to make several system directories inaccessible to the service.
+            See <link xlink:href="https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectSystem="/> for more details.
+          '';
+          type = lib.types.either lib.types.str lib.types.bool;
+          default = true;
+          example = "full";
+        };
+      };
+    };
+  };
+in
+{
+
+  options.services.gocron = {
+    enable = lib.mkEnableOption "gocron, a task scheduler";
+
+    package = lib.mkOption {
+      default = pkgs.gocron;
+      defaultText = lib.literalExpression "pkgs.gocron";
+      type = lib.types.package;
+      description = ''
+        gocron package to use.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      description = "Whether to open the firewall port to access the web ui.";
+      type = lib.types.bool;
+      default = false;
+    };
+
+    user = lib.mkOption {
+      description = "Unix User to run the server under";
+      type = lib.types.str;
+      default = defaultUser;
+    };
+
+    group = lib.mkOption {
+      description = "Unix Group to run the server under";
+      type = lib.types.str;
+      default = defaultGroup;
+    };
+
+    extraGroups = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "backup" ];
+      description = ''
+        Additional groups for the systemd service.
+      '';
+    };
+
+    hardening = hardeningOptions;
+
+    settings = lib.mkOption {
+      # Setting this type allows for correct merging behavior
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        Configuration for gocron, see
+        <link xlink:href="https://github.com/flohoss/gocron/blob/main/config/config.yaml"/>
+        for supported settings.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !lib.hasAttr "software" cfg.settings;
+        message = "Software installation configuration is only supported for traditional distros by upstream.";
+      }
+    ];
+
+    services.gocron.settings = {
+      time_zone = if timeZone != null then timeZone else lib.mkDefault "Etc/UTC";
+      server = {
+        address = lib.mkDefault "127.0.0.1";
+        port = lib.mkDefault 8156;
+      };
+      db.location = lib.mkDefault "/var/lib/gocron";
+    };
+
+    systemd.services.gocron = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe pkgs.gocron} --config '${gocronConf}'";
+        User = cfg.user;
+        Group = cfg.group;
+        DeviceAllow = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateNetwork = lib.mkDefault false;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = cfg.hardening.ProtectHome;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = cfg.hardening.ProtectSystem;
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        UMask = "0077";
+        StateDirectory = lib.mkIf (cfg.settings.db.location == "/var/lib/gocron") "gocron";
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = [
+          "@system-service"
+        ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.server.port ];
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      inherit (cfg) group;
+    };
+
+    users.groups.${cfg.group} = { };
+
+    meta = {
+      buildDocsInSandbox = true;
+      maintainers = with lib.maintainers; [ juliusfreudenberger ];
+    };
+  };
+}
