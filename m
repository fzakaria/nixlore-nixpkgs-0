From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/iggy: Add module
Date: Mon, 11 May 2026 17:15:35 +0000
Message-ID: <519080.patch.9d9136169a1b@nixpkgs.nixlore.dev>
In-Reply-To: <519080@nixpkgs.nixlore.dev>
References: <519080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519080/commits/9d9136169a1bd7d6dda35e74fdf1da5eeca7aa95
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/iggy.nix          | 161 ++++++++++++++++++
 3 files changed, 165 insertions(+)
 create mode 100644 nixos/modules/services/misc/iggy.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3fbd21ee4f1d..87a5bed4cf38 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -10,6 +10,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- A NixOS module for [Apache Iggy](https://iggy.apache.org), a high-performance
+  persistent message streaming platform, has been added as `services.iggy`.
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 692b4462c928..a96747467122 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -889,6 +889,7 @@
   ./services/misc/heisenbridge.nix
   ./services/misc/homepage-dashboard.nix
   ./services/misc/hyprwhspr-rs.nix
+  ./services/misc/iggy.nix
   ./services/misc/ihaskell.nix
   ./services/misc/iio-niri.nix
   ./services/misc/input-remapper.nix
diff --git a/nixos/modules/services/misc/iggy.nix b/nixos/modules/services/misc/iggy.nix
new file mode 100644
index 000000000000..13c0ce47f77f
--- /dev/null
+++ b/nixos/modules/services/misc/iggy.nix
@@ -0,0 +1,161 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.iggy;
+  format = pkgs.formats.toml { };
+  configFile = format.generate "iggy-server.toml" cfg.settings;
+in
+{
+  meta.maintainers = with lib.maintainers; [ jpds ];
+
+  options.services.iggy = {
+    enable = lib.mkEnableOption "Apache Iggy message streaming server";
+
+    package = lib.mkPackageOption pkgs "iggy" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open firewall ports for iggy's enabled transports.
+        Opens the ports derived from {option}`settings.http.address`,
+        {option}`settings.tcp.address`, and {option}`settings.quic.address`.
+      '';
+    };
+
+    secretsFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/iggy.env";
+      description = ''
+        Path to a file containing secret environment variables for iggy-server,
+        as described in {manpage}`systemd.exec(5)`. Use this to supply sensitive
+        values such as `IGGY_ROOT_PASSWORD`, `IGGY_HTTP_JWT_ENCODING_SECRET`,
+        and `IGGY_HTTP_JWT_DECODING_SECRET` without storing them in the Nix store.
+
+        Any iggy configuration key can be set via an environment variable with
+        the `IGGY_` prefix (e.g. `IGGY_TCP_ADDRESS=0.0.0.0:8090`).
+      '';
+    };
+
+    settings = lib.mkOption {
+      default = { };
+      description = ''
+        iggy-server configuration. Refer to the
+        [iggy documentation](https://iggy.apache.org/docs/server/configuration)
+        for available options. Sensitive values should be passed via
+        {option}`secretsFile` rather than set here.
+      '';
+      type = lib.types.submodule {
+        freeformType = format.type;
+        options = {
+          system.path = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/iggy";
+            readOnly = true;
+            description = ''
+              Path to the root directory where iggy stores its data.
+              Fixed to the systemd `StateDirectory` and cannot be changed.
+            '';
+          };
+          http.enabled = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Whether to enable the HTTP API transport.";
+          };
+          http.address = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:3000";
+            description = "Address and port for the HTTP API server.";
+          };
+          tcp.enabled = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Whether to enable the TCP transport.";
+          };
+          tcp.address = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:8090";
+            description = "Address and port for the TCP server.";
+          };
+          quic.enabled = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Whether to enable the QUIC transport.";
+          };
+          quic.address = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:8080";
+            description = "Address and port for the QUIC server.";
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.iggy-server = {
+      description = "Apache Iggy message streaming server";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      environment.IGGY_CONFIG_PATH = configFile;
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = lib.getExe' cfg.package "iggy-server";
+        StateDirectory = "iggy";
+        StateDirectoryMode = "0750";
+        Restart = "on-failure";
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      }
+      // lib.optionalAttrs (cfg.secretsFile != null) {
+        EnvironmentFile = cfg.secretsFile;
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts =
+        lib.optional cfg.settings.http.enabled (
+          lib.toInt (lib.last (lib.splitString ":" cfg.settings.http.address))
+        )
+        ++ lib.optional cfg.settings.tcp.enabled (
+          lib.toInt (lib.last (lib.splitString ":" cfg.settings.tcp.address))
+        );
+      allowedUDPPorts = lib.optional cfg.settings.quic.enabled (
+        lib.toInt (lib.last (lib.splitString ":" cfg.settings.quic.address))
+      );
+    };
+  };
+}
