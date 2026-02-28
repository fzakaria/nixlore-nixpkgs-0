From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/module: init rsshub
Date: Sat, 28 Feb 2026 16:59:26 +0000
Message-ID: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
In-Reply-To: <495256@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256/commits/74b66f785b29076740c822afafcab99fa33768f7
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/rsshub.nix    | 138 ++++++++++++++++++
 3 files changed, 141 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/rsshub.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 5f056851c8dc..cc4ea223552e 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -100,6 +100,8 @@
 
 - [turborepo-remote-cache](https://ducktors.github.io/turborepo-remote-cache/), an open-source implementation of the [Turborepo custom remote cache server](https://turbo.build/repo/docs/core-concepts/remote-caching#self-hosting). Available as [services.turborepo-remote-cache](options.html#opt-services.turborepo-remote-cache).
 
+- [RSSHub](https://github.com/DIYgod/RSSHub), a service to convert many sources into rss. Available as `services.rsshub`.
+
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 10d04094dd74..635a67a2decd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1755,6 +1755,7 @@
   ./services/web-apps/reposilite.nix
   ./services/web-apps/rimgo.nix
   ./services/web-apps/rss-bridge.nix
+  ./services/web-apps/rsshub.nix
   ./services/web-apps/rutorrent.nix
   ./services/web-apps/screego.nix
   ./services/web-apps/selfoss.nix
diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
new file mode 100644
index 000000000000..912a6d36c1d3
--- /dev/null
+++ b/nixos/modules/services/web-apps/rsshub.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.rsshub;
+in
+{
+  options.services.rsshub = {
+    enable = lib.mkEnableOption "RSSHub service";
+
+    package = lib.mkPackageOption pkgs "rsshub" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the specified port.";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.str;
+        options = {
+          LISTEN_INADDR_ANY = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Listen to any address";
+            apply = x: if x then "1" else "0";
+          };
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 1200;
+            description = "Listen on port.";
+            apply = toString;
+          };
+          NO_LOGFILES = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Print logs into stderr.";
+            apply = x: if x then "1" else "0";
+          };
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          REQUEST_TIMEOUT = "3000";
+          REQUEST_RETRY = "10";
+          PUPPETEER_EXECUTABLE_PATH = lib.getExe pkgs.chromium";
+        }
+      '';
+      description = ''
+        Environment variables for RSSHub.
+        See <https://docs.rsshub.app/deploy/config> for available options.
+      '';
+    };
+
+    secretFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = lib.literalExpression ''
+        [ config.sops.secrets.rsshub.path ]
+      '';
+      description = ''
+        Environment variables stored in files for secrets.
+        See <https://docs.rsshub.app/deploy/config> for available options.
+      '';
+    };
+
+    redis = {
+      enable = lib.mkEnableOption "Redis for RSSHub";
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Create and use a local Redis instance. Sets `services.redis.servers.rsshub`.";
+      };
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "localhost";
+        description = "The Redis host.";
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 6379;
+        description = "The Redis port.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.redis.servers.rsshub = lib.mkIf (cfg.redis.enable && cfg.redis.createLocally) {
+      enable = true;
+      port = cfg.redis.port;
+    };
+
+    services.rsshub.settings = lib.mkIf cfg.redis.enable {
+      CACHE_TYPE = "redis";
+      REDIS_URL = "redis://${cfg.redis.host}:${toString cfg.redis.port}";
+    };
+
+    systemd.services.rsshub = {
+      description = "RSSHub - Everything is RSSible";
+      wantedBy = [ "multi-user.target" ];
+      after = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
+      requires = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
+
+      environment = cfg.settings;
+
+      serviceConfig = {
+        Type = "simple";
+        User = "rsshub";
+        Group = "rsshub";
+        DynamicUser = true;
+        StateDirectory = "rsshub";
+        EnvironmentFile = cfg.secretFiles;
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        RestartSec = "10s";
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ (lib.toInt cfg.settings.PORT) ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ vonfry ];
+}
