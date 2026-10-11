From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/minio: drop module
Date: Sun, 11 Oct 2026 21:33:40 +0000
Message-ID: <572974.patch.48558f3007ca@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974/commits/48558f3007cadb1dc3beee1813212b775a8a42a1
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   7 +
 nixos/modules/services/web-servers/minio.nix  | 221 ------------------
 4 files changed, 9 insertions(+), 222 deletions(-)
 delete mode 100644 nixos/modules/services/web-servers/minio.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 42ae0a200831..4c9bc50e68eb 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -371,6 +371,8 @@
   make the required changes to your configuration and database, if needed,
   before you upgrade to NixOS 26.11.
 
+- `services.minio` has been removed because the `minio` package was abandoned upstream and therefore dropped from nixpkgs.
+
 - `hydra` has been updated to the Rust queue runner/evaluator:
   - `services.hydra.dbi` was replaced by [services.hydra.dbUrl](#opt-services.hydra.dbUrl), which takes a `postgres://` URL instead of a DBI string.
   - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fbd0c931627a..4d23547b5b51 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1910,7 +1910,6 @@
   ./services/web-servers/lighttpd/gitweb.nix
   ./services/web-servers/merecat.nix
   ./services/web-servers/mighttpd2.nix
-  ./services/web-servers/minio.nix
   ./services/web-servers/molly-brown.nix
   ./services/web-servers/nginx/default.nix
   ./services/web-servers/nginx/tailscale-auth.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index dca8fabff596..8c0b858b48ea 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -306,6 +306,13 @@ in
     ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "meguca" ] "Use meguca has been removed from nixpkgs")
     (mkRemovedOptionModule [ "services" "mesos" ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule
+      [
+        "services"
+        "minio"
+      ]
+      "The minio module has been removed because the `minio` package was abandoned upstream and therefore dropped from nixpkgs."
+    ) # Added 2026-10-11
     (mkRemovedOptionModule [
       "services"
       "mxisd"
diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
deleted file mode 100644
index 42f76ced850b..000000000000
--- a/nixos/modules/services/web-servers/minio.nix
+++ /dev/null
@@ -1,221 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-  cfg = config.services.minio;
-
-  legacyCredentials =
-    cfg:
-    pkgs.writeText "minio-legacy-credentials" ''
-      MINIO_ROOT_USER=${cfg.accessKey}
-      MINIO_ROOT_PASSWORD=${cfg.secretKey}
-    '';
-in
-{
-  meta.maintainers = with maintainers; [
-    bachp
-    ryan4yin
-  ];
-
-  options.services.minio = {
-    enable = mkEnableOption "Minio Object Storage";
-
-    listenAddress = mkOption {
-      default = ":9000";
-      type = types.str;
-      description = "IP address and port of the server.";
-    };
-
-    consoleAddress = mkOption {
-      default = ":9001";
-      type = types.str;
-      description = "IP address and port of the web UI (console).";
-    };
-
-    dataDir = mkOption {
-      default = [ "/var/lib/minio/data" ];
-      type = types.listOf (types.either types.path types.str);
-      description = "The list of data directories or nodes for storing the objects. Use one path for regular operation and the minimum of 4 endpoints for Erasure Code mode.";
-    };
-
-    configDir = mkOption {
-      default = "/var/lib/minio/config";
-      type = types.path;
-      description = "The config directory, for the access keys and other settings.";
-    };
-
-    certificatesDir = mkOption {
-      default = "/var/lib/minio/certs";
-      type = types.path;
-      description = "The directory where TLS certificates are stored.";
-    };
-
-    accessKey = mkOption {
-      default = "";
-      type = types.str;
-      description = ''
-        Access key of 5 to 20 characters in length that clients use to access the server.
-        This overrides the access key that is generated by minio on first startup and stored inside the
-        `configDir` directory.
-      '';
-    };
-
-    secretKey = mkOption {
-      default = "";
-      type = types.str;
-      description = ''
-        Specify the Secret key of 8 to 40 characters in length that clients use to access the server.
-        This overrides the secret key that is generated by minio on first startup and stored inside the
-        `configDir` directory.
-      '';
-    };
-
-    rootCredentialsFile = mkOption {
-      type = types.nullOr types.path;
-      default = null;
-      description = ''
-        File containing the MINIO_ROOT_USER, default is "minioadmin", and
-        MINIO_ROOT_PASSWORD (length >= 8), default is "minioadmin"; in the format of
-        an EnvironmentFile=, as described by {manpage}`systemd.exec(5)`.
-      '';
-      example = "/etc/nixos/minio-root-credentials";
-    };
-
-    region = mkOption {
-      default = "us-east-1";
-      type = types.str;
-      description = ''
-        The physical location of the server. By default it is set to us-east-1, which is same as AWS S3's and Minio's default region.
-      '';
-    };
-
-    browser = mkOption {
-      default = true;
-      type = types.bool;
-      description = "Enable or disable access to web UI.";
-    };
-
-    package = mkPackageOption pkgs "minio" { };
-  };
-
-  config = mkIf cfg.enable {
-    warnings =
-      optional ((cfg.accessKey != "") || (cfg.secretKey != ""))
-        "services.minio.`accessKey` and services.minio.`secretKey` are deprecated, please use services.minio.`rootCredentialsFile` instead.";
-
-    systemd = lib.mkMerge [
-      {
-        tmpfiles.rules = [
-          "d '${cfg.configDir}' - minio minio - -"
-        ]
-        ++ (map (x: "d '" + x + "' - minio minio - - ") (builtins.filter lib.types.path.check cfg.dataDir));
-
-        services.minio = {
-          description = "Minio Object Storage";
-          wants = [ "network-online.target" ];
-          after = [ "network-online.target" ];
-          wantedBy = [ "multi-user.target" ];
-          serviceConfig = {
-            ExecStart = "${cfg.package}/bin/minio server --json --address ${cfg.listenAddress} --console-address ${cfg.consoleAddress} --config-dir=${cfg.configDir} --certs-dir=${cfg.certificatesDir} ${toString cfg.dataDir}";
-            Type = "simple";
-            User = "minio";
-            Group = "minio";
-            LimitNOFILE = 65536;
-            EnvironmentFile =
-              if (cfg.rootCredentialsFile != null) then
-                cfg.rootCredentialsFile
-              else if ((cfg.accessKey != "") || (cfg.secretKey != "")) then
-                (legacyCredentials cfg)
-              else
-                null;
-
-            # hardening
-            DevicePolicy = "closed";
-            CapabilityBoundingSet = "";
-            RestrictAddressFamilies = [
-              "AF_INET"
-              "AF_INET6"
-              "AF_NETLINK"
-              "AF_UNIX"
-            ];
-            DeviceAllow = "";
-            NoNewPrivileges = true;
-            PrivateDevices = true;
-            PrivateMounts = true;
-            PrivateTmp = true;
-            PrivateUsers = true;
-            ProtectClock = true;
-            ProtectControlGroups = true;
-            ProtectHome = true;
-            ProtectKernelLogs = true;
-            ProtectKernelModules = true;
-            ProtectKernelTunables = true;
-            MemoryDenyWriteExecute = true;
-            LockPersonality = true;
-            RemoveIPC = true;
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            SystemCallArchitectures = "native";
-            SystemCallFilter = [
-              "@system-service"
-              "~@privileged"
-            ];
-            ProtectProc = "invisible";
-            ProtectHostname = true;
-            UMask = "0077";
-            # minio opens /proc/mounts on startup
-            ProcSubset = "all";
-          };
-          environment = {
-            MINIO_REGION = "${cfg.region}";
-            MINIO_BROWSER = "${if cfg.browser then "on" else "off"}";
-          };
-        };
-      }
-
-      (lib.mkIf (cfg.rootCredentialsFile != null) {
-        # The service will fail if the credentials file is missing
-        services.minio.unitConfig.ConditionPathExists = cfg.rootCredentialsFile;
-
-        # The service will not restart if the credentials file has
-        # been changed. This can cause stale root credentials.
-        paths.minio-root-credentials = {
-          wantedBy = [ "multi-user.target" ];
-
-          pathConfig = {
-            PathChanged = [ cfg.rootCredentialsFile ];
-            Unit = "minio-restart.service";
-          };
-        };
-
-        services.minio-restart = {
-          description = "Restart MinIO";
-
-          script = ''
-            systemctl restart minio.service
-          '';
-
-          serviceConfig = {
-            Type = "oneshot";
-            Restart = "on-failure";
-            RestartSec = 5;
-          };
-        };
-      })
-    ];
-
-    users.users.minio = {
-      group = "minio";
-      uid = config.ids.uids.minio;
-    };
-
-    users.groups.minio.gid = config.ids.uids.minio;
-  };
-}
