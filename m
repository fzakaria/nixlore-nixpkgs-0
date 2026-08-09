From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sun, 09 Aug 2026 12:34:51 +0000
Message-ID: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
In-Reply-To: <550771@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771/commits/993da133086433379930d07796df0a9181fe5673
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/web-apps/papra.nix     | 199 +++++++++++++++---
 2 files changed, 169 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f0269cb2d99a..a917c56cd333 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -193,6 +193,8 @@
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
+- The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough.
+
 - `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
 
 - [firefox-syncserver.database.type](#opt-services.firefox-syncserver.database.type) no longer defaults to `"mysql"`. You must now explicitly choose between `"mysql"` and `"postgresql"`. New deployments should prefer PostgreSQL.
diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
index a9a4d2b66ccb..38f0a5282371 100644
--- a/nixos/modules/services/web-apps/papra.nix
+++ b/nixos/modules/services/web-apps/papra.nix
@@ -8,14 +8,22 @@ let
   cfg = config.services.papra;
   defaultUser = "papra";
   defaultGroup = "papra";
-  defaultEnv = {
-    SERVER_SERVE_PUBLIC_DIR = true;
-    PORT = 1221;
-    DATABASE_URL = "file:/var/lib/papra/db.sqlite";
-    DOCUMENT_STORAGE_FILESYSTEM_ROOT = "/var/lib/papra/local-documents";
-  };
 in
 {
+  imports = [
+    (lib.mkChangedOptionModule
+      [ "services" "papra" "environmentFile" ]
+      [ "services" "papra" "environmentFiles" ]
+      (
+        config:
+        let
+          value = lib.getAttrFromPath [ "services" "papra" "environmentFile" ] config;
+        in
+        if value == null then [ ] else [ value ]
+      )
+    )
+  ];
+
   options = {
     services.papra = {
       enable = lib.mkEnableOption "Papra";
@@ -37,31 +45,103 @@ in
 
       package = lib.mkPackageOption pkgs "papra" { };
 
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to open the firewall for Papra.
+        '';
+      };
+
       environment = lib.mkOption {
-        type =
-          with lib.types;
-          attrsOf (oneOf [
-            str
-            int
-            float
-            bool
-            path
-            package
-          ]);
-        default = defaultEnv;
-        example = {
-          PORT = 1221;
+        type = lib.types.submodule {
+          freeformType =
+            with lib.types;
+            attrsOf (oneOf [
+              str
+              int
+              float
+              bool
+              path
+              package
+            ]);
+
+          options = {
+            PORT = lib.mkOption {
+              type = lib.types.port;
+              default = 1221;
+              description = ''
+                The port on which Papra listens.
+                See <https://docs.papra.app/self-hosting/configuration/#port> for more information.
+              '';
+            };
+
+            DATABASE_URL = lib.mkOption {
+              type = lib.types.str;
+              default = "file:/var/lib/papra/db.sqlite";
+              description = ''
+                The URL of the database.
+                See <https://docs.papra.app/self-hosting/configuration/#database_url> for more information.
+
+                ::: {.note}
+                When specifying a `file:` URL with an absolute path through this option,
+                the database's parent directory is automatically added to the systemd
+                service's `ReadWritePaths`. Other local database paths, including paths
+                specified through `environmentFiles`, may need to be added to `ReadWritePaths` manually.
+                :::
+              '';
+            };
+
+            INGESTION_FOLDER_ROOT_PATH = lib.mkOption {
+              type = lib.types.path;
+              default = "/var/lib/papra/ingestion";
+              description = ''
+                The root directory in which ingestion folders for each organization are stored.
+                The parent directory must already exist if using a custom path.
+                See <https://docs.papra.app/self-hosting/configuration/#ingestion_folder_root_path> for more information.
+              '';
+            };
+
+            DOCUMENT_STORAGE_FILESYSTEM_ROOT = lib.mkOption {
+              type = lib.types.path;
+              default = "/var/lib/papra/local-documents";
+              description = ''
+                The root directory to store documents in.
+                The parent directory must already exist if using a custom path.
+                See <https://docs.papra.app/self-hosting/configuration/#document_storage_filesystem_root> for more information.
+              '';
+            };
+
+            SERVER_SERVE_PUBLIC_DIR = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = ''
+                Whether to serve the public directory.
+                See <https://docs.papra.app/self-hosting/configuration/#server_serve_public_dir> for more information.
+              '';
+            };
+          };
         };
-        description = "Environment variables to set for the service.";
+        default = { };
+        description = ''
+          Environment variables to pass to Papra.
+          See <https://docs.papra.app/self-hosting/configuration/#configuration-variables> for more information.
+        '';
       };
 
-      environmentFile = lib.mkOption {
-        type = with lib.types; nullOr path;
-        default = null;
-        description = "Environment file, usefult to provide secrets to the service";
+      environmentFiles = lib.mkOption {
+        type = with lib.types; listOf path;
+        default = [ ];
+        example = [ "/run/secrets/papra.env" ];
+        description = ''
+          Files to load environment variables from in addition to [](#opt-services.papra.environment).
+          This is useful to avoid putting secrets into the nix store.
+          See <https://docs.papra.app/self-hosting/configuration/#configuration-variables> for more information.
+        '';
       };
     };
   };
+
   config = lib.mkIf cfg.enable {
     users = {
       users = lib.optionalAttrs (cfg.user == defaultUser) {
@@ -76,6 +156,18 @@ in
       };
     };
 
+    systemd.tmpfiles.settings."10-papra" = {
+      "${cfg.environment.DOCUMENT_STORAGE_FILESYSTEM_ROOT}".d = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
+
+      "${cfg.environment.INGESTION_FOLDER_ROOT_PATH}".d = {
+        mode = "0770";
+        inherit (cfg) user group;
+      };
+    };
+
     systemd.services.papra = {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
@@ -85,15 +177,58 @@ in
         User = cfg.user;
         Group = cfg.group;
         StateDirectory = "papra";
-        EnvironmentFile = cfg.environmentFile;
+        StateDirectoryMode = "0700";
+        EnvironmentFile = cfg.environmentFiles;
+        ReadWritePaths = lib.unique (
+          [
+            cfg.environment.DOCUMENT_STORAGE_FILESYSTEM_ROOT
+            cfg.environment.INGESTION_FOLDER_ROOT_PATH
+          ]
+          ++ lib.optional (lib.hasPrefix "file:/" cfg.environment.DATABASE_URL) (
+            dirOf (lib.removePrefix "file:" cfg.environment.DATABASE_URL)
+          )
+        );
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        LockPersonality = true;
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
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0007";
       };
-      environment =
-        let
-          environmentwithDefaults = defaultEnv // cfg.environment;
-        in
-        (lib.mapAttrs (
-          _: s: if lib.isBool s then lib.boolToString s else toString s
-        ) environmentwithDefaults);
+      environment = lib.mapAttrs (
+        _: s: if lib.isBool s then lib.boolToString s else toString s
+      ) cfg.environment;
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.environment.PORT ];
     };
   };
 
