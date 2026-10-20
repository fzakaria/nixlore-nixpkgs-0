From: "boogiewoogie" <boogie@woogie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/picoshare: init
Date: Tue, 20 Oct 2026 11:16:12 +0000
Message-ID: <576351.patch.f384195c3503@nixpkgs.nixlore.dev>
In-Reply-To: <576351@nixpkgs.nixlore.dev>
References: <576351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576351/commits/f384195c3503de6a8f1ae1b23c20a20c01aa00af
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/picoshare.nix | 119 ++++++++++++++++++
 3 files changed, 122 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/picoshare.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 9454206d24a8..dac714c18ee9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -169,6 +169,8 @@
 
 - [Spotify Soloist](https://developer.spotify.com/documentation/soloist), a headless Spotify Connect client. Available as [services.soloist](#opt-services.soloist.enable).
 
+- [Picoshare](https://github.com/mtlynch/picoshare), a minimalist, easy-to-host service for sharing images and other files. Available as [services.picoshare](#opt-services.picoshare.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b98dc798b374..d73ce7f9d245 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1832,6 +1832,7 @@
   ./services/web-apps/photoprism.nix
   ./services/web-apps/photoview.nix
   ./services/web-apps/phylactery.nix
+  ./services/web-apps/picoshare.nix
   ./services/web-apps/pict-rs.nix
   ./services/web-apps/pihole-web.nix
   ./services/web-apps/pixelfed.nix
diff --git a/nixos/modules/services/web-apps/picoshare.nix b/nixos/modules/services/web-apps/picoshare.nix
new file mode 100644
index 000000000000..4eb01d85dcfe
--- /dev/null
+++ b/nixos/modules/services/web-apps/picoshare.nix
@@ -0,0 +1,119 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.picoshare;
+in
+{
+  options.services.picoshare = {
+    enable = lib.mkEnableOption "A minimalist, easy-to-host service for sharing images and other files";
+
+    package = lib.mkPackageOption pkgs "picoshare" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 4001;
+      description = "TCP port on which to listen for HTTP connections (defaults to 4001).";
+    };
+
+    behindProxy = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Set to `true` for better logging when PicoShare is running behind a reverse proxy.";
+    };
+
+    secretFile = lib.mkOption {
+      type = lib.types.path;
+      description = "Path to a file containing the passphrase for the admin user. Required if `PS_SHARED_SECRET` is not set.";
+    };
+
+    databasePath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/picoshare/store.db";
+      description = "Path to picoshare's database.";
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (lib.types.either lib.types.str lib.types.int);
+      };
+      default = { };
+      description = "Environment variables to be set for the picoshare service. Can use systemd specifiers.";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+
+        The environment variables defined therein are passed to the oauth2-proxy instance protecting this client.
+        You can use environment variables to pass secrets to the service without adding
+        them to the world-redable nix store.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.picoshare = {
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      environment = {
+        PORT = toString cfg.port;
+        PS_BEHIND_PROXY = toString cfg.behindProxy;
+        PS_SHARED_SECRET_FILE = "%d/picoshare-secret";
+      }
+      // (lib.mapAttrs (_: value: toString value) cfg.environment);
+      unitConfig.Description = "picoshare service";
+      serviceConfig = {
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential = "picoshare-secret:${cfg.secretFile}";
+        ExecStart = "${lib.getExe cfg.package} -db ${cfg.databasePath}";
+        RestartSec = 30;
+        DynamicUser = true;
+        RuntimeDirectory = "picoshare";
+        StateDirectory = "picoshare";
+        CacheDirectory = "picoshare";
+        Restart = "on-failure";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        PrivateIPC = true;
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service @resources"
+          "~@clock @debug @module @mount @reboot @swap @cpu-emulation @obsolete @timer @chown @setuid @privileged @keyring @ipc"
+        ];
+        SystemCallErrorNumber = "EPERM";
+      };
+    };
+  };
+}
