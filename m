From: "chansuke" <501052+chansuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paseo: init module
Date: Sat, 14 Nov 2026 03:12:24 +0000
Message-ID: <587943.patch.45658031863f@nixpkgs.nixlore.dev>
In-Reply-To: <587943@nixpkgs.nixlore.dev>
References: <587943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587943/commits/45658031863fe04e09e9a4ce6d9d198b8007476f
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/development/paseo.nix  | 179 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/paseo.nix                         |  26 +++
 5 files changed, 209 insertions(+)
 create mode 100644 nixos/modules/services/development/paseo.nix
 create mode 100644 nixos/tests/paseo.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 21bf35c9a761..54ec153ee5c8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -61,6 +61,8 @@
 
 - [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
 
+- [Paseo](https://paseo.sh), a daemon that orchestrates multiple coding agents from desktop and mobile clients. Available as [services.paseo](#opt-services.paseo.enable).
+
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7256df13dcbf..62ddc1319a24 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -650,6 +650,7 @@
   ./services/development/livebook.nix
   ./services/development/lorri.nix
   ./services/development/nixseparatedebuginfod2.nix
+  ./services/development/paseo.nix
   ./services/development/rstudio-server/default.nix
   ./services/development/turborepo-remote-cache.nix
   ./services/development/vsmartcard-vpcd.nix
diff --git a/nixos/modules/services/development/paseo.nix b/nixos/modules/services/development/paseo.nix
new file mode 100644
index 000000000000..5c4ae20c1ab0
--- /dev/null
+++ b/nixos/modules/services/development/paseo.nix
@@ -0,0 +1,179 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.paseo;
+
+  settingsFormat = pkgs.formats.json { };
+  settingsFile = settingsFormat.generate "paseo-config.json" cfg.settings;
+
+  inherit (lib)
+    literalExpression
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+in
+{
+  options.services.paseo = {
+    enable = mkEnableOption "Paseo, a daemon that orchestrates coding agents";
+
+    package = mkPackageOption pkgs "paseo" { };
+
+    user = mkOption {
+      type = types.str;
+      default = "paseo";
+      description = ''
+        User account under which Paseo and the agents it spawns run.
+
+        Agents read and write the repositories they work on as this user,
+        so set it to your own account to let them work in your home directory.
+        The `paseo` user is only created when this option is left at its default.
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "paseo";
+      description = ''
+        Group under which Paseo runs.
+        The `paseo` group is only created when this option is left at its default.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/paseo";
+      description = ''
+        Directory for Paseo state ({env}`PASEO_HOME`), holding agent data,
+        `config.json` and logs.
+      '';
+    };
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = "Address the Paseo daemon binds to.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 6767;
+      description = "Port the Paseo daemon listens on.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to open [](#opt-services.paseo.port) in the firewall.";
+    };
+
+    extraPackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      example = literalExpression "[ pkgs.claude-code pkgs.codex ]";
+      description = ''
+        Packages added to the service's {env}`PATH`, such as the coding agent
+        CLIs Paseo launches and the tools those agents need.
+        `bash`, `git` and `procps` are always included.
+      '';
+    };
+
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = { };
+      example = {
+        daemon = {
+          hostnames = [ ".example.com" ];
+          relay.enabled = false;
+        };
+      };
+      description = ''
+        Configuration written to {file}`config.json` in
+        [](#opt-services.paseo.dataDir) on every service start.
+        See `PersistedConfigSchema` in the
+        [Paseo source](https://github.com/getpaseo/paseo/blob/main/packages/server/src/server/persisted-config.ts)
+        for the available options.
+
+        When this option is set, changes made at runtime through the CLI or
+        the apps are lost on the next restart.
+        The listen address is set by [](#opt-services.paseo.listenAddress)
+        and [](#opt-services.paseo.port), which take precedence over `daemon.listen`.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/paseo.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+        Use it for secrets such as {env}`PASEO_PASSWORD`, which would
+        otherwise be world-readable in the Nix store.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users = mkIf (cfg.user == "paseo") {
+      paseo = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "paseo") { paseo = { }; };
+
+    systemd.tmpfiles.settings.paseo.${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.paseo = {
+      description = "Paseo coding agent daemon";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [
+        pkgs.bash
+        pkgs.git
+        # The terminal worker identifies its own processes with ps.
+        pkgs.procps
+      ]
+      ++ cfg.extraPackages;
+
+      environment = {
+        PASEO_HOME = cfg.dataDir;
+        PASEO_LISTEN = "${cfg.listenAddress}:${toString cfg.port}";
+      };
+
+      preStart = mkIf (cfg.settings != { }) ''
+        install -m 0600 ${settingsFile} ${cfg.dataDir}/config.json
+      '';
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = lib.getExe' cfg.package "paseo-server";
+        Restart = "on-failure";
+        RestartSec = 5;
+        # The daemon forces its own exit 10 seconds after SIGTERM.
+        TimeoutStopSec = 15;
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ chansuke ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a608aeb69934..5817e235c460 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1438,6 +1438,7 @@ in
   paretosecurity = runTest ./paretosecurity.nix;
   parsedmarc = handleTest ./parsedmarc { };
   part-db = runTest ./web-apps/part-db.nix;
+  paseo = runTest ./paseo.nix;
   pass-secret-service = runTest ./pass-secret-service.nix;
   password-option-override-ordering = runTest ./password-option-override-ordering.nix;
   patroni = handleTestOn [ "x86_64-linux" ] ./patroni.nix { };
diff --git a/nixos/tests/paseo.nix b/nixos/tests/paseo.nix
new file mode 100644
index 000000000000..3ba81ca06edd
--- /dev/null
+++ b/nixos/tests/paseo.nix
@@ -0,0 +1,26 @@
+{ lib, ... }:
+{
+  name = "paseo";
+  meta.maintainers = with lib.maintainers; [ chansuke ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.jq ];
+      services.paseo = {
+        enable = true;
+        # The VM has no network access to reach the hosted relay.
+        settings.daemon.relay.enabled = false;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("paseo.service")
+    machine.wait_for_open_port(6767)
+    machine.wait_until_succeeds("journalctl -u paseo.service --grep 'Launched terminal worker'")
+
+    machine.succeed("curl --fail http://127.0.0.1:6767/api/health")
+    machine.succeed("test \"$(stat -c %U /var/lib/paseo/config.json)\" = paseo")
+    machine.succeed("jq -e '.daemon.relay.enabled == false' /var/lib/paseo/config.json")
+  '';
+}
