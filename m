From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] easytier.services.default: init
Date: Sun, 04 Jan 2026 14:06:59 +0000
Message-ID: <476861.patch.86c915a38078@nixpkgs.nixlore.dev>
In-Reply-To: <476861@nixpkgs.nixlore.dev>
References: <476861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476861/commits/86c915a38078a4fb52622e2d87d7418ca07e3d26
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix |  11 ++
 pkgs/by-name/ea/easytier/service.nix | 201 +++++++++++++++++++++++++++
 2 files changed, 212 insertions(+)
 create mode 100644 pkgs/by-name/ea/easytier/service.nix

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 99f4bc74d4fc..25aeb55eae07 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -9,6 +9,10 @@
   installShellFiles,
   mold,
   withQuic ? false, # with QUIC protocol support
+
+  formats,
+  bash,
+  iproute2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -52,6 +56,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  passthru.services.default = {
+    imports = [
+      (lib.modules.importApply ./service.nix { inherit formats bash iproute2; })
+    ];
+    easytier.package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://github.com/EasyTier/EasyTier";
     changelog = "https://github.com/EasyTier/EasyTier/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/ea/easytier/service.nix b/pkgs/by-name/ea/easytier/service.nix
new file mode 100644
index 000000000000..e5cf1cfcbfc8
--- /dev/null
+++ b/pkgs/by-name/ea/easytier/service.nix
@@ -0,0 +1,201 @@
+# Non-module dependencies (`importApply`)
+{
+  formats,
+  iproute2,
+  bash,
+}:
+
+# Service module
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  cfg = config.easytier;
+  instanceName = cfg.settings.instance_name;
+  toml = formats.toml { };
+in
+{
+  _class = "service";
+
+  meta.maintainers = with lib.maintainers; [ moraxyc ];
+
+  options = {
+    easytier = {
+      package = lib.mkOption {
+        description = "Package to use for easytier";
+        defaultText = "The package that provided this module.";
+        type = lib.types.package;
+      };
+
+      peers = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        description = ''
+          Peers to connect initially. Valid format is: `<proto>://<addr>:<port>`.
+        '';
+        example = [
+          "tcp://example.com:11010"
+        ];
+      };
+
+      configServer = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Configure the instance from config server. When this option
+          set, any other settings for configuring the service manually
+          except {option}`easytier.settings.hostname` will be ignored. Valid formats are:
+
+          - full uri for custom server: `udp://example.com:22020/<token>`
+          - username only for official server: `<token>`
+        '';
+        example = "udp://example.com:22020/myusername";
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = toml.type;
+          options = {
+            hostname = lib.mkOption {
+              type = with lib.types; nullOr str;
+              default = null;
+              description = "Hostname shown in peer list and web console.";
+            };
+            instance_name = lib.mkOption {
+              type = lib.types.str;
+              description = "Identify different instances on same host";
+            };
+            network_identity = {
+              network_name = lib.mkOption {
+                type = with lib.types; nullOr str;
+                default = null;
+                description = "EasyTier network name.";
+              };
+              network_secret = lib.mkOption {
+                type = with lib.types; nullOr str;
+                default = null;
+                description = ''
+                  EasyTier network credential used for verification and encryption.
+                  It is highly recommended to use {option}`easytier.environmentFiles` to
+                  avoid leaking the secret into the world-readable Nix store.
+                '';
+              };
+            };
+          };
+        };
+        description = "Settings to generate config file";
+      };
+
+      configFile = lib.mkOption {
+        type = lib.types.path;
+        description = ''
+          EasyTier config file.
+
+          When this option is set, it takes precedence over all other
+          {option}`easytier.settings.*` options.
+        '';
+      };
+
+      environmentFiles = lib.mkOption {
+        type = with lib.types; listOf path;
+        default = [ ];
+        description = ''
+          Files containing environment variables (like {env}`ET_NETWORK_SECRET`)
+          to be passed to the service. All command-line args
+          have corresponding environment variables
+        '';
+        example = lib.literalExpression ''
+          [
+            /path/to/.env
+            /path/to/.env.secret
+          ]
+        '';
+      };
+
+      extraArgs = lib.mkOption {
+        description = "Extra arguments to pass to `easytier-core`";
+        type = with lib.types; listOf str;
+        default = [ ];
+      };
+    };
+  };
+
+  config = {
+    easytier = {
+      settings.peer = lib.mkIf (cfg.peers != [ ]) (map (p: { uri = p; }) cfg.peers);
+      configFile = lib.mkDefault (
+        toml.generate "easytier-${instanceName}.toml" (
+          lib.attrsets.filterAttrsRecursive (_: v: v != null) cfg.settings
+        )
+      );
+    };
+    process = {
+      argv = [
+        (lib.getExe' cfg.package "easytier-core")
+      ]
+      ++ lib.optional (cfg.settings.hostname != null) "--hostname=${cfg.settings.hostname}"
+      ++ lib.optional (cfg.configServer == null) "--config-file=${config.configData."config.toml".path}"
+      ++ lib.optional (cfg.configServer != null) "--config-server=${cfg.configServer}"
+      ++ cfg.extraArgs;
+    };
+    configData."config.toml" = {
+      enable = lib.mkDefault (cfg.configServer == null);
+      source = cfg.configFile;
+    };
+  }
+  # Refine the service for systemd
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.mainExecStart = config.systemd.lib.escapeSystemdExecArgs config.process.argv;
+
+    systemd.service = {
+      description = "EasyTier Daemon - ${instanceName}";
+      wants = [
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      after = [
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        cfg.package
+        iproute2
+        bash
+      ];
+      restartTriggers = [ cfg.configFile ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        StateDirectory = "easytier/easytier-${instanceName}";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "%S/easytier/easytier-${instanceName}";
+        EnvironmentFile = cfg.environmentFiles;
+
+        # Hardening
+        DynamicUser = true;
+        CapabilityBoundingSet = [
+          "CAP_NET_RAW"
+          "CAP_NET_ADMIN"
+        ];
+        AmbientCapabilities = [
+          "CAP_NET_RAW"
+          "CAP_NET_ADMIN"
+        ];
+        DeviceAllow = "/dev/net/tun";
+        MemoryDenyWriteExecute = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictRealtime = true;
+        UMask = "0077";
+      };
+    };
+  };
+}
