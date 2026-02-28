From: "haennetz" <me@haennetz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xota: init module
Date: Sat, 28 Feb 2026 16:04:06 +0000
Message-ID: <495246.patch.9990d7679014@nixpkgs.nixlore.dev>
In-Reply-To: <495246@nixpkgs.nixlore.dev>
References: <495246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495246/commits/9990d76790147dbcd0b989af84cd573a3c4522af
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deploy xota with nixos
---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/web-apps/xota.nix | 227 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/xota.nix                     |  18 ++
 pkgs/by-name/xo/xota/package.nix         |   3 +
 5 files changed, 250 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/xota.nix
 create mode 100644 nixos/tests/xota.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fde4180a04a6..fb1fad370c03 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1776,6 +1776,7 @@
   ./services/web-apps/windmill.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
+  ./services/web-apps/xota.nix
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
diff --git a/nixos/modules/services/web-apps/xota.nix b/nixos/modules/services/web-apps/xota.nix
new file mode 100644
index 000000000000..3afca6552d6c
--- /dev/null
+++ b/nixos/modules/services/web-apps/xota.nix
@@ -0,0 +1,227 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.xota;
+  package = pkgs.xota.override {
+    inherit (cfg) eventName additionalPatches;
+  };
+  mkEnv =
+    {
+      env,
+      value,
+    }:
+    lib.optionalString (value != null) (
+      if buildins.isString value then "export ${env}=${value}" else "export ${env}=$( cat ${value})"
+    );
+in
+{
+
+  options.services.xota = with types; {
+
+    enable = mkEnableOption "xOTA";
+    dataDir = mkOption {
+      type = path;
+      default = "/var/lib/xota";
+      example = "/vat/lib/xota";
+      description = "xOTA data directory.";
+    };
+    domain = mkOption {
+      type = str;
+      default = "localhost";
+      example = "xota.example.com";
+      description = "xOTA domain";
+    };
+    eventName = mkOption {
+      type = str;
+      default = "local";
+      example = "39C3";
+      description = "The Event name at which xOTA will be used";
+    };
+    settings = {
+      enableUserPass = mkEnableOption "Allowes user password registration";
+      ccchub = {
+        domain = mkOption {
+          type = nullOr str;
+          default = null;
+          example = "https://events.ccc.de/congress/2025/hub";
+          description = "The Domain of the cccHub domain to use for cccHub SSO";
+        };
+        authCallbackURL = mkOption {
+          type = nullOr str;
+          default = null;
+          description = "The callback url of the cccHub";
+        };
+        clientSecretFile = mkOption {
+          type = nullOr path;
+          default = null;
+          example = "/run/secrets/xota/ccchub/client-secret";
+          description = "The path to the file where the client secret for cccHub is stored";
+        };
+        clientIDFile = mkOption {
+          type = nullOr path;
+          default = null;
+          example = "/run/secrets/xota/ccchub/client-id";
+          description = "The path to the file where the client id for cccHub is stored";
+        };
+        meApi = mkOption {
+          type = nullOr str;
+          default = null;
+          description = "The me api url of the cccHub";
+        };
+        scope = mkOption {
+          type = nullOr str;
+          default = null;
+          description = "The me scope for the cccHub";
+        };
+      };
+      darcSSO = {
+        authCallbackURL = mkOption {
+          type = nullOr str;
+          default = null;
+          description = "The callback url of the DARC SSO";
+        };
+        clientSecretFile = mkOption {
+          type = nullOr path;
+          default = null;
+          example = "/run/secrets/xota/darc/client-secret";
+          description = "The path to the file where the client secret for DARC SSO is stored";
+        };
+        clientIDFile = mkOption {
+          type = nullOr path;
+          default = null;
+          example = "/run/secrets/xota/darc/client-id";
+          description = "The path to the file where the client id for DARC SSO is stored";
+        };
+      };
+    };
+    additionalPatches = mkOption {
+      type = listOf path;
+      default = [ ];
+      example = [
+        ./39c3.patch
+      ];
+      description = ''
+        Since xOTA requires to configer the Resources and config files before building it.
+
+              You can add aditional patch files here to build the package'';
+    };
+    port = mkOption {
+      type = port;
+      default = 8080;
+      example = 8443;
+      description = "Port on which xOTA listens for incomming conntections";
+    };
+    listenAddress = mkOption {
+      type = str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = "The address where xOTA listens for incomming conntections";
+    };
+  };
+  config = mkIf cfg.enable {
+    services.nginx = {
+      enable = true;
+      virtualHosts.${cfg.domain} = {
+        serverName = cfg.domain;
+        locations."/" = {
+          proxyPass = "http://127.0.0.1:8080";
+          recommendedProxySettings = true;
+        };
+      };
+    };
+    systemd.services.xota = {
+      enable = true;
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      description = "xOTA application";
+      script = with cfg.settings; ''
+        ln -sf ${package}/Public .
+        ln -sf ${package}/Resources .
+        ${lib.optionalString enableUserPass "export USER_PASS_ENABLED=1"}
+        ${mkEnv {
+          env = "CCCHUB_DOMAIN";
+          value = ccchub.domain;
+        }}
+        ${mkEnv {
+          env = "CCCHUB_AUTH_CALLBACK";
+          value = ccchub.authCallbackURL;
+        }}
+        ${mkEnv {
+          env = "CCCHUB_CLIENT_ID";
+          value = ccchub.clientIDFile;
+        }}
+        ${mkEnv {
+          env = "CCCHUB_CLIENT_SECRET";
+          value = ccchub.clientSecretFile;
+        }}
+        ${mkEnv {
+          env = "CCCHUB_ME_API";
+          value = ccchub.meApi;
+        }}
+        ${mkEnv {
+          env = "CCCHUB_SCOPE";
+          value = ccchub.scope;
+        }}
+        ${mkEnv {
+          env = "DARC_SSO_AUTH_CALLBACK";
+          value = darcSSO.authCallbackURL;
+        }}
+        ${mkEnv {
+          env = "DARC_SSO_CLIENT_ID";
+          value = darcSSO.clientIDFile;
+        }}
+        ${mkEnv {
+          env = "DARC_SSO_CLIENT_SECRET";
+          value = darcSSO.clientSecretFile;
+        }}
+        ${package}/bin/xOTA_App serve --auto-migrate --env production -p ${builtins.toString cfg.port} -H ${cfg.listenAddress}
+      '';
+      serviceConfig = {
+        User = "xota";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        DynamicUser = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        Restart = "always";
+        RestartSec = "10s";
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        StateDirectory = "xota";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        SystemCallArchitectures = "native";
+      };
+    };
+  };
+  meta.maintainers = pkgs.xota.meta.maintainers;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 109a14676734..d39a5ab1e4fa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1763,6 +1763,7 @@ in
   xfce-wayland = runTest ./xfce-wayland.nix;
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
+  xota = runTest ./xota.nix;
   xpadneo = runTest ./xpadneo.nix;
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
diff --git a/nixos/tests/xota.nix b/nixos/tests/xota.nix
new file mode 100644
index 000000000000..3d709abf0fb7
--- /dev/null
+++ b/nixos/tests/xota.nix
@@ -0,0 +1,18 @@
+{ pkgs, ... }:
+{
+  name = "xota";
+  nodes = {
+    machine = {
+      services.xota = {
+        enable = true;
+        eventName = "Test";
+      };
+    };
+  };
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("xota")
+    machine.wait_for_open_port(80);
+    machine.wait_until_succeeds("curl -s -L --fail http://localhost | grep 'TOTA at Test'")
+  '';
+}
diff --git a/pkgs/by-name/xo/xota/package.nix b/pkgs/by-name/xo/xota/package.nix
index 8f724f8ada11..107b1ba94034 100644
--- a/pkgs/by-name/xo/xota/package.nix
+++ b/pkgs/by-name/xo/xota/package.nix
@@ -9,6 +9,7 @@
   additionalAwords ? "",
   additionalPatches ? [ ],
   fetchFromGitHub,
+  nixosTests,
 }:
 let
   generated = swiftpm2nix.helpers ./nix;
@@ -70,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = { inherit (nixosTests) xota; };
+
   meta = {
     description = ''
       xOTA is a platform to host temporary amateur radio activies that have similar mechanics as Islands on the Air (IOTA) or Parks on the Air (POTA). It has been used the first time at 37C3 in Hamburg in December 2023 as Toilets on the Air (TOTA).
