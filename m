From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zerobyte: init
Date: Sat, 29 Aug 2026 18:10:04 +0000
Message-ID: <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
In-Reply-To: <557765@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765/commits/70d2c16dcc3be04ad96a6dca5300ce1210ae0fef
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/zerobyte.nix  | 239 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/zerobyte.nix                      |  25 ++
 pkgs/by-name/ze/zerobyte/package.nix          |   4 +
 6 files changed, 272 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/zerobyte.nix
 create mode 100644 nixos/tests/zerobyte.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 496e5eb33a5c..7b3232a49dd4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -34,6 +34,8 @@
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
+- [Zerobyte](https://github.com/nicotsx/zerobyte), backup automation for self-hosters built on top of restic, with a web interface to schedule, manage and monitor encrypted backups. Available as [services.zerobyte](#opt-services.zerobyte.enable).
+
 - [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ae8ad38b841e..c577f498d9e6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1871,6 +1871,7 @@
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
+  ./services/web-apps/zerobyte.nix
   ./services/web-apps/zipline.nix
   ./services/web-apps/zitadel.nix
   ./services/web-servers/agate.nix
diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
new file mode 100644
index 000000000000..90c386c40db8
--- /dev/null
+++ b/nixos/modules/services/web-apps/zerobyte.nix
@@ -0,0 +1,239 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.zerobyte;
+in
+{
+  meta.maintainers = with lib.maintainers; [ pbek ];
+
+  options.services.zerobyte = {
+    enable = lib.mkEnableOption "Zerobyte, backup automation for self-hosters built on top of restic";
+
+    package = lib.mkPackageOption pkgs "zerobyte" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "zerobyte";
+      description = "User account under which Zerobyte runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "zerobyte";
+      description = "Group under which Zerobyte runs.";
+    };
+
+    appSecretFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/zerobyte-app-secret";
+      description = ''
+        Path to a file containing the application secret (32–256 characters),
+        used to encrypt sensitive data in the database. Generate one with
+        `openssl rand -hex 32`.
+
+        This should not be a path in the Nix store. The file is passed to the
+        service via systemd credentials.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/zerobyte";
+      description = ''
+        Directory used to store the database, encryption keys, local
+        repositories, volume mounts and the restic cache.
+
+        Do not point this to a network share, this will cause permission
+        issues and strong performance degradation.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (
+          lib.types.oneOf [
+            lib.types.bool
+            lib.types.int
+            lib.types.str
+          ]
+        );
+      };
+      default = { };
+      example = {
+        BASE_URL = "https://zerobyte.example.com";
+        LOG_LEVEL = "debug";
+        GOMAXPROCS = 2;
+        TRUST_PROXY = true;
+      };
+      description = ''
+        Zerobyte configuration passed as environment variables. See
+        <https://github.com/nicotsx/zerobyte#configuration> for the available
+        settings.
+
+        `BASE_URL` is required. It is highly discouraged to expose Zerobyte
+        directly to the internet; bind `HOST` to localhost and use a secure
+        tunnel or an authenticating reverse proxy instead.
+
+        Do not put secrets here; use
+        [](#opt-services.zerobyte.environmentFile) instead.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/zerobyte.env";
+      description = ''
+        Environment file loaded by systemd, which may be used to pass secrets
+        such as `APP_SECRET` to Zerobyte without putting them into the Nix
+        store.
+      '';
+    };
+
+    provisioningFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to a JSON file with operator-managed repositories and volumes to
+        sync at startup. See
+        <https://zerobyte.app/docs/guides/provisioning> for the format.
+
+        This may contain secrets, so it should not be a path in the Nix store.
+        The file is passed to the service via systemd credentials.
+      '';
+    };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = with pkgs; [
+        cifs-utils
+        davfs2
+        fuse3
+        nfs-utils
+        openssh
+        sshfs
+        util-linux
+      ];
+      defaultText = lib.literalExpression "with pkgs; [ cifs-utils davfs2 fuse3 nfs-utils openssh sshfs util-linux ]";
+      description = ''
+        Extra packages added to the `PATH` of the Zerobyte service. The
+        default contains the tools needed to mount NFS, SMB, WebDAV and SFTP
+        volumes. Add `shoutrrr` here if you want notifications to be
+        delivered.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the Zerobyte web interface.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.zerobyte.settings = {
+      NODE_ENV = lib.mkDefault "production";
+      # The generated web server binds to all interfaces and port 3000 when
+      # these are unset. Bind to 127.0.0.1 and use port 4096 like upstream:
+      # https://github.com/nicotsx/zerobyte/blob/main/Dockerfile
+      HOST = lib.mkDefault "127.0.0.1";
+      PORT = lib.mkDefault 4096;
+      RESTIC_HOSTNAME = lib.mkDefault config.networking.hostName;
+      ZEROBYTE_DATABASE_URL = "${cfg.dataDir}/data/zerobyte.db";
+      RESTIC_PASS_FILE = "${cfg.dataDir}/data/restic.pass";
+      ZEROBYTE_REPOSITORIES_DIR = "${cfg.dataDir}/repositories";
+      ZEROBYTE_VOLUMES_DIR = "${cfg.dataDir}/volumes";
+      RESTIC_CACHE_DIR = "${cfg.dataDir}/restic/cache";
+      RCLONE_CONFIG_DIR = "${cfg.dataDir}/rclone";
+      ENABLE_LOCAL_AGENT = lib.mkDefault true;
+    }
+    // lib.optionalAttrs (cfg.provisioningFile != null) {
+      PROVISIONING_PATH = "%d/provisioning.json";
+    }
+    // lib.optionalAttrs (cfg.appSecretFile != null) {
+      APP_SECRET_FILE = "%d/app-secret";
+    };
+
+    assertions = [
+      {
+        assertion = cfg.settings ? BASE_URL;
+        message = "services.zerobyte.settings.BASE_URL must be set.";
+      }
+      {
+        assertion = cfg.appSecretFile != null || cfg.environmentFile != null || cfg.settings ? APP_SECRET;
+        message = ''
+          services.zerobyte: A secret is required to encrypt sensitive data in
+          the database. Set `services.zerobyte.appSecretFile` or provide
+          `APP_SECRET` via `services.zerobyte.environmentFile`.
+        '';
+      }
+      {
+        assertion = !(cfg.settings ? APP_SECRET);
+        message = ''
+          services.zerobyte.settings.APP_SECRET would expose the secret in the
+          Nix store. Use `services.zerobyte.appSecretFile` or
+          `services.zerobyte.environmentFile` instead.
+        '';
+      }
+    ];
+
+    systemd.services.zerobyte = {
+      description = "Zerobyte backup automation";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment = lib.mapAttrs (
+        _: value: if lib.isBool value then lib.boolToString value else toString value
+      ) cfg.settings;
+
+      path = [ cfg.package ] ++ cfg.extraPackages;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        StateDirectory = lib.mkIf (lib.hasPrefix "/var/lib/" cfg.dataDir) (
+          lib.removePrefix "/var/lib/" cfg.dataDir
+        );
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential =
+          lib.optional (cfg.appSecretFile != null) "app-secret:${cfg.appSecretFile}"
+          ++ lib.optional (cfg.provisioningFile != null) "provisioning.json:${cfg.provisioningFile}";
+
+        # The local agent and the volume mount backends need these to perform
+        # NFS, SMB, WebDAV and SFTP mounts.
+        AmbientCapabilities = [ "CAP_SYS_ADMIN" ];
+        CapabilityBoundingSet = [ "CAP_SYS_ADMIN" ];
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectHome = lib.mkDefault false;
+        ProtectSystem = lib.mkDefault "full";
+        RestartSec = "10s";
+        UMask = "0077";
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "zerobyte") {
+      zerobyte = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "zerobyte") { zerobyte = { }; };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ (lib.toInt (toString cfg.settings.PORT)) ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index eb56b7796a98..b9746ff11a7e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1971,6 +1971,7 @@ in
   zammad = runTest ./zammad.nix;
   zapret2 = runTest ./zapret2.nix;
   zenohd = runTest ./zenohd.nix;
+  zerobyte = runTest ./zerobyte.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
   zfs = import ./zfs.nix { inherit system pkgs runTest; };
   zigbee2mqtt = runTest ./zigbee2mqtt.nix;
diff --git a/nixos/tests/zerobyte.nix b/nixos/tests/zerobyte.nix
new file mode 100644
index 000000000000..00d0d6ea2fbb
--- /dev/null
+++ b/nixos/tests/zerobyte.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+{
+  name = "zerobyte";
+  meta.maintainers = with lib.maintainers; [ pbek ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.zerobyte = {
+        enable = true;
+        settings.BASE_URL = "http://localhost:4096";
+        # Test-only secret; a real deployment would use sops/agenix instead of
+        # a file in the Nix store.
+        environmentFile = pkgs.writeText "zerobyte.env" ''
+          APP_SECRET=94bad469e4b4e7c7f5a2b6a8c0d2e4f6a8b0c2d4e6f8a0b2c4d6e8f0a2b4c66e25
+        '';
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("zerobyte.service")
+    machine.wait_for_open_port(4096)
+    machine.succeed("curl --fail -o /dev/null http://localhost:4096/")
+  '';
+}
diff --git a/pkgs/by-name/ze/zerobyte/package.nix b/pkgs/by-name/ze/zerobyte/package.nix
index 6116d7728a65..d889e4e9670a 100644
--- a/pkgs/by-name/ze/zerobyte/package.nix
+++ b/pkgs/by-name/ze/zerobyte/package.nix
@@ -9,6 +9,7 @@
   rclone,
   restic,
   writableTmpDirAsHomeHook,
+  nixosTests,
 }:
 
 let
@@ -158,6 +159,9 @@ stdenv.mkDerivation (finalAttrs: {
         "node_modules"
       ];
     };
+    tests = {
+      inherit (nixosTests) zerobyte;
+    };
   };
 
   meta = {
