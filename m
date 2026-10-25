From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pingvin-share-x: init
Date: Sun, 25 Oct 2026 17:44:21 +0000
Message-ID: <578917.patch.1ebad72a9d56@nixpkgs.nixlore.dev>
In-Reply-To: <578917@nixpkgs.nixlore.dev>
References: <578917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578917/commits/1ebad72a9d5633b050d70148cbfaf071a4f82567
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs the backend and frontend as two hardened systemd services, with
optional declarative config.yaml settings and an optional nginx virtual
host. The NixOS test covers sign-in, a share upload and download, logo
upload, persistence across restarts, and declarative settings.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/pingvin-share-x.nix     | 286 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pingvin-share-x.nix               | 109 +++++++
 5 files changed, 399 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/pingvin-share-x.nix
 create mode 100644 nixos/tests/pingvin-share-x.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 9f2d75ed67d1..c9070a8c0dba 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -51,6 +51,8 @@
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
+- [Pingvin Share X](https://github.com/smp46/pingvin-share-x), a self-hosted file sharing platform and maintained fork of the archived Pingvin Share. Available as [services.pingvin-share-x](#opt-services.pingvin-share-x.enable).
+
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
 
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c12e7246dcf9..973161038ae2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1839,6 +1839,7 @@
   ./services/web-apps/phylactery.nix
   ./services/web-apps/pict-rs.nix
   ./services/web-apps/pihole-web.nix
+  ./services/web-apps/pingvin-share-x.nix
   ./services/web-apps/pixelfed.nix
   ./services/web-apps/plantuml-server.nix
   ./services/web-apps/plausible.nix
diff --git a/nixos/modules/services/web-apps/pingvin-share-x.nix b/nixos/modules/services/web-apps/pingvin-share-x.nix
new file mode 100644
index 000000000000..609d84b4da33
--- /dev/null
+++ b/nixos/modules/services/web-apps/pingvin-share-x.nix
@@ -0,0 +1,286 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.pingvin-share-x;
+
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  stateDir = "/var/lib/pingvin-share-x";
+  dataDir = "${stateDir}/data";
+
+  settingsFormat = pkgs.formats.yaml { };
+
+  backendUrl = "http://${cfg.backend.address}:${toString cfg.backend.port}";
+
+  # Not recommendedProxySettings: X-Forwarded-For must be overwritten, not appended to,
+  # or clients could spoof the address seen by the backend's rate limiter.
+  proxyHeaders = ''
+    proxy_http_version 1.1;
+    proxy_set_header Host $host;
+    proxy_set_header X-Forwarded-For $remote_addr;
+    proxy_set_header X-Forwarded-Host $host;
+    proxy_set_header X-Forwarded-Proto $scheme;
+    proxy_set_header X-Real-IP $remote_addr;
+  '';
+
+  hardening = {
+    CapabilityBoundingSet = "";
+    LockPersonality = true;
+    NoNewPrivileges = true;
+    PrivateDevices = true;
+    PrivateIPC = true;
+    PrivateTmp = true;
+    PrivateUsers = true;
+    ProcSubset = "pid";
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectProc = "invisible";
+    ProtectSystem = "strict";
+    RemoveIPC = true;
+    RestrictAddressFamilies = [
+      "AF_INET"
+      "AF_INET6"
+      "AF_UNIX"
+    ];
+    RestrictNamespaces = true;
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [
+      "@system-service"
+      "~@privileged"
+    ];
+    UMask = "0077";
+  };
+in
+{
+  options.services.pingvin-share-x = {
+    enable = mkEnableOption "Pingvin Share X, a self-hosted file sharing platform";
+
+    package = mkPackageOption pkgs "pingvin-share-x" { };
+
+    user = mkOption {
+      type = types.str;
+      default = "pingvin-share-x";
+      description = "User account under which Pingvin Share X runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "pingvin-share-x";
+      description = "Group under which Pingvin Share X runs.";
+    };
+
+    backend = {
+      address = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        example = "0.0.0.0";
+        description = "Address the backend listens on.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8080;
+        description = "Port the backend listens on.";
+      };
+    };
+
+    frontend = {
+      address = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        example = "0.0.0.0";
+        description = "Address the frontend listens on.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 3000;
+        description = "Port the frontend listens on.";
+      };
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to open {option}`services.pingvin-share-x.frontend.port` in the firewall.";
+    };
+
+    settings = mkOption {
+      type = types.nullOr settingsFormat.type;
+      default = null;
+      example = lib.literalExpression ''
+        {
+          general.appUrl = "https://share.example.com";
+          share.maxSize = "10000000000";
+        }
+      '';
+      description = ''
+        Configuration written to `config.yaml`, see
+        <https://github.com/smp46/pingvin-share-x/blob/main/config.example.yaml>.
+        When set, these values override the ones stored in the database and the admin UI becomes
+        read-only as a whole. The file is world-readable in the Nix store; use
+        {option}`services.pingvin-share-x.configFile` for secrets such as SMTP or OIDC credentials.
+        When both are `null`, configuration is done through the admin UI.
+      '';
+    };
+
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default =
+        if cfg.settings == null then
+          null
+        else
+          settingsFormat.generate "config.yaml" (
+            lib.recursiveUpdate { initUser.enabled = false; } cfg.settings
+          );
+      defaultText = lib.literalMD "generated from {option}`services.pingvin-share-x.settings`";
+      description = ''
+        Path to a `config.yaml`, read at runtime by the backend. Point it at a file outside the
+        Nix store to keep SMTP or OIDC credentials secret. It must set `initUser.enabled`, the
+        backend fails to start otherwise.
+      '';
+    };
+
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        CLAMAV_HOST = "127.0.0.1";
+        PV_LOG_LEVEL = "debug";
+      };
+      description = "Extra environment variables for the backend.";
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Environment file passed to the backend, for values that must not land in the Nix store.";
+    };
+
+    trustProxy = mkOption {
+      type = types.bool;
+      default = cfg.nginx.enable;
+      defaultText = lib.literalExpression "config.services.pingvin-share-x.nginx.enable";
+      description = ''
+        Whether to trust `X-Forwarded-*` headers set by a reverse proxy. The Nginx virtual host
+        overwrites `X-Forwarded-For` with `$remote_addr`, so clients cannot spoof the address the
+        rate limiter sees; configure the realip module when another proxy sits in front of Nginx.
+      '';
+    };
+
+    nginx = {
+      enable = mkEnableOption "an Nginx virtual host for Pingvin Share X";
+
+      hostName = mkOption {
+        type = types.str;
+        example = "share.example.com";
+        description = "Name of the Nginx virtual host.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users = mkIf (cfg.user == "pingvin-share-x") {
+      pingvin-share-x = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "pingvin-share-x") { pingvin-share-x = { }; };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.frontend.port ];
+
+    systemd.services.pingvin-share-x-backend = {
+      description = "Pingvin Share X backend";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        BACKEND_HOST = cfg.backend.address;
+        BACKEND_PORT = toString cfg.backend.port;
+        DATABASE_URL = "file:${dataDir}/pingvin-share.db?connection_limit=1";
+        DATA_DIRECTORY = dataDir;
+        TRUST_PROXY = lib.boolToString cfg.trustProxy;
+      }
+      // lib.optionalAttrs (cfg.configFile != null) { CONFIG_FILE = toString cfg.configFile; }
+      // cfg.environment;
+
+      preStart = ''
+        mkdir -p ${dataDir} ${cfg.package.imagesDir}
+        cp -rn --no-preserve=mode ${cfg.package.frontend}/img/. ${cfg.package.imagesDir}/
+        ${lib.getExe' cfg.package "pingvin-share-x-migrate"}
+        ${lib.getExe' cfg.package "pingvin-share-x-seed"}
+      '';
+
+      serviceConfig = hardening // {
+        ExecStart = lib.getExe' cfg.package "pingvin-share-x-backend";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        StateDirectory = "pingvin-share-x";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = stateDir;
+        Restart = "on-failure";
+      };
+    };
+
+    systemd.services.pingvin-share-x-frontend = {
+      description = "Pingvin Share X frontend";
+      after = [ "pingvin-share-x-backend.service" ];
+      requires = [ "pingvin-share-x-backend.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        API_URL = backendUrl;
+        HOSTNAME = cfg.frontend.address;
+        PORT = toString cfg.frontend.port;
+      };
+
+      serviceConfig = hardening // {
+        ExecStart = lib.getExe' cfg.package "pingvin-share-x-frontend";
+        User = cfg.user;
+        Group = cfg.group;
+        ReadOnlyPaths = [ stateDir ];
+        Restart = "on-failure";
+      };
+    };
+
+    services.nginx = mkIf cfg.nginx.enable {
+      enable = true;
+      virtualHosts.${cfg.nginx.hostName} = {
+        locations."/" = {
+          proxyPass = "http://${cfg.frontend.address}:${toString cfg.frontend.port}";
+          extraConfig = proxyHeaders;
+        };
+        locations."/api/" = {
+          proxyPass = backendUrl;
+          extraConfig = proxyHeaders + ''
+            client_max_body_size 0;
+            proxy_request_buffering off;
+          '';
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ znaniye ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0c8a513ba12e..964f4eca881f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1495,6 +1495,7 @@ in
   phylactery = runTest ./web-apps/phylactery.nix;
   pict-rs = runTest ./pict-rs.nix;
   pihole-ftl = import ./pihole-ftl { inherit runTest; };
+  pingvin-share-x = runTest ./pingvin-share-x.nix;
   pinnwand = runTest ./pinnwand.nix;
   pixelfed = import ./web-apps/pixelfed { inherit runTestOn; };
   plantuml-server = runTest ./plantuml-server.nix;
diff --git a/nixos/tests/pingvin-share-x.nix b/nixos/tests/pingvin-share-x.nix
new file mode 100644
index 000000000000..6ce71c0d6f29
--- /dev/null
+++ b/nixos/tests/pingvin-share-x.nix
@@ -0,0 +1,109 @@
+{ lib, ... }:
+{
+  name = "pingvin-share-x";
+  meta.maintainers = with lib.maintainers; [ znaniye ];
+
+  nodes.machine = {
+    services.pingvin-share-x = {
+      backend.port = 9010;
+      enable = true;
+      frontend.port = 9011;
+      nginx = {
+        enable = true;
+        hostName = "localhost";
+      };
+      settings.initUser = {
+        email = "admin@example.com";
+        enabled = true;
+        isAdmin = true;
+        password = "correct-horse-battery";
+        username = "admin";
+      };
+    };
+    virtualisation.memorySize = 2048;
+  };
+  nodes.yaml = {
+    services.pingvin-share-x = {
+      enable = true;
+      settings.general.appName = "Declared Share";
+    };
+    virtualisation.memorySize = 2048;
+  };
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.machine.services.pingvin-share-x) package;
+    in
+    ''
+      import json
+
+      start_all()
+
+      machine.wait_for_unit("pingvin-share-x-frontend.service")
+      machine.wait_for_open_port(9010)
+      machine.wait_for_open_port(9011)
+      machine.succeed("ss -Hltn 'sport = :9010' | grep -q '127.0.0.1:9010'")
+      machine.fail("ss -Hltn 'sport = :9010' | grep -v '127.0.0.1:9010'")
+
+      machine.succeed("curl --fail http://127.0.0.1:9010/api/health")
+      machine.succeed("curl --fail http://127.0.0.1:9011/")
+      machine.succeed("curl --fail http://localhost/api/configs")
+      machine.succeed("curl --fail http://localhost/img/logo.png -o /dev/null")
+
+      machine.succeed(
+          "curl --fail -c /tmp/jar -H 'Content-Type: application/json' "
+          "-d '{\"email\":\"admin@example.com\",\"password\":\"correct-horse-battery\"}' "
+          "http://localhost/api/auth/signIn"
+      )
+      machine.succeed("head -c 1M /dev/urandom > /tmp/payload")
+      machine.succeed(
+          "curl --fail -b /tmp/jar -H 'Content-Type: application/json' "
+          "-d '{\"id\":\"testshare\",\"expiration\":\"never\",\"security\":{},\"recipients\":[]}' "
+          "http://localhost/api/shares"
+      )
+      file = json.loads(machine.succeed(
+          "curl --fail -b /tmp/jar -H 'Content-Type: application/octet-stream' "
+          "--data-binary @/tmp/payload "
+          "'http://localhost/api/shares/testshare/files?name=payload&chunkIndex=0&totalChunks=1'"
+      ))
+      machine.succeed("curl --fail -b /tmp/jar -X POST http://localhost/api/shares/testshare/complete")
+      machine.succeed(
+          "curl --fail -c /tmp/visitor -H 'Content-Type: application/json' -d '{}' "
+          "http://localhost/api/shares/testshare/token"
+      )
+      machine.succeed(
+          f"curl --fail -b /tmp/visitor -o /tmp/downloaded http://localhost/api/shares/testshare/files/{file['id']}"
+      )
+      machine.succeed("cmp /tmp/payload /tmp/downloaded")
+      machine.succeed("test -f /var/lib/pingvin-share-x/data/pingvin-share.db")
+
+      machine.succeed(
+          "curl --fail -b /tmp/jar -F 'file=@${package.frontend}/img/icons/icon-512x512.png;type=image/png' "
+          "http://localhost/api/configs/admin/logo"
+      )
+      machine.succeed("curl --fail -o /tmp/logo.png http://localhost/img/logo.png")
+      machine.fail("cmp /tmp/logo.png ${package.frontend}/img/logo.png")
+      machine.succeed("cmp /tmp/logo.png /var/lib/pingvin-share-x/images/logo.png")
+
+      machine.succeed("systemctl restart pingvin-share-x-backend.service pingvin-share-x-frontend.service")
+      machine.wait_for_open_port(9010)
+      machine.wait_for_open_port(9011)
+      machine.succeed("curl --fail -o /tmp/logo-after-restart.png http://localhost/img/logo.png")
+      machine.succeed("cmp /tmp/logo.png /tmp/logo-after-restart.png")
+      machine.succeed(
+          "curl --fail -c /tmp/jar -H 'Content-Type: application/json' "
+          "-d '{\"email\":\"admin@example.com\",\"password\":\"correct-horse-battery\"}' "
+          "http://localhost/api/auth/signIn"
+      )
+      machine.succeed(
+          f"curl --fail -b /tmp/visitor -o /tmp/downloaded-again http://localhost/api/shares/testshare/files/{file['id']}"
+      )
+      machine.succeed("cmp /tmp/payload /tmp/downloaded-again")
+
+      yaml.wait_for_unit("pingvin-share-x-frontend.service")
+      yaml.wait_for_open_port(8080)
+      configs = json.loads(yaml.succeed("curl --fail http://127.0.0.1:8080/api/configs"))
+      assert next(c for c in configs if c["key"] == "general.appName")["value"] == "Declared Share"
+      yaml.succeed("curl --fail http://127.0.0.1:3000/")
+    '';
+}
