From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cliproxyapi: init
Date: Fri, 21 Aug 2026 11:43:31 +0000
Message-ID: <555033.patch.357768b055a1@nixpkgs.nixlore.dev>
In-Reply-To: <555033@nixpkgs.nixlore.dev>
References: <555033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555033/commits/357768b055a1cf0896255f8c7660704315763abf
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.1)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/cliproxyapi.nix       | 155 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/cliproxyapi.nix                   |  27 +++
 5 files changed, 186 insertions(+)
 create mode 100644 nixos/modules/services/networking/cliproxyapi.nix
 create mode 100644 nixos/tests/cliproxyapi.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5ea5ba0f18d3..e038adffb67a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
 
+- [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), an API proxy server designed to manage and route requests to various LLM services. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
+
 - [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2f989934e0e9..2df5fc78e2a2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1184,6 +1184,7 @@
   ./services/networking/chisel-server.nix
   ./services/networking/cjdns.nix
   ./services/networking/clatd.nix
+  ./services/networking/cliproxyapi.nix
   ./services/networking/cloudflare-ddns.nix
   ./services/networking/cloudflare-dyndns.nix
   ./services/networking/cloudflare-warp.nix
diff --git a/nixos/modules/services/networking/cliproxyapi.nix b/nixos/modules/services/networking/cliproxyapi.nix
new file mode 100644
index 000000000000..d14cdabe0c47
--- /dev/null
+++ b/nixos/modules/services/networking/cliproxyapi.nix
@@ -0,0 +1,155 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+
+  cfg = config.services.cliproxyapi;
+  yamlFormat = pkgs.formats.yaml { };
+
+  generatedConfigFile = yamlFormat.generate "cliproxyapi.yaml" (
+    lib.recursiveUpdate {
+      inherit (cfg) port host;
+      auth-dir = "/var/lib/cliproxyapi/auths";
+    } cfg.settings
+  );
+
+  configFile = if cfg.configFile != null then cfg.configFile else generatedConfigFile;
+in
+{
+  options.services.cliproxyapi = {
+    enable = lib.mkEnableOption "CLI Proxy API server";
+
+    package = lib.mkPackageOption pkgs "cliproxyapi" { };
+
+    host = lib.mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        The host address that the CLI Proxy API daemon listens on.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = types.port;
+      default = 8317;
+      description = ''
+        The port that the CLI Proxy API daemon listens on.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = yamlFormat.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          api-keys = [ "my-secret-key" ];
+          routing = {
+            strategy = "round-robin";
+          };
+        }
+      '';
+      description = ''
+        Structured configuration for CLIProxyAPI as YAML.
+        Secrets in `settings` are stored world-readable in the Nix store.
+        For sensitive secrets, use `configFile` or `environmentFile` instead.
+      '';
+    };
+
+    configFile = lib.mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/etc/cliproxyapi/config.yaml";
+      description = ''
+        Path to an existing configuration file. If specified, this takes precedence over `settings`.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/etc/cliproxyapi/cliproxyapi.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+      '';
+    };
+
+    localModel = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to use embedded models only and skip remote model catalog updates.
+      '';
+    };
+
+    extraFlags = lib.mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "--no-browser" ];
+      description = ''
+        Extra command-line flags to pass to the `cli-proxy-api` daemon.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall port for CLI Proxy API.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    systemd.services.cliproxyapi = {
+      description = "CLI Proxy API Daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment.HOME = "/var/lib/cliproxyapi";
+
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs (
+          [
+            (lib.getExe cfg.package)
+            "--config"
+            (toString configFile)
+          ]
+          ++ lib.optional cfg.localModel "--local-model"
+          ++ cfg.extraFlags
+        );
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        Restart = "on-failure";
+        RestartSec = 5;
+        DynamicUser = true;
+        StateDirectory = "cliproxyapi";
+        WorkingDirectory = "/var/lib/cliproxyapi";
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ rachalaraj ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3576dc1124c..2e7d7d682e30 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -379,6 +379,7 @@ in
     inherit runTest;
     package = pkgs.clickhouse-lts;
   };
+  cliproxyapi = runTest ./cliproxyapi.nix;
   cloud-init = runTest ./cloud-init.nix;
   cloud-init-hostname = runTest ./cloud-init-hostname.nix;
   cloudcompare = import ./cloudcompare.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/cliproxyapi.nix b/nixos/tests/cliproxyapi.nix
new file mode 100644
index 000000000000..66f9c3a011f6
--- /dev/null
+++ b/nixos/tests/cliproxyapi.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "cliproxyapi";
+
+  nodes = {
+    machine =
+      { ... }:
+      {
+        services.cliproxyapi = {
+          enable = true;
+          localModel = true;
+          settings = {
+            api-keys = [ "test-secret-key" ];
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("cliproxyapi.service")
+    machine.wait_for_open_port(8317)
+    machine.succeed("curl -fsS -H 'Authorization: Bearer test-secret-key' http://127.0.0.1:8317/v1/models")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ rachalaraj ];
+}
