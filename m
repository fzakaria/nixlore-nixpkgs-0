From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/alerta: remove module
Date: Wed, 07 Oct 2026 14:20:06 +0000
Message-ID: <571339.patch.fbb972c0c254@nixpkgs.nixlore.dev>
In-Reply-To: <571339@nixpkgs.nixlore.dev>
References: <571339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571339/commits/fbb972c0c254c03335a79657dc840a184b766b76
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/monitoring/alerta.nix  | 117 ------------------
 4 files changed, 5 insertions(+), 118 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/alerta.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0bd05ef80140..0e7de1af2ca2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -312,6 +312,8 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
+- `services.alerta` was removed, as the `alerta-server` was removed due to being unmaintained and being marked as broken due to unfixed security vulnerabilities.
+
 - The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dms-shell.excludePackages`. Networking and calendar backends are configured separately.
 - `programs.dms-shell` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 141722e2e2d7..cce0a931c777 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1039,7 +1039,6 @@
   ./services/misc/ytdl-sub.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
-  ./services/monitoring/alerta.nix
   ./services/monitoring/alloy.nix
   ./services/monitoring/amazon-cloudwatch-agent.nix
   ./services/monitoring/apcupsd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 1c59dccae9e1..83fda5808908 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -132,6 +132,9 @@ in
       The hidepid module was removed, since the underlying machinery
       is broken when using cgroups-v2.
     '')
+    (mkRemovedOptionModule [ "services" "alerta" ]
+      "Was removed,as the `alerta-server` package has been removed after having been marked as insecure, as no new maintainer stepped up to update the package to a fixed version."
+    )
     (mkRemovedOptionModule [ "services" "antennas" ]
       "The antennas package and the corresponding module have been removed as they only work with tvheadend, which nobody was willing to maintain and was stuck on an unmaintained version that required FFmpeg 4; please see https://github.com/NixOS/nixpkgs/pull/332259 if you are interested in maintaining a newer version."
     )
diff --git a/nixos/modules/services/monitoring/alerta.nix b/nixos/modules/services/monitoring/alerta.nix
deleted file mode 100644
index 702bc3f90150..000000000000
--- a/nixos/modules/services/monitoring/alerta.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.alerta;
-
-  alertaConf = pkgs.writeTextFile {
-    name = "alertad.conf";
-    text = ''
-      DATABASE_URL = '${cfg.databaseUrl}'
-      DATABASE_NAME = '${cfg.databaseName}'
-      LOG_FILE = '${cfg.logDir}/alertad.log'
-      LOG_FORMAT = '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
-      CORS_ORIGINS = [ ${lib.concatMapStringsSep ", " (s: "\"" + s + "\"") cfg.corsOrigins} ];
-      AUTH_REQUIRED = ${if cfg.authenticationRequired then "True" else "False"}
-      SIGNUP_ENABLED = ${if cfg.signupEnabled then "True" else "False"}
-      ${cfg.extraConfig}
-    '';
-  };
-in
-{
-  options.services.alerta = {
-    enable = lib.mkEnableOption "alerta";
-
-    port = lib.mkOption {
-      type = lib.types.port;
-      default = 5000;
-      description = "Port of Alerta";
-    };
-
-    bind = lib.mkOption {
-      type = lib.types.str;
-      default = "0.0.0.0";
-      description = "Address to bind to. The default is to bind to all addresses";
-    };
-
-    logDir = lib.mkOption {
-      type = lib.types.path;
-      description = "Location where the logfiles are stored";
-      default = "/var/log/alerta";
-    };
-
-    databaseUrl = lib.mkOption {
-      type = lib.types.str;
-      description = "URL of the MongoDB or PostgreSQL database to connect to";
-      default = "mongodb://localhost";
-    };
-
-    databaseName = lib.mkOption {
-      type = lib.types.str;
-      description = "Name of the database instance to connect to";
-      default = "monitoring";
-    };
-
-    corsOrigins = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      description = "List of URLs that can access the API for Cross-Origin Resource Sharing (CORS)";
-      default = [
-        "http://localhost"
-        "http://localhost:5000"
-      ];
-    };
-
-    authenticationRequired = lib.mkOption {
-      type = lib.types.bool;
-      description = "Whether users must authenticate when using the web UI or command-line tool";
-      default = false;
-    };
-
-    signupEnabled = lib.mkOption {
-      type = lib.types.bool;
-      description = "Whether to prevent sign-up of new users via the web UI";
-      default = true;
-    };
-
-    extraConfig = lib.mkOption {
-      description = "These lines go into alertad.conf verbatim.";
-      default = "";
-      type = lib.types.lines;
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings."10-alerta".${cfg.logDir}.d = {
-      user = "alerta";
-      group = "alerta";
-    };
-
-    systemd.services.alerta = {
-      description = "Alerta Monitoring System";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      environment = {
-        ALERTA_SVR_CONF_FILE = alertaConf;
-      };
-      serviceConfig = {
-        ExecStart = "${pkgs.alerta-server}/bin/alertad run --port ${toString cfg.port} --host ${cfg.bind}";
-        User = "alerta";
-        Group = "alerta";
-      };
-    };
-
-    environment.systemPackages = [ pkgs.alerta ];
-
-    users.users.alerta = {
-      uid = config.ids.uids.alerta;
-      description = "Alerta user";
-    };
-
-    users.groups.alerta = {
-      gid = config.ids.gids.alerta;
-    };
-  };
-}
