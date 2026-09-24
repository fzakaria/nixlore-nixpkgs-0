From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/t3code: init
Date: Thu, 24 Sep 2026 10:32:38 +0000
Message-ID: <566470.patch.b4f9d1f84b31@nixpkgs.nixlore.dev>
In-Reply-To: <566470@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470/commits/b4f9d1f84b313ce622817660a2ae2102813ac3cb
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
Co-authored-by: Aliaksandr Samatyia <41731334+qweered@users.noreply.github.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/t3code.nix    | 99 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/t3code.nix                        | 22 +++++
 pkgs/by-name/t3/t3code/package.nix            |  2 +
 6 files changed, 127 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/t3code.nix
 create mode 100644 nixos/tests/t3code.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..751c90861610 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -71,6 +71,8 @@
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
 
+- [T3 Code](https://t3.codes), a web GUI for coding agents. Available as [services.t3code](#opt-services.t3code.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..162b5aa34556 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1894,6 +1894,7 @@
   ./services/web-apps/stump.nix
   ./services/web-apps/suwayomi-server.nix
   ./services/web-apps/szurubooru.nix
+  ./services/web-apps/t3code.nix
   ./services/web-apps/tabbyapi.nix
   ./services/web-apps/tranquil-pds.nix
   ./services/web-apps/trilium.nix
diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
new file mode 100644
index 000000000000..39ec79ded545
--- /dev/null
+++ b/nixos/modules/services/web-apps/t3code.nix
@@ -0,0 +1,99 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.t3code;
+in
+{
+  options.services.t3code = {
+    enable = lib.mkEnableOption "T3 Code, a web GUI for coding agents";
+
+    package = lib.mkPackageOption pkgs "t3code" {
+      example = "pkgs.t3code.override { enableClaude = true; }";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "t3code";
+      example = "alice";
+      description = ''
+        User to run T3 Code as. The agents it launches act with this user's
+        permissions, repositories and provider credentials. T3 Code stores its
+        state in {file}`~/.t3` of this user. The `t3code` user is created when
+        this is left at the default.
+
+        {option}`services.t3code.package` is installed for this user. Pair a
+        client by running {command}`t3 auth pairing create` as this user.
+      '';
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        Host or interface to bind to. Anyone who reaches a non-loopback address
+        can drive agents with the permissions of {option}`services.t3code.user`,
+        so restrict it to trusted networks.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3773;
+      description = "Port for the HTTP/WebSocket server.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open {option}`services.t3code.port` in the firewall.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # A user unit, as upstream installs it, so agents get their own scopes in the user's systemd manager.
+    systemd.user.services.t3code = {
+      description = "T3 Code server";
+      wantedBy = [ "default.target" ];
+      startLimitIntervalSec = 300;
+      startLimitBurst = 5;
+      unitConfig.ConditionUser = cfg.user;
+
+      serviceConfig = {
+        WorkingDirectory = "~";
+        ExecStart = "${lib.getExe' cfg.package "t3"} serve --host ${utils.escapeSystemdExecArg cfg.host} --port ${toString cfg.port}";
+        KillMode = "mixed";
+        OOMPolicy = "continue";
+        # Keep the server responsive when agent scopes compete for CPU or disk.
+        CPUWeight = 1000;
+        IOWeight = 1000;
+        Restart = "always";
+        RestartSec = 5;
+      };
+    };
+
+    users.users.${cfg.user} = lib.mkMerge [
+      {
+        linger = true;
+        packages = [ cfg.package ];
+      }
+      (lib.mkIf (cfg.user == "t3code") {
+        isNormalUser = true;
+        description = "T3 Code user";
+      })
+    ];
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    iamanaws
+    jakob1379
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 665615ca3806..092ed5c84a54 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1884,6 +1884,7 @@ in
   systemd-varlink = runTest ./systemd-varlink.nix;
   systemtap = handleTest ./systemtap.nix { };
   szurubooru = handleTest ./szurubooru.nix { };
+  t3code = runTest ./t3code.nix;
   taler = handleTest ./taler { };
   tandoor-recipes = runTest ./tandoor-recipes.nix;
   tandoor-recipes-media = runTest ./tandoor-recipes-media.nix;
diff --git a/nixos/tests/t3code.nix b/nixos/tests/t3code.nix
new file mode 100644
index 000000000000..e338a779f2dc
--- /dev/null
+++ b/nixos/tests/t3code.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  name = "t3code";
+
+  nodes.machine.services.t3code.enable = true;
+
+  testScript = ''
+    machine.wait_for_unit("user@1000.service")
+    machine.wait_for_unit("t3code.service", "t3code")
+    machine.wait_until_succeeds("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'T3 Code server is ready'")
+    machine.succeed("curl --fail -s --max-time 10 http://127.0.0.1:3773/ | grep -i '<html'")
+    machine.succeed("su - t3code -c 't3 auth pairing create --json' | grep credential")
+    machine.succeed("su - t3code -c 'mkdir project && t3 project add project && t3 thread start --provider codex --model gpt-6-astra project hello'")
+    machine.wait_until_succeeds("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'Agent scopes are on'")
+    machine.wait_until_succeeds("grep -l 't3code-codex-.*\\.scope' /proc/$(pgrep -u t3code -f 'codex app-server' | head -1)/cgroup")
+  '';
+
+  meta.maintainers = with lib.maintainers; [
+    iamanaws
+    jakob1379
+  ];
+}
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..329a167eb441 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -4,6 +4,7 @@
   cloudflared,
   symlinkJoin,
   makeBinaryWrapper,
+  nixosTests,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -99,6 +100,7 @@ symlinkJoin {
   passthru = {
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
+    tests.nixos = nixosTests.t3code;
   }
   // t3code-unwrapped.passthru;
 
