From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pronounscc: init
Date: Sun, 06 Sep 2026 05:58:37 +0000
Message-ID: <560434.patch.34d7aadae4a4@nixpkgs.nixlore.dev>
In-Reply-To: <560434@nixpkgs.nixlore.dev>
References: <560434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560434/commits/34d7aadae4a41cb4a37c90eb9e466a694034a048
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/pronounscc.nix  | 183 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pronounscc.nix                    |  52 +++++
 5 files changed, 239 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/pronounscc.nix
 create mode 100644 nixos/tests/pronounscc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 284de5d3e13c..dd7f6a3d28bc 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -96,6 +96,8 @@
 
 - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
 
+- [pronouns.cc](https://pronouns.cc/), a website for sharing names and pronouns. Available as [services.pronounscc](#opt-services.pronounscc.enable).
+
 - [Zapret2](https://github.com/bol-van/zapret2), an extensible DPI bypass program. Available as [services.zapret2](#opt-services.zapret2.enable).
 
 - [Solaar](https://github.com/pwr-Solaar/Solaar), a program to control logitech devices.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df184e2caec5..007289f86385 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1841,6 +1841,7 @@
   ./services/web-apps/pretalx.nix
   ./services/web-apps/pretix.nix
   ./services/web-apps/privatebin.nix
+  ./services/web-apps/pronounscc.nix
   ./services/web-apps/readeck.nix
   ./services/web-apps/remark42.nix
   ./services/web-apps/reposilite.nix
diff --git a/nixos/modules/services/web-apps/pronounscc.nix b/nixos/modules/services/web-apps/pronounscc.nix
new file mode 100644
index 000000000000..71a7b0e56e0e
--- /dev/null
+++ b/nixos/modules/services/web-apps/pronounscc.nix
@@ -0,0 +1,183 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.pronounscc;
+
+  environment = lib.mapAttrs (
+    _: value: if lib.isBool value then lib.boolToString value else toString value
+  ) cfg.settings;
+
+  dependencies = [
+    "postgresql.service"
+    "redis.service"
+  ];
+
+  serviceConfig = {
+    DynamicUser = true;
+    CapabilityBoundingSet = "";
+    NoNewPrivileges = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    ProtectHome = true;
+    ProtectSystem = "strict";
+    RestartSec = 2;
+  };
+
+  backendServiceConfig = serviceConfig // {
+    EnvironmentFile = cfg.environmentFiles;
+  };
+in
+{
+  options.services.pronounscc = {
+    enable = lib.mkEnableOption "pronouns.cc";
+
+    package = lib.mkPackageOption pkgs "pronounscc" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (oneOf [
+            bool
+            int
+            str
+          ]);
+
+        options = {
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 8080;
+            description = "Port on which the API listens.";
+          };
+
+          EXPORTER_PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 9090;
+            description = "Port on which the data exporter listens.";
+          };
+        };
+      };
+      default = { };
+      example = {
+        BASE_URL = "https://pronouns.example.com";
+        DATABASE_URL = "postgresql:///pronounscc?host=/run/postgresql";
+        REDIS = "127.0.0.1:6379";
+        MINIO_ENDPOINT = "s3.example.com";
+        MINIO_BUCKET = "pronounscc";
+      };
+      description = ''
+        Environment variables for pronouns.cc. See
+        <https://codeberg.org/pronounscc/pronouns.cc/src/branch/main/docs/self-hosting.md#backend-keys>.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/pronounscc" ];
+      description = "Files containing environment variables, including secrets.";
+    };
+
+    enableFrontend = lib.mkEnableOption "the pronouns.cc frontend" // {
+      default = true;
+    };
+
+    frontendPort = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "Port on which the frontend listens.";
+    };
+
+    enableExporter = lib.mkEnableOption "the pronouns.cc data exporter" // {
+      default = true;
+    };
+
+    enableDatabaseCleaning = lib.mkEnableOption "daily pronouns.cc database cleaning" // {
+      default = true;
+    };
+
+    openFirewall = lib.mkEnableOption "opening the configured TCP ports";
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall (
+      [ cfg.settings.PORT ]
+      ++ lib.optional cfg.enableFrontend cfg.frontendPort
+      ++ lib.optional cfg.enableExporter cfg.settings.EXPORTER_PORT
+    );
+
+    systemd.services = {
+      pronounscc = {
+        description = "pronouns.cc API";
+        after = [ "network-online.target" ] ++ dependencies;
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+        inherit environment;
+
+        serviceConfig = backendServiceConfig // {
+          ExecStartPre = "${lib.getExe cfg.package} database migrate";
+          ExecStart = "${lib.getExe cfg.package} web";
+          Restart = "on-failure";
+        };
+      };
+
+      pronounscc-frontend = lib.mkIf cfg.enableFrontend {
+        description = "pronouns.cc frontend";
+        after = [ "pronounscc.service" ];
+        requires = [ "pronounscc.service" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = {
+          PORT = toString cfg.frontendPort;
+          PRONOUNSCC_INTERNAL_API_URL = "http://127.0.0.1:${toString cfg.settings.PORT}";
+        };
+
+        serviceConfig = serviceConfig // {
+          ExecStart = lib.getExe' cfg.package "pronounscc-frontend";
+          WorkingDirectory = "${cfg.package}/share/pronounscc/frontend";
+          Restart = "on-failure";
+        };
+      };
+
+      pronounscc-exporter = lib.mkIf cfg.enableExporter {
+        description = "pronouns.cc data exporter";
+        after = [ "network-online.target" ] ++ dependencies;
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+        inherit environment;
+
+        serviceConfig = backendServiceConfig // {
+          ExecStart = "${lib.getExe cfg.package} exporter";
+          Restart = "on-failure";
+        };
+      };
+
+      pronounscc-clean = lib.mkIf cfg.enableDatabaseCleaning {
+        description = "Clean the pronouns.cc database";
+        after = [ "network-online.target" ] ++ dependencies;
+        wants = [ "network-online.target" ];
+        inherit environment;
+
+        serviceConfig = backendServiceConfig // {
+          Type = "oneshot";
+          ExecStart = "${lib.getExe cfg.package} database clean";
+        };
+      };
+    };
+
+    systemd.timers.pronounscc-clean = lib.mkIf cfg.enableDatabaseCleaning {
+      description = "Daily pronouns.cc database cleaning";
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnCalendar = "daily";
+        Persistent = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..3da837ec8775 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1579,6 +1579,7 @@ in
   prometheus-exporters = import ./prometheus-exporters.nix {
     inherit lib runTest;
   };
+  pronounscc = runTest ./pronounscc.nix;
   prosody = runTest ./xmpp/prosody.nix;
   prosody-mysql = handleTest ./xmpp/prosody-mysql.nix { };
   prowlarr = runTest ./prowlarr.nix;
diff --git a/nixos/tests/pronounscc.nix b/nixos/tests/pronounscc.nix
new file mode 100644
index 000000000000..112913a0e240
--- /dev/null
+++ b/nixos/tests/pronounscc.nix
@@ -0,0 +1,52 @@
+{ lib, ... }:
+{
+  name = "pronounscc";
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+
+  nodes.machine = {
+    services.pronounscc = {
+      enable = true;
+      settings = {
+        HMAC_KEY = "dGVzdA==";
+        DATABASE_URL = "postgresql://pronounscc@127.0.0.1/pronounscc?sslmode=disable";
+        REDIS = "127.0.0.1:6379";
+        BASE_URL = "http://localhost:3000";
+        MINIO_ENDPOINT = "example.com";
+        MINIO_BUCKET = "test";
+      };
+    };
+
+    services.postgresql = {
+      enable = true;
+      authentication = lib.mkOverride 10 ''
+        local all all trust
+        host all all 127.0.0.1/32 trust
+        host all all ::1/128 trust
+      '';
+      ensureDatabases = [ "pronounscc" ];
+      ensureUsers = [
+        {
+          name = "pronounscc";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.redis.servers."".enable = true;
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("pronounscc.service")
+    machine.wait_for_unit("pronounscc-frontend.service")
+    machine.wait_for_unit("pronounscc-exporter.service")
+    machine.wait_for_unit("pronounscc-clean.timer")
+    machine.wait_for_open_port(8080)
+    machine.wait_for_open_port(3000)
+    machine.wait_for_open_port(9090)
+
+    machine.succeed("curl --fail --silent http://127.0.0.1:8080/v1/meta | grep -q git_commit")
+    machine.succeed("curl --fail --silent http://127.0.0.1:3000/ | grep -qi '<html'")
+  '';
+}
