From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/yamtrack: init module
Date: Wed, 18 Mar 2026 15:08:36 +0000
Message-ID: <501051.patch.f59dea8718b1@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051/commits/f59dea8718b125776329a362631c9297958b8555
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/yamtrack.nix  | 184 ++++++++++++++++++
 3 files changed, 187 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/yamtrack.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 93116a7f4c20..ef97d9cb498e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -69,6 +69,8 @@
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
 
+- [Yamtrack](https://github.com/FuzzyGrim/Yamtrack), a self hosted media tracker for movies, tv shows, anime, manga, video games, books, comics, and board games. Available as [services.yamtrack](#opt-services.yamtrack.enable).
+
 - [tlsrouter](https://github.com/inetaf/tcpproxy), a TLS proxy that routes
   connections to backends based on the TLS SNI (Server Name Indication) of the
   TLS handshake, is available through
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7256df13dcbf..30b015f4c490 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1905,6 +1905,7 @@
   ./services/web-apps/windmill.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
+  ./services/web-apps/yamtrack.nix
   ./services/web-apps/yopass.nix
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
new file mode 100644
index 000000000000..c5eb5fee42e6
--- /dev/null
+++ b/nixos/modules/services/web-apps/yamtrack.nix
@@ -0,0 +1,184 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.yamtrack;
+
+  inherit (lib) mkOption types mkIf;
+in
+{
+  options.services.yamtrack = {
+    enable = lib.mkEnableOption "Yamtrack";
+    package = lib.mkPackageOption pkgs "yamtrack" { };
+
+    virtualHost = mkOption {
+      type = types.nullOr types.str;
+      description = ''
+        The nginx virtualHost to configure for Yamtrack.
+        For more control set additional options in i.e. `services.nginx.virtualHosts.yamtrack`.
+        By default this is accessible as yamtrack.localhost.
+      '';
+      default = "yamtrack";
+    };
+
+    environment = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf types.str;
+      };
+      description = ''
+        Environment variables passed to Yamtrack.
+        See the [documentation](https://github.com/FuzzyGrim/Yamtrack/wiki/Environment-Variables)
+        for available options.
+      '';
+      default = { };
+      example = {
+        REGISTRATION = "False";
+        ADMIN_ENABLED = "True";
+      };
+    };
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      description = ''
+        File containing environment variables passed to Yamtrack.
+        See the [documentation](https://github.com/FuzzyGrim/Yamtrack/wiki/Environment-Variables)
+        for available options.
+      '';
+      example = "/run/secrets/yamtrack.env";
+      default = null;
+    };
+    port = mkOption {
+      type = types.port;
+      description = "The port the Yamtrack backend runs behind.";
+      default = 8001;
+    };
+    user = mkOption {
+      type = types.str;
+      description = "The user Yamtrack is run as.";
+      default = "yamtrack";
+    };
+    group = mkOption {
+      type = types.str;
+      description = "The group Yamtrack is run as.";
+      default = "yamtrack";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.yamtrack.environment = {
+      DB_FILE = lib.mkDefault "/var/lib/yamtrack/db.sqlite3";
+      PORT = toString cfg.port;
+      REDIS_URL = "unix://${config.services.redis.servers.yamtrack.unixSocket}";
+      CELERY_REDIS_URL = "redis+socket://${config.services.redis.servers.yamtrack.unixSocket}";
+    };
+
+    services.redis.servers.yamtrack = {
+      enable = true;
+    };
+
+    users = {
+      users = mkIf (cfg.user == "yamtrack") {
+        yamtrack = {
+          group = cfg.group;
+          isSystemUser = true;
+        };
+      };
+      groups = mkIf (cfg.group == "yamtrack") {
+        yamtrack = {
+          members = [ cfg.user ];
+        };
+      };
+    };
+
+    services.nginx = mkIf (cfg.virtualHost != null) {
+      enable = true;
+      # https://github.com/FuzzyGrim/Yamtrack/blob/v0.26.3/nginx.conf
+      virtualHosts.${cfg.virtualHost} = {
+        serverName = lib.mkIf (cfg.virtualHost == "yamtrack") (lib.mkDefault "yamtrack.localhost");
+        extraConfig = ''
+          more_set_headers
+              'X-Frame-Options: "SAMEORIGIN" always'
+              'X-Content-Type-Options: "nosniff" always'
+              'Referrer-Policy: "no-referrer-when-downgrade" always';
+        '';
+
+        locations = {
+          "/" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+            recommendedProxySettings = true;
+          };
+          "/static/" = {
+            alias = "${cfg.package.staticFiles}/";
+            extraConfig = ''
+              expires 30d;
+              more_set_headers 'Cache-Control: "public"';
+            '';
+          };
+        };
+      };
+    };
+
+    systemd.targets.yamtrack = {
+      description = "all Yamtrack services";
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services =
+      let
+        commonConfig = {
+          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+          StateDirectory = "yamtrack";
+          StateDirectoryMode = "0700";
+          User = cfg.user;
+          Group = cfg.group;
+          SupplementaryGroups = config.services.redis.servers.yamtrack.group;
+        };
+        serviceDependencies = {
+          requires = [ "yamtrack-migrate.service" ];
+          wantedBy = [ "yamtrack.target" ];
+          partOf = [ "yamtrack.target" ];
+          after = [
+            "network.target"
+            "yamtrack-migrate.service"
+          ];
+        };
+      in
+      {
+        yamtrack-migrate = {
+          environment = cfg.environment;
+          serviceConfig = commonConfig // {
+            Type = "oneshot";
+            ExecStart = lib.getExe' cfg.package "yamtrack-migrate";
+          };
+        };
+
+        yamtrack-main = serviceDependencies // {
+          description = "Yamtrack";
+          environment = cfg.environment;
+          serviceConfig = commonConfig // {
+            ExecStart = lib.getExe' cfg.package "yamtrack";
+          };
+        };
+
+        yamtrack-celery = serviceDependencies // {
+          environment = cfg.environment;
+          serviceConfig = commonConfig // {
+            ExecStart = lib.getExe' cfg.package "yamtrack-celery";
+          };
+        };
+
+        yamtrack-celery-beat = serviceDependencies // {
+          environment = cfg.environment;
+          serviceConfig = commonConfig // {
+            ExecStart = lib.getExe' cfg.package "yamtrack-celery-beat";
+          };
+        };
+      };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ dav-wolff ];
+  };
+}
