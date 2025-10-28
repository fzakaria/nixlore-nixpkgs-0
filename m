From: "PadowYT2" <me@padow.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/pterodactyl-wings: init
Date: Tue, 28 Oct 2025 18:25:39 +0000
Message-ID: <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521/commits/33fdacd46232cf6e0b1e805d0301d2b4396792fb
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 .../services/misc/pterodactyl-wings.nix       | 198 ++++++++++++++++++
 3 files changed, 200 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/pterodactyl-wings.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2bac904d32ed..d82db0a844f0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,7 +32,7 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
-- [Pterodactyl](https://pterodactyl.io), a free, open-source game server management panel. Available as [services.pterodactyl.panel](#opt-services.pterodactyl.panel.enable).
+- [Pterodactyl](https://pterodactyl.io), a free, open-source game server management panel. Available as [services.pterodactyl.panel](#opt-services.pterodactyl.panel.enable) and [services.pterodactyl.wings](#opt-services.pterodactyl.wings.enable), a server control plane for Pterodactyl Panel.
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 042169e6e5cc..ee4b24be4f8d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -974,6 +974,7 @@
   ./services/misc/podgrab.nix
   ./services/misc/polaris.nix
   ./services/misc/portunus.nix
+  ./services/misc/pterodactyl-wings.nix
   ./services/misc/pufferpanel.nix
   ./services/misc/pykms.nix
   ./services/misc/radicle.nix
diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
new file mode 100644
index 000000000000..c7567c6b1719
--- /dev/null
+++ b/nixos/modules/services/misc/pterodactyl-wings.nix
@@ -0,0 +1,198 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.pterodactyl.wings;
+  yaml = pkgs.formats.yaml { };
+in
+{
+  options.services.pterodactyl.wings = {
+    enable = lib.mkEnableOption "Pterodactyl Wings service";
+
+    package = lib.mkPackageOption pkgs "pterodactyl-wings" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "pterodactyl-wings";
+      description = "User to run Wings as";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "pterodactyl-wings";
+      description = "Group to run Wings as";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the Wings API and SFTP ports in the firewall";
+    };
+
+    containerRuntime = lib.mkOption {
+      type = lib.types.enum [ "docker" ];
+      default = "docker";
+      description = "The container runtime to use for Wings";
+    };
+
+    rootDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/pterodactyl-wings";
+      description = "The root directory where all of Wings's data is stored";
+    };
+
+    logDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/log/pterodactyl-wings";
+      description = "Directory where logs for Wings and server installations are stored";
+    };
+
+    tmpDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/cache/pterodactyl-wings";
+      description = "Directory where temporary files for server installations are stored";
+    };
+
+    runDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/run/pterodactyl-wings";
+      description = "Directory where runtime files are stored";
+    };
+
+    secrets = {
+      tokenIdFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = "Path to token ID secret file";
+      };
+
+      tokenFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = "Path to token secret file";
+      };
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = yaml.type;
+      };
+      default = { };
+      description = "Wings configuration";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.settings ? uuid && cfg.settings.uuid != "";
+        message = "services.pterodactyl.wings.settings.uuid must be set";
+      }
+      {
+        assertion = cfg.settings ? remote && cfg.settings.remote != "";
+        message = "services.pterodactyl.wings.settings.remote must be set";
+      }
+      {
+        assertion =
+          (cfg.secrets.tokenIdFile != null) || (cfg.settings ? token_id && cfg.settings.token_id != "");
+        message = "must set either services.pterodactyl.wings.secrets.tokenIdFile or services.pterodactyl.wings.settings.token_id";
+      }
+      {
+        assertion = (cfg.secrets.tokenFile != null) || (cfg.settings ? token && cfg.settings.token != "");
+        message = "must set either services.pterodactyl.wings.secrets.tokenFile or services.pterodactyl.wings.settings.token";
+      }
+    ];
+
+    services.pterodactyl.wings.settings = {
+      token_id = lib.mkIf (cfg.secrets.tokenIdFile != null) (
+        lib.mkDefault "file://\${CREDENTIALS_DIRECTORY}/token_id"
+      );
+      token = lib.mkIf (cfg.secrets.tokenFile != null) (
+        lib.mkDefault "file://\${CREDENTIALS_DIRECTORY}/token"
+      );
+
+      api = {
+        host = lib.mkDefault "0.0.0.0";
+        port = lib.mkDefault 8080;
+      };
+
+      system = {
+        root_directory = lib.mkDefault cfg.rootDir;
+        log_directory = lib.mkDefault cfg.logDir;
+        data = lib.mkDefault "${cfg.rootDir}/volumes";
+        archive_directory = lib.mkDefault "${cfg.rootDir}/archives";
+        backup_directory = lib.mkDefault "${cfg.rootDir}/backups";
+        tmp_directory = lib.mkDefault cfg.tmpDir;
+        username = lib.mkDefault cfg.user;
+        user = {
+          uid = lib.mkDefault config.users.users.${cfg.user}.uid;
+          gid = lib.mkDefault config.users.groups.${cfg.group}.gid;
+        };
+        sftp = {
+          bind_address = lib.mkDefault "0.0.0.0";
+          bind_port = lib.mkDefault 2022;
+        };
+        passwd.directory = lib.mkDefault "${cfg.runDir}/etc";
+        machine_id.directory = lib.mkDefault "${cfg.runDir}/machine-id";
+      };
+
+      ignore_panel_config_updates = lib.mkDefault true;
+    };
+
+    virtualisation.docker.enable = lib.mkIf (cfg.containerRuntime == "docker") true;
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+      cfg.settings.api.port
+      cfg.settings.system.sftp.bind_port
+    ];
+
+    systemd.services.pterodactyl-wings = {
+      description = "Pterodactyl Wings service";
+      after = [
+        "network-online.target"
+        "docker.service"
+      ];
+      wants = [ "network-online.target" ];
+      requires = [ "docker.service" ];
+      partOf = [ "docker.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        StateDirectory = lib.removePrefix "/var/lib/" cfg.rootDir;
+        LogsDirectory = lib.removePrefix "/var/log/" cfg.logDir;
+        CacheDirectory = lib.removePrefix "/var/cache/" cfg.tmpDir;
+        RuntimeDirectory = lib.removePrefix "/run/" cfg.runDir;
+        ReadWritePaths = [
+          cfg.rootDir
+          cfg.logDir
+          cfg.tmpDir
+          cfg.runDir
+        ];
+
+        ExecStart = "${lib.getExe cfg.package} --config ${yaml.generate "config.yml" cfg.settings}";
+        Restart = "on-failure";
+        AmbientCapabilities = "CAP_CHOWN";
+        LoadCredential = lib.flatten [
+          (lib.optional (cfg.secrets.tokenIdFile != null) "token_id:${cfg.secrets.tokenIdFile}")
+          (lib.optional (cfg.secrets.tokenFile != null) "token:${cfg.secrets.tokenFile}")
+        ];
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "pterodactyl-wings") {
+      ${cfg.user} = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.rootDir;
+        extraGroups = [ "docker" ];
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "pterodactyl-wings") {
+      ${cfg.group} = { };
+    };
+  };
+}
