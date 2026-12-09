From: "Antoine Pietri" <antoine.pietri1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/antigravity-hub: init
Date: Wed, 09 Dec 2026 00:14:13 +0000
Message-ID: <599644.patch.cfdc0d504560@nixpkgs.nixlore.dev>
In-Reply-To: <599644@nixpkgs.nixlore.dev>
References: <599644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599644/commits/cfdc0d504560be669a9163af7d2973281d91bba4
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/development/antigravity-hub.md   |  81 +++++++
 .../services/development/antigravity-hub.nix  | 212 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/antigravity-hub.nix               |  23 ++
 pkgs/by-name/an/antigravity-cli/package.nix   |   4 +
 7 files changed, 324 insertions(+)
 create mode 100644 nixos/modules/services/development/antigravity-hub.md
 create mode 100644 nixos/modules/services/development/antigravity-hub.nix
 create mode 100644 nixos/tests/antigravity-hub.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..b276c0af1d3f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Antigravity](https://antigravity.google) Hub, a headless web hub for Antigravity coding agents powered by `pkgs.antigravity-cli`. Available as [services.antigravity-hub](#opt-services.antigravity-hub.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..17d4e0e2c8b5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -643,6 +643,7 @@
   ./services/desktops/tumbler.nix
   ./services/desktops/wlock.nix
   ./services/desktops/zeitgeist.nix
+  ./services/development/antigravity-hub.nix
   ./services/development/athens.nix
   ./services/development/blackfire.nix
   ./services/development/bloop.nix
diff --git a/nixos/modules/services/development/antigravity-hub.md b/nixos/modules/services/development/antigravity-hub.md
new file mode 100644
index 000000000000..95f1be640c10
--- /dev/null
+++ b/nixos/modules/services/development/antigravity-hub.md
@@ -0,0 +1,81 @@
+# Antigravity Hub {#module-services-antigravity-hub}
+
+[Antigravity](https://antigravity.google) Hub is a web-based interface for
+managing autonomous coding agents. This module runs the headless hub server
+provided by `pkgs.antigravity-cli` (`agy --hub`).
+
+## Basic Usage {#module-services-antigravity-hub-basic-usage}
+
+Enable the service in your NixOS configuration:
+
+```nix
+{ pkgs, ... }:
+
+{
+  nixpkgs.config.allowUnfree = true;
+
+  services.antigravity-hub = {
+    enable = true;
+    extraPackages = with pkgs; [
+      git
+      ripgrep
+    ];
+  };
+}
+```
+
+By default, the service listens on `127.0.0.1:5387` and runs under a dedicated
+`antigravity-hub` system user with state stored in `/var/lib/antigravity-hub`.
+It generates a random `ANTIGRAVITY_SERVER_CSRF_TOKEN` on startup so you can
+open `http://localhost:5387/` directly in your browser without looking up a
+token in the logs.
+
+::: {.warning}
+Because `ANTIGRAVITY_SERVER_CSRF_TOKEN` is injected into `GET /`, any local
+user on the machine (or anyone who can reach the service through an
+unauthenticated reverse proxy) can access the hub and run commands as
+{option}`services.antigravity-hub.user`. Do not configure the service to run as
+a privileged or personal user on untrusted multi-user machines, and always
+require authentication on any reverse proxy in front of it.
+:::
+
+## Authentication and User Account {#module-services-antigravity-hub-auth}
+
+To run under a specific user:
+
+```nix
+{
+  services.antigravity-hub = {
+    enable = true;
+    user = "alice";
+    workingDirectory = "/home/alice/projects";
+  };
+}
+```
+
+Alternatively, when running under the default `antigravity-hub` system user,
+supply API keys or gateway credentials via
+{option}`services.antigravity-hub.environmentFile` rather than
+{option}`services.antigravity-hub.environment` so secrets are not written to
+the world-readable Nix store.
+
+::: {.note}
+Antigravity Hub binds to `127.0.0.1` only. To access it remotely, place a local
+reverse proxy (such as nginx or Caddy) or private mesh tunnel (such as
+Tailscale Serve) in front of it.
+:::
+
+## Hardening {#module-services-antigravity-hub-hardening}
+
+The service sets `NoNewPrivileges = true` by default, which prevents child
+processes from using setuid wrappers in `/run/wrappers/bin` (such as `sudo` or
+`newuidmap`). If your workflow requires setuid wrappers, override it in your
+configuration:
+
+```nix
+{ lib, ... }:
+
+{
+  systemd.services.antigravity-hub.serviceConfig.NoNewPrivileges = lib.mkForce false;
+}
+```
diff --git a/nixos/modules/services/development/antigravity-hub.nix b/nixos/modules/services/development/antigravity-hub.nix
new file mode 100644
index 000000000000..10e86c30784c
--- /dev/null
+++ b/nixos/modules/services/development/antigravity-hub.nix
@@ -0,0 +1,212 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.antigravity-hub;
+  defaultUser = "antigravity-hub";
+  defaultGroup = defaultUser;
+  defaultStateDir = "/var/lib/antigravity-hub";
+  jsonFormat = pkgs.formats.json { };
+  settingsFile = jsonFormat.generate "antigravity-hub-settings.json" cfg.settings;
+in
+{
+  options.services.antigravity-hub = {
+    enable = lib.mkEnableOption "Antigravity Hub";
+
+    package = lib.mkPackageOption pkgs "antigravity-cli" {
+      extraDescription = ''
+        Note that this defaults to `pkgs.antigravity-cli` (which provides the
+        headless `--hub` mode), not the `pkgs.antigravity-hub` desktop
+        application.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5387;
+      description = ''
+        TCP port on which the Antigravity Hub listens on `127.0.0.1`.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      example = "alice";
+      description = ''
+        User account under which Antigravity Hub runs.
+        By default, a system user named `${defaultUser}` is created.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default =
+        if cfg.user == defaultUser then
+          defaultGroup
+        else
+          config.users.users.${cfg.user}.group or defaultGroup;
+      defaultText = lib.literalMD ''
+        `${defaultGroup}` when using the default user, otherwise the primary
+        group of {option}`services.antigravity-hub.user`.
+      '';
+      example = "users";
+      description = ''
+        Group under which Antigravity Hub runs.
+        By default, a system group named `${defaultGroup}` is created when
+        using the default user.
+      '';
+    };
+
+    workingDirectory = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "/home/alice/projects";
+      description = ''
+        Working directory for the Antigravity Hub process.
+        Defaults to `${defaultStateDir}` when using the default user.
+      '';
+    };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.git pkgs.nodejs pkgs.ripgrep ]";
+      description = ''
+        Additional packages to add to the Antigravity Hub service {env}`PATH`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = jsonFormat.type;
+      default = { };
+      example = {
+        modelProvider = "gemini";
+      };
+      description = ''
+        Session settings passed to `agy` via `--settings` (never saved back to
+        disk).
+      '';
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        GOOGLE_GEMINI_BASE_URL = "https://proxy.example.com";
+      };
+      description = ''
+        Additional environment variables to pass to the Antigravity Hub
+        process. Do not put secrets here; use
+        {option}`services.antigravity-hub.environmentFile` instead.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/antigravity-hub.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)` for secrets
+        such as {env}`GEMINI_API_KEY` or gateway credentials.
+      '';
+    };
+
+    extraFlags = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--sandbox" ];
+      description = "Extra command-line flags passed to `agy`.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.${defaultUser} = lib.mkIf (cfg.user == defaultUser) {
+      isSystemUser = true;
+      group = cfg.group;
+      home = defaultStateDir;
+      description = "Antigravity Hub service user";
+    };
+
+    users.groups.${defaultGroup} = lib.mkIf (cfg.group == defaultGroup) { };
+
+    systemd.services.antigravity-hub = {
+      description = "Antigravity Hub";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      path =
+        [ pkgs.bash ]
+        ++ cfg.extraPackages
+        ++ [
+          "/run/wrappers"
+          "/run/current-system/sw"
+        ]
+        ++ lib.optional (cfg.user != defaultUser) "/etc/profiles/per-user/${cfg.user}";
+
+      environment = {
+        AGY_ENABLE_HUB = "1";
+        AGY_CLI_DISABLE_AUTO_UPDATE = "1";
+      }
+      // cfg.environment;
+
+      script = ''
+        if [ -z "''${ANTIGRAVITY_SERVER_CSRF_TOKEN:-}" ]; then
+          export ANTIGRAVITY_SERVER_CSRF_TOKEN="$(cat /proc/sys/kernel/random/uuid)"
+        fi
+        exec ${
+          lib.escapeShellArgs (
+            [
+              (lib.getExe cfg.package)
+              "--hub"
+              "--hub-port"
+              (toString cfg.port)
+            ]
+            ++ lib.optionals (cfg.settings != { }) [
+              "--settings"
+              "${settingsFile}"
+            ]
+            ++ cfg.extraFlags
+          )
+        }
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = lib.mkIf (cfg.user == defaultUser) "antigravity-hub";
+        StateDirectoryMode = lib.mkIf (cfg.user == defaultUser) "0700";
+        WorkingDirectory = lib.mkIf (cfg.workingDirectory != null || cfg.user == defaultUser) (
+          if cfg.workingDirectory != null then cfg.workingDirectory else defaultStateDir
+        );
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        # Hardening (conservative so coding agent toolchains and sandboxes still work)
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictRealtime = true;
+      };
+    };
+  };
+
+  meta = {
+    doc = ./antigravity-hub.md;
+    maintainers = with lib.maintainers; [ seirl ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..f7cc0623f0c8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -286,6 +286,7 @@ in
   angie-api = runTest ./angie-api.nix;
   angrr = runTest ./angrr.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
+  antigravity-hub = runTest ./antigravity-hub.nix;
   anubis = runTest ./anubis.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
   apcupsd = runTest ./apcupsd.nix;
diff --git a/nixos/tests/antigravity-hub.nix b/nixos/tests/antigravity-hub.nix
new file mode 100644
index 000000000000..f1e061d50b89
--- /dev/null
+++ b/nixos/tests/antigravity-hub.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+{
+  name = "antigravity-hub";
+
+  meta.maintainers = with lib.maintainers; [ seirl ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.antigravity-hub = {
+        enable = true;
+        extraPackages = [ pkgs.git ];
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("antigravity-hub.service")
+    machine.wait_for_open_port(5387)
+    machine.succeed("curl -sf http://127.0.0.1:5387/ | grep -q '\"csrfToken\":\"[^\"]'")
+  '';
+}
diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 423fdadcb10f..44f4be3f4cc4 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   autoPatchelfHook,
   versionCheckHook,
+  nixosTests,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -41,6 +42,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     sources = lib.importJSON ./sources.json;
     updateScript = ./update.sh;
+    tests = {
+      inherit (nixosTests) antigravity-hub;
+    };
   };
 
   meta = {
