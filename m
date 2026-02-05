From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nixos/netbird: add relay server module
Date: Thu, 05 Feb 2026 18:04:02 +0000
Message-ID: <487367.patch.e553447c272f@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/e553447c272fad5edfd60c4c744d588ad8b0569e
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a minimal relay server module with correct CLI flags matching
upstream netbird/relay/cmd/root.go:
- Use --enable-stun (not --stun)
- Use --stun-ports (plural, comma-separated, not singular)
- Use LoadCredential + NB_AUTH_SECRET env var for secret handling
  instead of passing secrets via CLI args visible in /proc

Also update server.nix to import the relay module and add useRelay /
relayAuthSecretFile orchestration options.
---
 .../services/networking/netbird/relay.nix     | 250 ++++++++++++++++++
 .../services/networking/netbird/server.nix    |  50 +++-
 2 files changed, 298 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/networking/netbird/relay.nix

diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
new file mode 100644
index 000000000000..ff0a2ac08bd4
--- /dev/null
+++ b/nixos/modules/services/networking/netbird/relay.nix
@@ -0,0 +1,250 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    concatStringsSep
+    getExe'
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    optionals
+    ;
+
+  inherit (lib.types)
+    bool
+    listOf
+    nullOr
+    enum
+    path
+    port
+    str
+    ;
+
+  inherit (utils) escapeSystemdExecArgs;
+
+  cfg = config.services.netbird.server.relay;
+  stateDir = "/var/lib/netbird-relay";
+in
+
+{
+  options.services.netbird.server.relay = {
+    enable = mkEnableOption "NetBird Relay Server";
+
+    package = mkPackageOption pkgs "netbird" { };
+
+    port = mkOption {
+      type = port;
+      default = 33080;
+      description = ''
+        Port the relay server listens on.
+        When behind nginx (enableNginx), this is the internal port that nginx proxies to.
+      '';
+    };
+
+    exposedAddress = mkOption {
+      type = str;
+      description = ''
+        The public URL where clients can reach this relay server.
+        This is advertised to clients via the management server.
+      '';
+      example = "rels://relay.example.com:443";
+    };
+
+    authSecretFile = mkOption {
+      type = path;
+      description = ''
+        Path to a file containing the relay authentication secret.
+        The file should contain only the raw secret value.
+        This must match the relaySecretFile configured in the management server.
+      '';
+    };
+
+    logLevel = mkOption {
+      type = enum [
+        "panic"
+        "fatal"
+        "error"
+        "warn"
+        "info"
+        "debug"
+        "trace"
+      ];
+      default = "info";
+      description = "Log level for the relay server.";
+    };
+
+    stun = {
+      enable = mkOption {
+        type = bool;
+        default = true;
+        description = ''
+          Enable the embedded STUN server.
+          This provides STUN functionality alongside the relay server.
+        '';
+      };
+
+      ports = mkOption {
+        type = listOf port;
+        default = [ 3478 ];
+        description = "UDP ports for the embedded STUN server.";
+      };
+    };
+
+    openFirewall = mkOption {
+      type = bool;
+      default = false;
+      description = ''
+        Whether to open the relay and STUN ports in the firewall.
+      '';
+    };
+
+    enableNginx = mkEnableOption "Nginx reverse-proxy for the relay server";
+
+    domain = mkOption {
+      type = nullOr str;
+      default = null;
+      description = "Domain name for nginx virtual host configuration.";
+    };
+
+    extraOptions = mkOption {
+      type = listOf str;
+      default = [ ];
+      description = ''
+        Additional command-line options passed to the relay server.
+        Use this for advanced settings like TLS configuration
+        (e.g. `["--tls-cert-file" "/path/to/cert" "--tls-key-file" "/path/to/key"]`).
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = cfg.enableNginx -> cfg.domain != null;
+          message = "domain must be set when enableNginx is true";
+        }
+      ];
+
+      systemd.services.netbird-relay = {
+        description = "NetBird Relay Server";
+        documentation = [ "https://docs.netbird.io/" ];
+
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        restartTriggers = [
+          cfg.port
+          cfg.logLevel
+          cfg.exposedAddress
+          cfg.stun.enable
+        ];
+
+        serviceConfig = {
+          # Secret handling: write EnvironmentFile in preStart from LoadCredential,
+          # then ExecStart reads it. This avoids exposing the secret in /proc
+          # and gives systemd proper process tracking (unlike a script wrapper).
+          LoadCredential = [ "auth-secret:${cfg.authSecretFile}" ];
+
+          ExecStart = escapeSystemdExecArgs (
+            [
+              (getExe' cfg.package "netbird-relay")
+              "--listen-address"
+              ":${toString cfg.port}"
+              "--exposed-address"
+              cfg.exposedAddress
+              "--log-level"
+              cfg.logLevel
+              "--log-file"
+              "console"
+            ]
+            ++ optionals cfg.stun.enable [
+              "--enable-stun"
+              "--stun-ports"
+              (concatStringsSep "," (map toString cfg.stun.ports))
+            ]
+            ++ cfg.extraOptions
+          );
+
+          Restart = "always";
+          RuntimeDirectory = "netbird-relay";
+          RuntimeDirectoryMode = "0750";
+          StateDirectory = "netbird-relay";
+          StateDirectoryMode = "0750";
+          WorkingDirectory = stateDir;
+          DynamicUser = true;
+
+          # hardening
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+
+          # Relay may need to bind to privileged ports when not behind nginx
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        };
+
+        # Inject the auth secret via EnvironmentFile.
+        # LoadCredential makes the file available at $CREDENTIALS_DIRECTORY/auth-secret,
+        # then preStart writes an EnvironmentFile that ExecStart picks up.
+        # The relay binary reads NB_AUTH_SECRET from the environment via setFlagsFromEnvVars().
+        preStart = ''
+          umask 077
+          echo "NB_AUTH_SECRET=$(< "$CREDENTIALS_DIRECTORY/auth-secret")" > "$RUNTIME_DIRECTORY/env"
+        '';
+
+        stopIfChanged = false;
+      };
+
+      systemd.services.netbird-relay.serviceConfig.EnvironmentFile = "/run/netbird-relay/env";
+    }
+
+    (mkIf cfg.openFirewall {
+      networking.firewall = {
+        allowedTCPPorts = [ cfg.port ];
+        allowedUDPPorts = mkIf cfg.stun.enable cfg.stun.ports;
+      };
+    })
+
+    (mkIf cfg.enableNginx {
+      services.nginx = {
+        enable = true;
+
+        virtualHosts.${cfg.domain} = {
+          locations."/relay".extraConfig = ''
+            proxy_pass http://127.0.0.1:${toString cfg.port};
+            proxy_http_version 1.1;
+            proxy_set_header Upgrade $http_upgrade;
+            proxy_set_header Connection "upgrade";
+            proxy_set_header Host $host;
+            proxy_set_header X-Real-IP $remote_addr;
+            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
+            proxy_set_header X-Forwarded-Proto $scheme;
+            proxy_read_timeout 86400;
+          '';
+        };
+      };
+    })
+  ]);
+}
diff --git a/nixos/modules/services/networking/netbird/server.nix b/nixos/modules/services/networking/netbird/server.nix
index c555e5dd789e..1db7fa64c5f5 100644
--- a/nixos/modules/services/networking/netbird/server.nix
+++ b/nixos/modules/services/networking/netbird/server.nix
@@ -9,7 +9,11 @@ let
     optionalAttrs
     ;
 
-  inherit (lib.types) str;
+  inherit (lib.types)
+    nullOr
+    path
+    str
+    ;
 
   cfg = config.services.netbird.server;
 in
@@ -25,6 +29,7 @@ in
     ./coturn.nix
     ./dashboard.nix
     ./management.nix
+    ./relay.nix
     ./signal.nix
   ];
 
@@ -37,22 +42,51 @@ in
       type = str;
       description = "The domain under which the netbird server runs.";
     };
+
+    useRelay = mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Use the modern relay server instead of (or in addition to) Coturn.
+        When enabled, the relay server will be configured automatically.
+      '';
+    };
+
+    relayAuthSecretFile = mkOption {
+      type = nullOr path;
+      default = null;
+      description = ''
+        Path to the shared authentication secret for the relay server.
+        This secret must be provided when useRelay is enabled.
+        It will be used by both the relay server and management server.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.useRelay -> cfg.relayAuthSecretFile != null;
+        message = "relayAuthSecretFile must be set when useRelay is enabled";
+      }
+    ];
+
     services.netbird.server = {
       dashboard = {
         domain = mkDefault cfg.domain;
         enable = mkDefault cfg.enable;
         enableNginx = mkDefault cfg.enableNginx;
 
-        managementServer = "https://${cfg.domain}";
+        managementServer = mkDefault "https://${cfg.domain}";
       };
 
       management = {
         domain = mkDefault cfg.domain;
         enable = mkDefault cfg.enable;
         enableNginx = mkDefault cfg.enableNginx;
+        # When using relay without coturn, turnDomain still needs a value.
+        # Default to the server domain so the management config evaluates.
+        turnDomain = mkDefault cfg.domain;
       }
       // (optionalAttrs cfg.coturn.enable rec {
         turnDomain = cfg.domain;
@@ -72,6 +106,10 @@ in
             }
           ];
         };
+      })
+      // (optionalAttrs cfg.useRelay {
+        relayAddresses = mkDefault [ "rels://${cfg.domain}:443" ];
+        relaySecretFile = mkDefault cfg.relayAuthSecretFile;
       });
 
       signal = {
@@ -80,6 +118,14 @@ in
         enableNginx = mkDefault cfg.enableNginx;
       };
 
+      relay = mkIf cfg.useRelay {
+        enable = mkDefault true;
+        domain = mkDefault cfg.domain;
+        enableNginx = mkDefault cfg.enableNginx;
+        exposedAddress = mkDefault "rels://${cfg.domain}:443";
+        authSecretFile = mkDefault cfg.relayAuthSecretFile;
+      };
+
       coturn = {
         domain = mkDefault cfg.domain;
       };
