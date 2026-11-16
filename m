From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zeroclaw: init at 0.9.0
Date: Mon, 16 Nov 2026 04:20:52 +0000
Message-ID: <588887.patch.0541e4bcade7@nixpkgs.nixlore.dev>
In-Reply-To: <588887@nixpkgs.nixlore.dev>
References: <588887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588887/commits/0541e4bcade77da004055d0d8ee84db2797784a8
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/misc/zeroclaw.nix | 211 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/zeroclaw.nix                 |  41 +++++
 4 files changed, 254 insertions(+)
 create mode 100644 nixos/modules/services/misc/zeroclaw.nix
 create mode 100644 nixos/tests/zeroclaw.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b45f70620098..1ecae36bc41a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1054,6 +1054,7 @@
   ./services/misc/xmrig.nix
   ./services/misc/yarr.nix
   ./services/misc/ytdl-sub.nix
+  ./services/misc/zeroclaw.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
   ./services/monitoring/alerta.nix
diff --git a/nixos/modules/services/misc/zeroclaw.nix b/nixos/modules/services/misc/zeroclaw.nix
new file mode 100644
index 000000000000..2d9081f214ca
--- /dev/null
+++ b/nixos/modules/services/misc/zeroclaw.nix
@@ -0,0 +1,211 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.zeroclaw;
+
+  format = pkgs.formats.toml { };
+  configPath = "${cfg.stateDir}/config.toml";
+  jsonConfigPath = "/run/zeroclaw/config.json";
+
+  secretsReplacement = utils.genJqSecretsReplacement {
+    loadCredential = true;
+  } cfg.settings jsonConfigPath;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    drupol
+    nixosclaw
+  ];
+
+  options.services.zeroclaw = {
+    enable = lib.mkEnableOption "ZeroClaw agent daemon";
+
+    package = lib.mkPackageOption pkgs "zeroclaw" { };
+
+    stateDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/zeroclaw";
+      description = ''
+        Directory for ZeroClaw runtime state.
+        The `config.toml` is written here on service start when
+        {option}`mutableConfig` is disabled.
+      '';
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Host the gateway binds to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 42617;
+      description = "Port the gateway listens on.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "zeroclaw";
+      description = "User account the daemon runs as.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "zeroclaw";
+      description = "Group the daemon runs as.";
+    };
+
+    mutableConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        When false (default), `config.toml` is regenerated from
+        {option}`settings` on every service start.
+
+        When true, `config.toml` is written only on first start (if it does not
+        already exist), allowing runtime edits made through the web UI or CLI
+        to persist across restarts.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      description = ''
+        Configuration serialized as TOML into `config.toml`.
+        Secret values can be loaded from files using `._secret = "/path/to/secret";`
+        so they are injected via systemd `LoadCredential=` at startup without
+        entering the Nix store.
+      '';
+      example = lib.literalExpression ''
+        {
+          default_provider = "ollama";
+          default_model = "qwen3-coder-next:q4_K_M";
+          api_url = "http://127.0.0.1:11434";
+          api_key._secret = "/run/secrets/zeroclaw-api-key";
+          memory.backend = "sqlite";
+        }
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/zeroclaw.env";
+      description = "Environment file as defined in {manpage}`systemd.exec(5)`.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for {option}`services.zeroclaw.port`.";
+    };
+
+    web.nginx.virtualHost = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Hostname of the nginx virtualHost to proxy to the ZeroClaw daemon.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d ${cfg.stateDir} 0700 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.stateDir}/workspace 0700 ${cfg.user} ${cfg.group} -"
+    ];
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == "zeroclaw") {
+      isSystemUser = true;
+      group = cfg.group;
+      home = cfg.stateDir;
+      createHome = false;
+      description = "ZeroClaw agent daemon user";
+    };
+
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == "zeroclaw") { };
+
+    systemd.services.zeroclaw = {
+      description = "ZeroClaw Agent Daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      environment = {
+        ZEROCLAW_CONFIG_DIR = cfg.stateDir;
+        ZEROCLAW_GATEWAY_HOST = cfg.host;
+        ZEROCLAW_GATEWAY_PORT = toString cfg.port;
+      }
+      // lib.optionalAttrs (cfg.host != "127.0.0.1" && cfg.host != "localhost" && cfg.host != "::1") {
+        ZEROCLAW_ALLOW_PUBLIC_BIND = "1";
+      };
+
+      preStart = ''
+        ${lib.optionalString cfg.mutableConfig ''
+          if [ -f ${lib.escapeShellArg configPath} ]; then
+            echo "zeroclaw: mutableConfig is enabled and config.toml already exists, skipping update"
+            exit 0
+          fi
+        ''}
+        (
+          umask 0077
+          ${secretsReplacement.script}
+          ${pkgs.remarshal}/bin/json2toml ${lib.escapeShellArg jsonConfigPath} ${lib.escapeShellArg configPath}
+          chmod 0600 ${lib.escapeShellArg configPath}
+          rm -f ${lib.escapeShellArg jsonConfigPath}
+        )
+      '';
+
+      serviceConfig = {
+        Type = "exec";
+        User = cfg.user;
+        Group = cfg.group;
+
+        ExecStart = "${lib.getExe cfg.package} daemon";
+        WorkingDirectory = cfg.stateDir;
+        RuntimeDirectory = "zeroclaw";
+        RuntimeDirectoryMode = "0700";
+
+        LoadCredential = secretsReplacement.credentials;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ cfg.stateDir ];
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    services.nginx.virtualHosts = lib.mkIf (cfg.web.nginx.virtualHost != null) {
+      ${cfg.web.nginx.virtualHost} = {
+        locations."/" = {
+          proxyPass = "http://${cfg.host}:${toString cfg.port}";
+          proxyWebsockets = true;
+          extraConfig = ''
+            proxy_set_header Host $host;
+            proxy_set_header X-Real-IP $remote_addr;
+          '';
+        };
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c6769b8b9cec..38299e7b1b71 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2078,6 +2078,7 @@ in
   zapret2 = runTest ./zapret2.nix;
   zenohd = runTest ./zenohd.nix;
   zerobyte = runTest ./zerobyte.nix;
+  zeroclaw = runTest ./zeroclaw.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
   zfs = import ./zfs.nix { inherit system pkgs runTest; };
   zigbee2mqtt = runTest ./zigbee2mqtt.nix;
diff --git a/nixos/tests/zeroclaw.nix b/nixos/tests/zeroclaw.nix
new file mode 100644
index 000000000000..54b99a0490b3
--- /dev/null
+++ b/nixos/tests/zeroclaw.nix
@@ -0,0 +1,41 @@
+{ lib, ... }:
+{
+  name = "zeroclaw";
+  meta.maintainers = with lib.maintainers; [
+    drupol
+    nixosclaw
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.zeroclaw = {
+        enable = true;
+        settings = {
+          default_provider = "ollama";
+          default_model = "qwen3-coder-next:q4_K_M";
+          api_url = "http://127.0.0.1:11434";
+          # Test-only secret; a real deployment would use sops/agenix instead of
+          # a file in the Nix store.
+          api_key._secret = pkgs.writeText "zeroclaw-api-key" "test-secret-key-12345";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("zeroclaw.service")
+    machine.wait_for_open_port(42617)
+
+    # Verify config.toml exists with 0600 permissions and substituted secret
+    perm = machine.succeed("stat -c '%a' /var/lib/zeroclaw/config.toml").strip()
+    assert perm == "600", f"expected 0600 permissions, got {perm}"
+
+    config = machine.succeed("cat /var/lib/zeroclaw/config.toml")
+    assert "test-secret-key-12345" in config, "secret was not substituted into config.toml"
+    assert "_secret" not in config, "_secret key leaked into config.toml"
+
+    # Verify the gateway HTTP endpoint responds (including bundled web/dist)
+    body = machine.succeed("curl --fail -s http://127.0.0.1:42617/")
+    assert len(body) > 0, "expected non-empty HTTP response from zeroclaw gateway"
+  '';
+}
