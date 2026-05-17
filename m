From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bifrost: init
Date: Sun, 17 May 2026 12:15:48 +0000
Message-ID: <521236.patch.2ee9483b47fd@nixpkgs.nixlore.dev>
In-Reply-To: <521236@nixpkgs.nixlore.dev>
References: <521236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236/commits/2ee9483b47fd2af9c4349c308bedfd17856afcfd
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/module-list.nix           |   1 +
 nixos/modules/services/misc/bifrost.nix | 230 ++++++++++++++++++++++++
 nixos/tests/all-tests.nix               |   1 +
 nixos/tests/bifrost.nix                 |  48 +++++
 pkgs/by-name/bi/bifrost/package.nix     |   2 +
 5 files changed, 282 insertions(+)
 create mode 100644 nixos/modules/services/misc/bifrost.nix
 create mode 100644 nixos/tests/bifrost.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e1ca580157d0..f73c4a52c1d8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -875,6 +875,7 @@
   ./services/misc/beanstalkd.nix
   ./services/misc/bees.nix
   ./services/misc/bepasty.nix
+  ./services/misc/bifrost.nix
   ./services/misc/blenderfarm.nix
   ./services/misc/calibre-server.nix
   ./services/misc/canto-daemon.nix
diff --git a/nixos/modules/services/misc/bifrost.nix b/nixos/modules/services/misc/bifrost.nix
new file mode 100644
index 000000000000..be7f783b7cf8
--- /dev/null
+++ b/nixos/modules/services/misc/bifrost.nix
@@ -0,0 +1,230 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+
+  cfg = config.services.bifrost;
+  settingsFormat = pkgs.formats.json { };
+in
+{
+  options.services.bifrost = {
+    enable = lib.mkEnableOption "Bifrost, a high-performance LLM gateway with native MCP support";
+
+    package = lib.mkPackageOption pkgs "bifrost" { };
+
+    stateDir = lib.mkOption {
+      type = types.path;
+      default = "/var/lib/bifrost";
+      example = "/var/lib/bifrost";
+      description = ''
+        Application data directory (contains `config.json` and logs).
+        Must be a direct child of `/var/lib` so it works with systemd's
+        `StateDirectory=` and `DynamicUser=`.
+      '';
+    };
+
+    host = lib.mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = "Address Bifrost listens on.";
+    };
+
+    port = lib.mkOption {
+      type = types.port;
+      default = 8080;
+      example = 11111;
+      description = "Port Bifrost listens on.";
+    };
+
+    logLevel = lib.mkOption {
+      type = types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+      ];
+      default = "info";
+      description = "Logger verbosity.";
+    };
+
+    logStyle = lib.mkOption {
+      type = types.enum [
+        "json"
+        "pretty"
+      ];
+      default = "json";
+      description = "Logger output style.";
+    };
+
+    settings = lib.mkOption {
+      type = types.nullOr settingsFormat.type;
+      default = null;
+      example = {
+        providers = [
+          {
+            name = "openai";
+            enabled = true;
+            keys = [
+              {
+                name = "default";
+                value = "env.OPENAI_API_KEY";
+              }
+            ];
+          }
+        ];
+      };
+      description = ''
+        Optional content for `config.json` under {option}`services.bifrost.stateDir`.
+
+        When set, the file is written on service start, overwriting any existing
+        `config.json`. When `null`, Bifrost uses an existing `config.json` or
+        bootstraps from environment variables / the admin UI.
+
+        This ends up world-readable in the Nix store, so keep secrets out of it:
+        provider keys accept an `env.VARIABLE` reference, and the `postgres`
+        backends of `config_store` and `logs_store` accept a `password_command`
+        (an executable printing the password on stdout) instead of `password`.
+      '';
+    };
+
+    environment = lib.mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        BIFROST_ENV_LABEL = "prod";
+      };
+      description = ''
+        Extra environment variables for the Bifrost service.
+
+        These end up world-readable in the Nix store, so pass provider API keys
+        through {option}`services.bifrost.environmentFile` instead.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/bifrost.env";
+      description = ''
+        Environment file passed to the systemd service. Useful for passing
+        provider API keys without making them world-readable in the Nix store.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open {option}`services.bifrost.port` in the firewall.";
+    };
+
+    extraArgs = lib.mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "-some-flag"
+        "value"
+      ];
+      description = "Extra CLI arguments passed to `bifrost-http`.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = builtins.dirOf (toString cfg.stateDir) == "/var/lib";
+        message = "services.bifrost.stateDir must be a direct child of /var/lib (e.g. /var/lib/bifrost) to work with systemd StateDirectory and DynamicUser.";
+      }
+    ];
+
+    systemd.services.bifrost =
+      let
+        stateDirStr = toString cfg.stateDir;
+        configFile =
+          if cfg.settings == null then null else settingsFormat.generate "bifrost-config.json" cfg.settings;
+      in
+      {
+        description = "Bifrost LLM gateway";
+        wantedBy = [ "multi-user.target" ];
+
+        # Bifrost fetches its pricing datasheets over HTTPS at startup and exits
+        # when that fails with nothing cached, so wait for a working network
+        # rather than a merely configured one.
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+
+        environment = cfg.environment;
+
+        preStart = lib.optionalString (configFile != null) ''
+          install -Dm600 "${configFile}" "${stateDirStr}/config.json"
+        '';
+
+        # Bounded so a persistently failing gateway ends up `failed` instead of
+        # flapping forever.
+        startLimitIntervalSec = 300;
+        startLimitBurst = 5;
+
+        serviceConfig = {
+          Restart = "on-failure";
+          RestartSec = 10;
+
+          ExecStart = lib.concatStringsSep " " (
+            [
+              (lib.getExe cfg.package)
+              "-host"
+              cfg.host
+              "-port"
+              (toString cfg.port)
+              "-app-dir"
+              stateDirStr
+              "-log-level"
+              cfg.logLevel
+              "-log-style"
+              cfg.logStyle
+            ]
+            ++ cfg.extraArgs
+          );
+
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+          WorkingDirectory = cfg.stateDir;
+          StateDirectory = builtins.baseNameOf stateDirStr;
+          RuntimeDirectory = "bifrost";
+          RuntimeDirectoryMode = "0755";
+
+          DynamicUser = true;
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = "native";
+          UMask = "0077";
+        };
+      };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ ManUtopiK ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fb1f3cad637c..83c926f82b51 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -334,6 +334,7 @@ in
   benchexec = runTest ./benchexec.nix;
   bentopdf = handleTest ./bentopdf { };
   beszel = runTest ./beszel.nix;
+  bifrost = runTest ./bifrost.nix;
   binary-cache = runTest {
     imports = [ ./binary-cache.nix ];
     _module.args.compression = "zstd";
diff --git a/nixos/tests/bifrost.nix b/nixos/tests/bifrost.nix
new file mode 100644
index 000000000000..72f4244cc5e7
--- /dev/null
+++ b/nixos/tests/bifrost.nix
@@ -0,0 +1,48 @@
+{ lib, pkgs, ... }:
+let
+  # Bifrost fetches its pricing datasheets at startup and exits when that fails
+  # with nothing cached. The test VM has no network, so serve empty ones locally.
+  pricingPort = 18765;
+  pricing = pkgs.runCommand "bifrost-pricing" { } ''
+    mkdir -p $out
+    echo '{}' > $out/datasheet
+    echo '{}' > $out/model-parameters
+  '';
+in
+{
+  name = "bifrost";
+  meta.maintainers = with lib.maintainers; [ ManUtopiK ];
+
+  nodes.machine = {
+    services.bifrost = {
+      enable = true;
+      settings.framework.pricing = {
+        pricing_url = "http://127.0.0.1:${toString pricingPort}/datasheet";
+        model_parameters_url = "http://127.0.0.1:${toString pricingPort}/model-parameters";
+      };
+    };
+
+    systemd.services.bifrost-pricing = {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "bifrost.service" ];
+      serviceConfig.ExecStart = "${lib.getExe pkgs.python3} -m http.server ${toString pricingPort} --bind 127.0.0.1 --directory ${pricing}";
+    };
+  };
+
+  testScript = ''
+    from datetime import timedelta
+
+    machine.wait_for_unit("bifrost.service")
+    machine.wait_for_open_port(8080)
+
+    with subtest("serves the admin UI"):
+        machine.succeed("curl -sSf http://127.0.0.1:8080/ | grep -i '<html'")
+
+    with subtest("serves the OpenAI-compatible API"):
+        machine.succeed("curl -sSf http://127.0.0.1:8080/v1/models")
+
+    with subtest("stays up past the pricing sync"):
+        machine.sleep(duration=timedelta(seconds=15))
+        machine.require_unit_state("bifrost.service", "active")
+  '';
+}
diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index c939f20904a4..e088c990019e 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   sqlite,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -98,6 +99,7 @@ buildGo127Module (finalAttrs: {
 
   passthru = {
     inherit ui;
+    tests = { inherit (nixosTests) bifrost; };
     updateScript = nix-update-script { };
   };
 
