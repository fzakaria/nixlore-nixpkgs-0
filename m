From: "Srylax" <71783705+Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-agent init
Date: Mon, 24 Aug 2026 07:22:32 +0000
Message-ID: <555971.patch.84da5ad046b7@nixpkgs.nixlore.dev>
In-Reply-To: <555971@nixpkgs.nixlore.dev>
References: <555971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555971/commits/84da5ad046b7d8da96b4570c80f0ef18423291d7
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/security/step-agent.nix  | 171 ++++++++++++++++++
 2 files changed, 172 insertions(+)
 create mode 100644 nixos/modules/services/security/step-agent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e9931a91a6b2..6c822e6888f2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -430,6 +430,7 @@
   ./security/rtkit.nix
   ./security/run0.nix
   ./security/soteria.nix
+  ./security/step-agent.nix
   ./security/sudo-rs.nix
   ./security/sudo.nix
   ./security/systemd-confinement.nix
diff --git a/nixos/modules/services/security/step-agent.nix b/nixos/modules/services/security/step-agent.nix
new file mode 100644
index 000000000000..bf7249be0c8f
--- /dev/null
+++ b/nixos/modules/services/security/step-agent.nix
@@ -0,0 +1,171 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkIf
+    mkOption
+    mkDefault
+    types
+    ;
+
+  cfg = config.services.step-agent;
+  settingsFormat = pkgs.formats.yaml { };
+  settings = settingsFormat.generate "agent.yaml" cfg.settings;
+in
+{
+
+  options = {
+    services.step-agent = {
+      enable = mkEnableOption "the smallstep certificate authority server";
+      package = mkPackageOption pkgs "step-agent" { };
+      settings = mkOption {
+        type = types.submodule {
+          freeformType = settingsFormat.type;
+        };
+        description = ''
+          Settings that go into {file}`agent.yaml`. See
+          `step-agent start --help`
+          for more options'';
+      };
+      user = mkOption {
+        type = types.str;
+        default = "step-agent";
+        description = "The user step-agent should run as.";
+      };
+      group = mkOption {
+        type = types.str;
+        default = "step-agent";
+        description = "The group step-agent should run as.";
+      };
+    };
+  };
+
+  config = mkIf config.services.step-agent.enable {
+    security.tpm2.enable = true;
+    networking.wireless = {
+      pkcs11.enable = true;
+      enableHardening = mkDefault true;
+    };
+
+    systemd.services.wpa_supplicant = mkIf config.networking.wireless.enableHardening {
+      serviceConfig = {
+        BindPaths = [ "-/run/step-agent" ];
+        BindReadOnlyPaths = [ "-/var/lib/step-agent/certificates" ];
+        SupplementaryGroups = [ cfg.group ];
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.sockets.step-agent-pkcs11 = {
+      description = "Smallstep Agent PKCS#11 socket";
+      documentation = [ "https://u.step.sm/docs/agent" ];
+      wantedBy = [ "sockets.target" ];
+
+      socketConfig = {
+        ListenStream = "/run/step-agent/step-agent-pkcs11.sock";
+        FileDescriptorName = "pkcs11";
+        SocketUser = cfg.user;
+        SocketGroup = cfg.group;
+
+        SocketMode = "0666";
+        Service = "step-agent.service";
+      };
+    };
+
+    systemd.services.step-agent = {
+      description = "Smallstep Agent";
+      documentation = [
+        "https://u.step.sm/docs/agent"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "step-agent-pkcs11.socket" ];
+      wants = [ "step-agent-pkcs11.socket" ];
+
+      environment = {
+        HOME = "/var/lib/step-agent";
+        RUNTIME_DIRECTORY = "/run/step-agent";
+      };
+
+      serviceConfig = {
+        SupplementaryGroups = [ "tss" ];
+        Type = "notify";
+        WatchdogSec = "60s";
+        ExecStart = "${lib.getExe cfg.package} start --config ${settings}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        User = cfg.user;
+        Group = cfg.group;
+        ConfigurationDirectory = "step-agent";
+        StateDirectory = "step-agent";
+        Restart = "always";
+        RestartSec = 10;
+
+        ProtectSystem = true;
+        ProtectHome = "read-only";
+        PrivateTmp = true;
+        SecureBits = "keep-caps";
+        AmbientCapabilities = [
+          "CAP_IPC_LOCK"
+          "CAP_CHOWN"
+          "CAP_DAC_OVERRIDE"
+          "CAP_FOWNER"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_SYSLOG"
+          "CAP_IPC_LOCK"
+          "CAP_CHOWN"
+          "CAP_DAC_OVERRIDE"
+          "CAP_FOWNER"
+        ];
+        DeviceAllow = [ "/dev/tpmrm0 rw" ];
+        ReadWritePaths = [ "-/dev/tpmrm0" ];
+
+        LimitNOFILE = 65536;
+        LimitMEMLOCK = "infinity";
+      };
+
+    };
+
+    systemd.tmpfiles.rules = [
+      "d /run/step-agent 0750 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    users.users."${cfg.user}" = {
+      isSystemUser = true;
+      group = cfg.group;
+      home = "/var/lib/step-agent";
+    };
+
+    users.groups."${cfg.group}" = { };
+
+    security.polkit.enable = true;
+    security.polkit.extraConfig = ''
+      polkit.addRule(function(action, subject) {
+        if (subject.user == "${cfg.user}") {
+          if (action.id == "org.freedesktop.systemd1.manage-units") {
+            return polkit.Result.YES;
+          }
+          if (action.id.indexOf("org.freedesktop.NetworkManager.") == 0) {
+            return polkit.Result.YES;
+          }
+        }
+      });
+    '';
+
+    environment.etc."pkcs11/modules/step-agent.module".text = ''
+      module: ${pkgs.p11-kit}/lib/pkcs11/p11-kit-client.so
+      server-address: unix:path=/run/step-agent/step-agent-pkcs11.sock
+    '';
+
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    Srylax
+  ];
+}
