From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opengist: init module
Date: Sat, 26 Jul 2025 19:46:48 +0000
Message-ID: <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
In-Reply-To: <428674@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674/commits/5973dd62eb11fa0cd5b2aec71f0c4a6ce3d902a0
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/development/opengist.nix | 184 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/opengist.nix                      |  33 ++++
 pkgs/by-name/op/opengist/package.nix          |   4 +
 6 files changed, 225 insertions(+)
 create mode 100644 nixos/modules/services/development/opengist.nix
 create mode 100644 nixos/tests/opengist.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ae98d9123d5e..e4c69d946b25 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -82,6 +82,8 @@
 
 - [Pangolin](https://github.com/fosrl/pangolin), a tunneled reverse proxy server with access control. Available as [services.pangolin](#opt-services.pangolin.enable).
 
+- [Opengist](https://opengist.io/), a self-hosted pastebin powered by Git. Available as [services.opengist](#opt-services.opengist.enable).
+
 - [postfix-tlspol](https://github.com/Zuplu/postfix-tlspol), MTA-STS and DANE resolver and TLS policy server for Postfix. Available as [services.postfix-tlspol](#opt-services.postfix-tlspol.enable).
 
 - [crowdsec](https://www.crowdsec.net/), a free, open-source and collaborative IPS. Available as [services.crowdsec](#opt-services.crowdsec.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a8ebddbd019d..6837321cca22 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -597,6 +597,7 @@
   ./services/development/lorri.nix
   ./services/development/nixseparatedebuginfod2.nix
   ./services/development/nixseparatedebuginfod.nix
+  ./services/development/opengist.nix
   ./services/development/rstudio-server/default.nix
   ./services/development/vsmartcard-vpcd.nix
   ./services/development/zammad.nix
diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
new file mode 100644
index 000000000000..0dc775a4ebd8
--- /dev/null
+++ b/nixos/modules/services/development/opengist.nix
@@ -0,0 +1,184 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.opengist;
+
+  settingsFormat = pkgs.formats.json { };
+  configurationFile = settingsFormat.generate "opengist_settings.json" cfg.settings;
+in
+{
+
+  options = {
+
+    services.opengist = {
+      enable = lib.mkEnableOption "Opengist";
+
+      package = lib.mkPackageOption pkgs "opengist" { };
+
+      environmentFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        description = ''
+          Environment file as defined in {manpage}`systemd.exec(5)`.
+
+          This is used to provide secrets to Opengist.
+
+          For available and default option values reference the
+          [Opengist configuration cheat sheet](https://opengist.io/docs/configuration/cheat-sheet.html).
+
+          Example file contents:
+
+          ```
+          OG_SECRET_KEY=AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
+          OG_OIDC_SECRET=AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
+          ```
+        '';
+        example = [ "/run/secrets/opengist.env" ];
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            log-level = lib.mkOption {
+              default = "warn";
+              description = "Logging level.";
+              type = lib.types.enum [
+                "debug"
+                "info"
+                "warn"
+                "error"
+                "fatal"
+              ];
+              example = "debug";
+            };
+            log-output = lib.mkOption {
+              default = "stdout";
+              description = "Logging output format.";
+              type = lib.types.str;
+              example = "file";
+            };
+            opengist-home = lib.mkOption {
+              default = "/var/lib/opengist";
+              description = "Path to the directory where Opengist stores its data.";
+              type = lib.types.path;
+            };
+            external-url = lib.mkOption {
+              default = null;
+              description = "Public URL to access to Opengist.";
+              type = lib.types.nullOr lib.types.str;
+              example = "opengist.example.com";
+            };
+            "http.git-enabled" = lib.mkEnableOption "git operations (clone, pull, push) via HTTP";
+            "http.host" = lib.mkOption {
+              default = "127.0.0.1";
+              description = "The host on which the HTTP server should bind.";
+              type = lib.types.str;
+              example = "0.0.0.0";
+            };
+            "http.port" = lib.mkOption {
+              default = 6157;
+              description = "The port on which the HTTP server should listen.";
+              type = lib.types.port;
+            };
+            "ssh.git-enabled" = lib.mkEnableOption "git operations (clone, pull, push) via SSH";
+            "ssh.host" = lib.mkOption {
+              default = "127.0.0.1";
+              description = "The host on which the SSH server should bind.";
+              type = lib.types.str;
+              example = "0.0.0.0";
+            };
+            "ssh.port" = lib.mkOption {
+              default = 2222;
+              description = "The port on which the SSH server should listen.";
+              type = lib.types.port;
+            };
+          };
+        };
+        default = { };
+        description = ''
+          Extra configuration options to append or override.
+          For available and default option values reference the
+          [Opengist configuration cheat sheet](https://opengist.io/docs/configuration/cheat-sheet.html).
+
+          Do not use this for secrets, values here will be world-readable in the
+          nix store.
+          Use {option}`services.opengist.environmentFiles` for secrets.
+        '';
+      };
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services.opengist = {
+      description = "Opengist server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        pkgs.git
+      ]
+      ++ lib.optionals cfg.settings."ssh.git-enabled" [
+        pkgs.openssh
+      ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} --config ${configurationFile}";
+        Restart = "on-failure";
+        RestartSec = 300;
+        EnvironmentFile = cfg.environmentFiles;
+
+        # hardening
+        DynamicUser = true;
+        DevicePolicy = "closed";
+        CapabilityBoundingSet = "";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        DeviceAllow = "";
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        BindPaths = [ ];
+        StateDirectory = "opengist";
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        ProtectProc = "invisible";
+        ProtectHostname = true;
+        UMask = "0077";
+        ProcSubset = "pid";
+      };
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ newam ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d4270fc0ff31..fd4483ba6c01 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1110,6 +1110,7 @@ in
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
+  opengist = runTest ./opengist.nix;
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
diff --git a/nixos/tests/opengist.nix b/nixos/tests/opengist.nix
new file mode 100644
index 000000000000..01e40c9c9009
--- /dev/null
+++ b/nixos/tests/opengist.nix
@@ -0,0 +1,33 @@
+{ lib, ... }:
+
+let
+  opengistPort = 16517;
+in
+{
+  name = "opengist";
+  meta = with lib.maintainers; {
+    maintainers = [ newam ];
+  };
+
+  nodes = {
+    machine =
+      { ... }:
+      {
+        services.opengist = {
+          enable = true;
+          settings = {
+            "http.port" = opengistPort;
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("opengist.service")
+    machine.wait_for_open_port(${toString opengistPort})
+
+    machine.succeed("curl --fail http://127.0.0.1:${toString opengistPort}")
+  '';
+}
diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 8d1a973d20cf..e07f51daf646 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -8,6 +8,7 @@
   jq,
   git,
   writableTmpDirAsHomeHook,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -76,6 +77,9 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs) frontend;
+    tests = {
+      inherit (nixosTests) opengist;
+    };
     updateScript = ./update.sh;
   };
 
