From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmonia: 2.1.0 -> 3.0.0
Date: Sun, 08 Feb 2026 22:53:22 +0000
Message-ID: <488515.patch.b5a97873d917@nixpkgs.nixlore.dev>
In-Reply-To: <488515@nixpkgs.nixlore.dev>
References: <488515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488515/commits/b5a97873d917d0ef43b2d13eba6a72bb38c2a3cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/nix-community/harmonia/compare/harmonia-v2.1.0...harmonia-v3.0.0

Changelog:
https://github.com/nix-community/harmonia/releases/tag/harmonia-v3.0.0
---
 .../modules/services/networking/harmonia.nix  | 341 +++++++++++++-----
 nixos/tests/harmonia.nix                      |   4 +-
 pkgs/by-name/ha/harmonia/package.nix          |   9 +-
 3 files changed, 262 insertions(+), 92 deletions(-)

diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
index b8717e5fb0b6..5a7902f952e7 100644
--- a/nixos/modules/services/networking/harmonia.nix
+++ b/nixos/modules/services/networking/harmonia.nix
@@ -6,112 +6,281 @@
 }:
 let
   cfg = config.services.harmonia;
+  cacheCfg = cfg.cache;
+  daemonCfg = cfg.daemon;
+
   format = pkgs.formats.toml { };
 
-  signKeyPaths = cfg.signKeyPaths ++ lib.optional (cfg.signKeyPath != null) cfg.signKeyPath;
+  signKeyPaths =
+    cacheCfg.signKeyPaths ++ (if cacheCfg.signKeyPath != null then [ cacheCfg.signKeyPath ] else [ ]);
   credentials = lib.imap0 (i: signKeyPath: {
     id = "sign-key-${toString i}";
     path = signKeyPath;
   }) signKeyPaths;
 in
 {
+  imports = [
+    # Renamed options for flat harmonia -> harmonia.cache
+    (lib.mkRenamedOptionModule
+      [ "services" "harmonia" "enable" ]
+      [ "services" "harmonia" "cache" "enable" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "harmonia" "signKeyPath" ]
+      [ "services" "harmonia" "cache" "signKeyPath" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "harmonia" "signKeyPaths" ]
+      [ "services" "harmonia" "cache" "signKeyPaths" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "harmonia" "settings" ]
+      [ "services" "harmonia" "cache" "settings" ]
+    )
+    # Note: package stays at the top level
+  ];
+
   options = {
     services.harmonia = {
-      enable = lib.mkEnableOption "Harmonia: Nix binary cache written in Rust";
+      package = lib.mkPackageOption pkgs "harmonia" { };
 
-      signKeyPath = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = "DEPRECATED: Use `services.harmonia.signKeyPaths` instead. Path to the signing key to use for signing the cache";
-      };
+      cache = {
+        enable = lib.mkEnableOption "Harmonia: Nix binary cache written in Rust";
+
+        signKeyPath = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "DEPRECATED: Use `services.harmonia-dev.cache.signKeyPaths` instead. Path to the signing key to use for signing the cache";
+        };
 
-      signKeyPaths = lib.mkOption {
-        type = lib.types.listOf lib.types.path;
-        default = [ ];
-        description = "Paths to the signing keys to use for signing the cache";
+        signKeyPaths = lib.mkOption {
+          type = lib.types.listOf lib.types.path;
+          default = [ ];
+          description = "Paths to the signing keys to use for signing the cache";
+        };
+
+        settings = lib.mkOption {
+          inherit (format) type;
+          default = { };
+          description = ''
+            Settings to merge with the default configuration.
+            For the list of the default configuration, see <https://github.com/nix-community/harmonia/tree/master#configuration>.
+          '';
+        };
       };
 
-      package = lib.mkPackageOption pkgs "harmonia" { };
+      daemon = {
+        enable = lib.mkEnableOption "Harmonia daemon: Nix daemon protocol implementation";
+
+        socketPath = lib.mkOption {
+          type = lib.types.str;
+          default = "/run/harmonia-daemon/socket";
+          description = "Path where the daemon socket will be created";
+        };
+
+        storeDir = lib.mkOption {
+          type = lib.types.str;
+          default = "/nix/store";
+          description = "Path to the Nix store directory";
+        };
 
-      settings = lib.mkOption {
-        inherit (format) type;
-        default = { };
-        description = ''
-          Settings to merge with the default configuration.
-          For the list of the default configuration, see <https://github.com/nix-community/harmonia/tree/master#configuration>.
-        '';
+        dbPath = lib.mkOption {
+          type = lib.types.str;
+          default = "/nix/var/nix/db/db.sqlite";
+          description = "Path to the Nix database";
+        };
+
+        logLevel = lib.mkOption {
+          type = lib.types.str;
+          default = "info";
+          description = "Log level for the daemon";
+        };
       };
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    warnings = lib.optional (
-      cfg.signKeyPath != null
-    ) "`services.harmonia.signKeyPath` is deprecated, use `services.harmonia.signKeyPaths` instead";
-    nix.settings.extra-allowed-users = [ "harmonia" ];
-    users.users.harmonia = {
-      isSystemUser = true;
-      group = "harmonia";
-    };
-    users.groups.harmonia = { };
-
-    systemd.services.harmonia = {
-      description = "harmonia binary cache service";
-
-      requires = [ "nix-daemon.socket" ];
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-
-      environment = {
-        CONFIG_FILE = format.generate "harmonia.toml" cfg.settings;
-        SIGN_KEY_PATHS = lib.strings.concatMapStringsSep " " (
-          credential: "%d/${credential.id}"
-        ) credentials;
-        # Note: it's important to set this for nix-store, because it wants to use
-        # $HOME in order to use a temporary cache dir. bizarre failures will occur
-        # otherwise
-        HOME = "/run/harmonia";
+  config = lib.mkMerge [
+    (lib.mkIf cacheCfg.enable {
+      warnings =
+        if cacheCfg.signKeyPath != null then
+          [
+            "`services.harmonia.cache.signKeyPath` is deprecated, use `services.harmonia.cache.signKeyPaths` instead"
+          ]
+        else
+          [ ];
+
+      nix.settings.extra-allowed-users = [ "harmonia" ];
+      users.users.harmonia = {
+        isSystemUser = true;
+        group = "harmonia";
       };
+      users.groups.harmonia = { };
+
+      services.harmonia.cache.settings = builtins.mapAttrs (_: v: lib.mkDefault v) (
+        {
+          bind = "[::]:5000";
+          workers = 4;
+          max_connection_rate = 256;
+          priority = 50;
+        }
+        // lib.optionalAttrs daemonCfg.enable {
+          daemon_socket = daemonCfg.socketPath;
+        }
+      );
 
-      serviceConfig = {
-        ExecStart = lib.getExe cfg.package;
-        User = "harmonia";
-        Group = "harmonia";
-        Restart = "on-failure";
-        PrivateUsers = true;
-        DeviceAllow = [ "" ];
-        UMask = "0066";
-        RuntimeDirectory = "harmonia";
-        LoadCredential = map (credential: "${credential.id}:${credential.path}") credentials;
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-          "~@resources"
-        ];
-        CapabilityBoundingSet = "";
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        ProtectKernelLogs = true;
-        ProtectHostname = true;
-        ProtectClock = true;
-        RestrictRealtime = true;
-        MemoryDenyWriteExecute = true;
-        ProcSubset = "pid";
-        ProtectProc = "invisible";
-        RestrictNamespaces = true;
-        SystemCallArchitectures = "native";
-        PrivateNetwork = false;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        NoNewPrivileges = true;
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        LockPersonality = true;
-        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
-        LimitNOFILE = 65536;
+      systemd.services.harmonia = {
+        description = "harmonia binary cache service";
+
+        requires = if daemonCfg.enable then [ "harmonia-daemon.service" ] else [ "nix-daemon.socket" ];
+        after = [ "network.target" ] ++ lib.optional daemonCfg.enable "harmonia-daemon.service";
+        wantedBy = [ "multi-user.target" ];
+
+        environment = {
+          CONFIG_FILE = format.generate "harmonia.toml" cacheCfg.settings;
+          SIGN_KEY_PATHS = lib.strings.concatMapStringsSep " " (
+            credential: "%d/${credential.id}"
+          ) credentials;
+          # Note: it's important to set this for nix-store, because it wants to use
+          # $HOME in order to use a temporary cache dir. bizarre failures will occur
+          # otherwise
+          HOME = "/run/harmonia";
+        };
+
+        serviceConfig = {
+          ExecStart = lib.getExe cfg.package;
+          User = "harmonia";
+          Group = "harmonia";
+          Restart = "on-failure";
+          PrivateUsers = true;
+          DeviceAllow = [ "" ];
+          UMask = "0066";
+          RuntimeDirectory = "harmonia";
+          LoadCredential = map (credential: "${credential.id}:${credential.path}") credentials;
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+          CapabilityBoundingSet = "";
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectControlGroups = true;
+          ProtectKernelLogs = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          RestrictRealtime = true;
+          MemoryDenyWriteExecute = true;
+          ProcSubset = "pid";
+          ProtectProc = "invisible";
+          RestrictNamespaces = true;
+          SystemCallArchitectures = "native";
+          PrivateNetwork = false;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateMounts = true;
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          LockPersonality = true;
+          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+          LimitNOFILE = 65536;
+        };
       };
-    };
-  };
+    })
+
+    (lib.mkIf daemonCfg.enable {
+      systemd.services.harmonia-daemon =
+        let
+          daemonConfig = {
+            socket_path = daemonCfg.socketPath;
+            store_dir = daemonCfg.storeDir;
+            db_path = daemonCfg.dbPath;
+            log_level = daemonCfg.logLevel;
+          };
+          daemonConfigFile = format.generate "harmonia-daemon.toml" daemonConfig;
+        in
+        {
+          description = "Harmonia Nix daemon protocol server";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+
+          environment = {
+            RUST_LOG = daemonCfg.logLevel;
+            RUST_BACKTRACE = "1";
+            HARMONIA_DAEMON_CONFIG = daemonConfigFile;
+          };
+
+          serviceConfig = {
+            Type = "simple";
+            ExecStart = lib.getExe' cfg.package "harmonia-daemon";
+            Restart = "on-failure";
+            RestartSec = 5;
+
+            # Socket will be created at runtime
+            RuntimeDirectory = "harmonia-daemon";
+
+            # Run as root to access the Nix database
+            # Note: The Nix database is owned by root and requires root access
+            NoNewPrivileges = true;
+            PrivateTmp = true;
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            # SQLite needs write access for WAL mode
+            ReadWritePaths = [
+              (builtins.dirOf daemonCfg.dbPath) # Need write access for WAL and SHM files
+            ];
+            ReadOnlyPaths = [
+              daemonCfg.storeDir
+            ];
+
+            # System call filtering
+            SystemCallFilter = [
+              "@system-service"
+              "~@privileged"
+              "@chown" # for sockets
+              "~@resources"
+            ];
+            SystemCallArchitectures = "native";
+
+            # Capabilities
+            CapabilityBoundingSet = "";
+
+            # Device access
+            DeviceAllow = [ "" ];
+            PrivateDevices = true;
+
+            # Kernel protection
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectControlGroups = true;
+            ProtectKernelLogs = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+
+            # Memory protection
+            MemoryDenyWriteExecute = true;
+            LockPersonality = true;
+
+            # Process visibility
+            ProcSubset = "pid";
+            ProtectProc = "invisible";
+
+            # Namespace restrictions
+            RestrictNamespaces = true;
+            PrivateMounts = true;
+
+            # Network restrictions
+            RestrictAddressFamilies = "AF_UNIX";
+            PrivateNetwork = false;
+
+            # Resource limits
+            LimitNOFILE = 65536;
+            RestrictRealtime = true;
+
+            # Misc restrictions
+            UMask = "0077";
+          };
+        };
+    })
+  ];
 }
diff --git a/nixos/tests/harmonia.nix b/nixos/tests/harmonia.nix
index c58f24af25c9..f847ed771450 100644
--- a/nixos/tests/harmonia.nix
+++ b/nixos/tests/harmonia.nix
@@ -5,7 +5,7 @@
 
   nodes = {
     harmonia = {
-      services.harmonia = {
+      services.harmonia.cache = {
         enable = true;
         signKeyPaths = [
           (pkgs.writeText "cache-key" "cache.example.com-1:9FhO0w+7HjZrhvmzT1VlAZw4OSAlFGTgC24Seg3tmPl4gZBdwZClzTTHr9cVzJpwsRSYLTu7hEAQe3ljy92CWg==")
@@ -37,7 +37,7 @@
 
       harmonia.wait_for_unit("harmonia.service")
 
-      client01.wait_until_succeeds("curl -f http://harmonia:5000/nix-cache-info | grep '${toString nodes.harmonia.services.harmonia.settings.priority}' >&2")
+      client01.wait_until_succeeds("curl -f http://harmonia:5000/nix-cache-info | grep '${toString nodes.harmonia.services.harmonia.cache.settings.priority}' >&2")
       client01.succeed("curl -f http://harmonia:5000/version | grep '${nodes.harmonia.services.harmonia.package.version}' >&2")
 
       client01.succeed("cat /etc/nix/nix.conf >&2")
diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
index b7f2d6553d19..debe7bdd1de0 100644
--- a/pkgs/by-name/ha/harmonia/package.nix
+++ b/pkgs/by-name/ha/harmonia/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "harmonia";
-  version = "2.1.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "harmonia";
     tag = "harmonia-v${finalAttrs.version}";
-    hash = "sha256-Ch7CBPwSKZxCmZwFunNCA8E74TcOWp9MLbhe3/glQ6w=";
+    hash = "sha256-BovRI3p2KXwQ6RF49NqLc0uKP/Jk+yA8E0eqScaIP68=";
   };
 
-  cargoHash = "sha256-7HZoXNL7nf6NUNnh6gzXsZ2o4eeEQL7/KDdIcbh7/jM=";
+  cargoHash = "sha256-X3A+gV32itmt0SqepioT64IGzHfrCdLsQjF6EDwCTbo=";
 
   doCheck = false;
 
@@ -41,8 +41,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Nix binary cache";
     homepage = "https://github.com/nix-community/harmonia";
+    changelog = "https://github.com/nix-community/harmonia/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mic92 ];
-    mainProgram = "harmonia";
+    mainProgram = "harmonia-cache";
   };
 })
