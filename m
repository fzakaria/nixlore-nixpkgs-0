From: "Jacob Steenblik" <jacob@steenblik.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/pulsarr: initialize NixOS module with configurable port and firewall
Date: Thu, 15 Oct 2026 09:20:39 +0000
Message-ID: <574367.patch.912f7c4d4794@nixpkgs.nixlore.dev>
In-Reply-To: <574367@nixpkgs.nixlore.dev>
References: <574367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574367/commits/912f7c4d47946281ab4f99d86c544f90a68cef88
X-GitHub-Login: jblik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.1-Sol)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/pulsarr.nix       | 154 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pulsarr.nix                       |  68 ++++++++
 pkgs/by-name/pu/pulsarr/package.nix           |   4 +
 6 files changed, 230 insertions(+)
 create mode 100644 nixos/modules/services/misc/pulsarr.nix
 create mode 100644 nixos/tests/pulsarr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ba0ca252488e..e9acc05fd0ed 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [Pulsarr](https://jamcalli.github.io/Pulsarr/), a Plex watchlist tracker for the Arr stack. Available as [services.pulsarr](#opt-services.pulsarr.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03cfc4033540..419e280ea548 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -982,6 +982,7 @@
   ./services/misc/polaris.nix
   ./services/misc/portunus.nix
   ./services/misc/pufferpanel.nix
+  ./services/misc/pulsarr.nix
   ./services/misc/pykms.nix
   ./services/misc/radicle.nix
   ./services/misc/realmd.nix
diff --git a/nixos/modules/services/misc/pulsarr.nix b/nixos/modules/services/misc/pulsarr.nix
new file mode 100644
index 000000000000..553f63b3e286
--- /dev/null
+++ b/nixos/modules/services/misc/pulsarr.nix
@@ -0,0 +1,154 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.pulsarr;
+in
+{
+  options.services.pulsarr = {
+    enable = lib.mkEnableOption "Pulsarr, a Plex watchlist tracker for the Arr stack";
+
+    package = lib.mkPackageOption pkgs "pulsarr" { };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/pulsarr";
+      description = ''
+        Directory containing Pulsarr's configuration, database, and logs.
+        Passed as the upstream `dataDir` environment variable.
+        The directory is created with the configured user and group.
+        An existing `.env` file in this directory is read by Pulsarr.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "pulsarr";
+      description = "User account under which Pulsarr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "pulsarr";
+      description = "Group under which Pulsarr runs.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open the firewall port for the Pulsarr web interface.";
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/pulsarr" ];
+      description = ''
+        Environment files containing secret configuration, such as `dbPassword`.
+        Use Pulsarr's upstream environment variable names, in `name=value` format.
+        These files are read at runtime and override values in `settings`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (
+          lib.types.oneOf [
+            lib.types.str
+            lib.types.bool
+            lib.types.int
+          ]
+        );
+        options.listenPort = lib.mkOption {
+          type = lib.types.port;
+          default = 3003;
+          description = ''
+            Port on which Pulsarr listens. The upstream `port` setting is
+            separate and controls the external port used for webhook URLs.
+          '';
+        };
+      };
+      default = { };
+      example = {
+        listenPort = 3004;
+        baseUrl = "https://pulsarr.example.org";
+        port = 443;
+        cookieSecured = true;
+      };
+      description = ''
+        Pulsarr configuration using the upstream environment variable names.
+        See <https://jamcalli.github.io/Pulsarr/docs/installation/configuration>.
+        Environment variables override web UI settings on restart.
+        Set the state directory with `services.pulsarr.dataDir`.
+
+        These values are stored in the world-readable Nix store.
+        Use `environmentFiles` for secrets.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-pulsarr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.pulsarr = {
+      description = "Pulsarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        if [ ! -e ${lib.escapeShellArg "${cfg.dataDir}/.env"} ]; then
+          install -m 0640 ${cfg.package}/share/pulsarr/.env.example ${lib.escapeShellArg "${cfg.dataDir}/.env"}
+        fi
+      '';
+      environment =
+        lib.mapAttrs (
+          _: value: if lib.isBool value then lib.boolToString value else toString value
+        ) cfg.settings
+        // {
+          dataDir = cfg.dataDir;
+        };
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ cfg.dataDir ];
+      };
+      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.listenPort ];
+
+    users.users = lib.mkIf (cfg.user == "pulsarr") {
+      pulsarr = {
+        inherit (cfg) group;
+        isSystemUser = true;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "pulsarr") {
+      pulsarr = { };
+    };
+  };
+
+  meta = {
+    maintainers = [ lib.maintainers.jblik ];
+    doc = ./pulsarr.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..83bd12c43a7c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1586,6 +1586,7 @@ in
   pt2-clone = runTest ./pt2-clone.nix;
   public-inbox = runTest ./public-inbox.nix;
   pufferpanel = runTest ./pufferpanel.nix;
+  pulsarr = runTest ./pulsarr.nix;
   pulseaudio = discoverTests (import ./pulseaudio.nix);
   pulseaudio-tcp = runTest ./pulseaudio-tcp.nix;
   pumpkin = runTest ./pumpkin.nix;
diff --git a/nixos/tests/pulsarr.nix b/nixos/tests/pulsarr.nix
new file mode 100644
index 000000000000..e1af2970f4c6
--- /dev/null
+++ b/nixos/tests/pulsarr.nix
@@ -0,0 +1,68 @@
+{ lib, ... }:
+{
+  name = "pulsarr";
+  meta.maintainers = [ lib.maintainers.jblik ];
+
+  nodes = {
+    defaults = { pkgs, ... }: {
+      services.pulsarr.enable = true;
+      environment.systemPackages = [ pkgs.sqlite ];
+    };
+
+    configured = {
+      services.pulsarr = {
+        enable = true;
+        dataDir = "/var/lib/pulsarr-custom";
+        user = "media";
+        group = "media";
+        openFirewall = true;
+        settings = {
+          listenPort = 4004;
+          port = 443;
+          basePath = "/unused";
+          cookieSecured = true;
+        };
+        environmentFiles = [ "/etc/pulsarr-environment" ];
+      };
+      users.users.media = {
+        isSystemUser = true;
+        group = "media";
+      };
+      users.groups.media = { };
+      environment.etc."pulsarr-environment".text = "basePath=/watchlist\n";
+    };
+  };
+
+  testScript = ''
+    import json
+    import shlex
+
+    start_all()
+
+    with subtest("default installation migrates the database and serves the UI"):
+      defaults.wait_for_unit("pulsarr.service")
+      defaults.wait_for_open_port(3003)
+      health = json.loads(defaults.succeed("curl --fail http://localhost:3003/health"))
+      assert health["status"] == "healthy"
+      assert health["checks"]["database"] == "ok"
+      defaults.succeed("curl --fail --location -H 'Accept: text/html' http://localhost:3003/ | grep '<html'")
+      defaults.succeed("test -s /var/lib/pulsarr/db/pulsarr.db")
+
+    with subtest("restarting preserves application data and reruns migrations safely"):
+      defaults.succeed("systemctl stop pulsarr.service")
+      defaults.succeed("echo 'basePath=/restarted' >> /var/lib/pulsarr/.env")
+      defaults.succeed("sqlite3 /var/lib/pulsarr/db/pulsarr.db " + shlex.quote("CREATE TABLE nixos_test (value TEXT); INSERT INTO nixos_test VALUES ('persistent');"))
+      defaults.succeed("systemctl start pulsarr.service")
+      defaults.wait_for_open_port(3003)
+      defaults.succeed("curl --fail http://localhost:3003/restarted/health")
+      defaults.succeed("grep -q '^basePath=/restarted$' /var/lib/pulsarr/.env")
+      assert defaults.succeed("sqlite3 /var/lib/pulsarr/db/pulsarr.db 'SELECT value FROM nixos_test'").strip() == "persistent"
+
+    with subtest("upstream settings, runtime environment files, and custom ownership work"):
+      configured.wait_for_unit("pulsarr.service")
+      configured.wait_for_open_port(4004)
+      configured.succeed("curl --fail --location -H 'Accept: text/html' http://localhost:4004/watchlist/ | grep '<html'")
+      assert configured.succeed("stat -c '%U:%G' /var/lib/pulsarr-custom/db/pulsarr.db").strip() == "media:media"
+      defaults.succeed("curl --fail http://configured:4004/watchlist/health")
+  '';
+}
diff --git a/pkgs/by-name/pu/pulsarr/package.nix b/pkgs/by-name/pu/pulsarr/package.nix
index 70d98d3ed7b8..5f3dfd82d494 100644
--- a/pkgs/by-name/pu/pulsarr/package.nix
+++ b/pkgs/by-name/pu/pulsarr/package.nix
@@ -8,6 +8,7 @@
   cctools,
   darwin,
   rcodesign,
+  nixosTests,
 }:
 let
   platforms = {
@@ -60,6 +61,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
+      inherit (nixosTests) pulsarr;
+    };
     sources = lib.mapAttrs (
       system: platform:
       fetchurl {
