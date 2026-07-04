From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nanobot: add module
Date: Sat, 04 Jul 2026 22:47:28 +0000
Message-ID: <538524.patch.9728181b3a6f@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524/commits/9728181b3a6f460ec42ad51cfb1de4cbe7c3e24e
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds services.nanobot, running the gateway as a hardened DynamicUser
systemd service. Configuration is generated from
services.nanobot.settings and installed into the state directory on
start; secrets go through services.nanobot.environmentFile.

Assisted-by: omp (zai/glm-5.3-flash)
---
 nixos/modules/services/misc/nanobot.nix | 147 ++++++++++++++++++++++++
 nixos/tests/nanobot.nix                 |  47 ++++++++
 pkgs/by-name/na/nanobot/package.nix     |   4 +-
 3 files changed, 197 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/nanobot.nix
 create mode 100644 nixos/tests/nanobot.nix

diff --git a/nixos/modules/services/misc/nanobot.nix b/nixos/modules/services/misc/nanobot.nix
new file mode 100644
index 000000000000..b50c152204aa
--- /dev/null
+++ b/nixos/modules/services/misc/nanobot.nix
@@ -0,0 +1,147 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+  cfg = config.services.nanobot;
+
+  stateDir = "/var/lib/${cfg.stateDirectoryName}";
+
+  jsonFormat = pkgs.formats.json { };
+
+  configJson = jsonFormat.generate "nanobot-config.json" (
+    lib.recursiveUpdate {
+      channels.websocket = {
+        inherit (cfg) host port;
+      };
+    } cfg.settings
+  );
+in
+{
+  options.services.nanobot = {
+    enable = lib.mkEnableOption "nanobot gateway daemon";
+
+    package = lib.mkPackageOption pkgs "nanobot" { };
+
+    host = lib.mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        Address the nanobot WebSocket channel (WebUI and chat) binds to.
+        Upstream refuses to bind `0.0.0.0` unless
+        `channels.websocket.token` or `channels.websocket.tokenIssueSecret`
+        is configured.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = types.port;
+      default = 8765;
+      description = ''
+        TCP port the nanobot WebSocket channel (WebUI) listens on.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = jsonFormat.type;
+      default = { };
+      description = ''
+        Additional nanobot configuration written to {file}`config.json` (deep-merged.
+        See <https://github.com/HKUDS/nanobot/blob/main/docs/configuration.md>
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/nanobot";
+      description = ''
+        Environment file loaded by the systemd service.
+      '';
+    };
+
+    stateDirectoryName = lib.mkOption {
+      type = types.strMatching "[A-Za-z0-9_-]+";
+      default = "nanobot";
+      description = ''
+        Name of the subdirectory under {file}`/var/lib` used as nanobot's
+        workspace and home.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the nanobot gateway, adding
+        {option}`services.nanobot.port` to
+        {option}`networking.firewall.allowedTCPPorts`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.nanobot = {
+      description = "nanobot lightweight AI agent gateway";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      environment = {
+        HOME = stateDir;
+        XDG_DATA_HOME = "${stateDir}/.local/share";
+        XDG_CONFIG_HOME = "${stateDir}/.config";
+        PYTHONNOUSERSITE = "1";
+      };
+
+      serviceConfig = {
+        ExecStartPre = "${pkgs.coreutils}/bin/install -m 0600 ${configJson} ${stateDir}/config.json";
+        ExecStart = "${lib.getExe cfg.package} gateway --config ${stateDir}/config.json";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        WorkingDirectory = stateDir;
+        StateDirectory = cfg.stateDirectoryName;
+        RuntimeDirectory = "nanobot";
+        RuntimeDirectoryMode = "0755";
+        DynamicUser = true;
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        ProtectProc = "invisible";
+        ProtectClock = true;
+        ProtectSystem = "strict";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        CapabilityBoundingSet = "";
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ gdifolco ];
+}
diff --git a/nixos/tests/nanobot.nix b/nixos/tests/nanobot.nix
new file mode 100644
index 000000000000..ee5be8a8b9b8
--- /dev/null
+++ b/nixos/tests/nanobot.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  ...
+}:
+let
+  port = 8765;
+  healthPort = 18790;
+in
+{
+  name = "nanobot";
+  meta.maintainers = with lib.maintainers; [ gdifolco ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.nanobot = {
+        enable = true;
+        inherit port;
+        settings = {
+          providers.custom = {
+            apiKey = "dummy-key-not-used-by-the-test";
+            apiBase = "http://127.0.0.1:9/api";
+          };
+          modelPresets.primary = {
+            label = "Primary";
+            provider = "custom";
+            model = "test-model";
+            maxTokens = 128;
+            contextWindowTokens = 1024;
+          };
+          gateway.port = healthPort;
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("nanobot.service")
+    machine.wait_for_open_port(${toString port})
+    machine.wait_for_open_port(${toString healthPort})
+
+    # The gateway exposes a lightweight health endpoint on its own port.
+    machine.succeed("curl -fsS http://127.0.0.1:${toString healthPort}/health | grep -E '\"status\": ?\"ok\"'")
+
+    machine.shutdown()
+  '';
+}
diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
index e6dcf429bd1b..287d8635573c 100644
--- a/pkgs/by-name/na/nanobot/package.nix
+++ b/pkgs/by-name/na/nanobot/package.nix
@@ -44,7 +44,6 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   inherit pname version src;
-  __structuredAttrs = true;
   pyproject = true;
 
   build-system = with python3Packages; [ hatchling ];
@@ -58,15 +57,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "boto3"
+    "anthropic"
     "chardet"
     "ddgs"
     "dulwich"
     "json-repair"
+    "mcp"
     "pillow"
     "pypdf"
     "rapidfuzz"
     "rich"
     "sigstore"
+    "websockets"
   ];
 
   dependencies = with python3Packages; [
