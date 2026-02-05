From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/netbird: add TLS and firewall options to signal server
Date: Thu, 05 Feb 2026 18:04:01 +0000
Message-ID: <487367.patch.0d9472425b9d@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/0d9472425b9d527b05f4a96e640f31f16aa66404
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add TLS configuration (Let's Encrypt and manual cert), legacy gRPC port
for pre-v0.29 client compatibility, openFirewall option, and TLS
assertions.
---
 .../services/networking/netbird/signal.nix    | 84 ++++++++++++++++++-
 1 file changed, 82 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/signal.nix b/nixos/modules/services/networking/netbird/signal.nix
index 1c4819c0ac3c..f0d85257ba2b 100644
--- a/nixos/modules/services/networking/netbird/signal.nix
+++ b/nixos/modules/services/networking/netbird/signal.nix
@@ -13,11 +13,15 @@ let
     mkIf
     mkPackageOption
     mkOption
+    optionals
     ;
 
   inherit (lib.types)
+    bool
     listOf
     enum
+    nullOr
+    path
     port
     str
     ;
@@ -25,6 +29,7 @@ let
   inherit (utils) escapeSystemdExecArgs;
 
   cfg = config.services.netbird.server.signal;
+  stateDir = "/var/lib/netbird-signal";
 in
 
 {
@@ -52,6 +57,41 @@ in
       description = "Internal port of the metrics server.";
     };
 
+    tls = {
+      enable = mkEnableOption "TLS for the signal server";
+
+      letsencrypt = {
+        domain = mkOption {
+          type = nullOr str;
+          default = null;
+          description = ''
+            Domain for automatic Let's Encrypt certificate.
+            When set, the signal server will automatically obtain and renew certificates.
+          '';
+        };
+      };
+
+      certFile = mkOption {
+        type = nullOr path;
+        default = null;
+        description = "Path to the TLS certificate file.";
+      };
+
+      certKey = mkOption {
+        type = nullOr path;
+        default = null;
+        description = "Path to the TLS certificate key file.";
+      };
+    };
+
+    openFirewall = mkOption {
+      type = bool;
+      default = false;
+      description = ''
+        Whether to open the signal server port in the firewall.
+      '';
+    };
+
     extraOptions = mkOption {
       type = listOf str;
       default = [ ];
@@ -79,11 +119,32 @@ in
         assertion = cfg.port != cfg.metricsPort;
         message = "The primary listen port cannot be the same as the listen port for the metrics endpoint";
       }
+      {
+        assertion =
+          cfg.tls.enable
+          -> (cfg.tls.letsencrypt.domain != null || (cfg.tls.certFile != null && cfg.tls.certKey != null));
+        message = "When TLS is enabled, either letsencrypt.domain or both certFile and certKey must be set";
+      }
+      {
+        assertion = cfg.tls.certFile != null -> cfg.tls.certKey != null;
+        message = "certKey must be set when certFile is set";
+      }
+      {
+        assertion = cfg.tls.certKey != null -> cfg.tls.certFile != null;
+        message = "certFile must be set when certKey is set";
+      }
     ];
 
     systemd.services.netbird-signal = {
+      description = "The signal server for Netbird, a wireguard VPN";
+      documentation = [ "https://netbird.io/docs/" ];
+
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      restartTriggers = [
+        cfg.port
+        cfg.logLevel
+      ];
 
       serviceConfig = {
         ExecStart = escapeSystemdExecArgs (
@@ -103,13 +164,28 @@ in
             "--log-level"
             cfg.logLevel
           ]
+          # TLS options
+          ++ optionals (cfg.tls.letsencrypt.domain != null) [
+            "--letsencrypt-domain"
+            cfg.tls.letsencrypt.domain
+          ]
+          ++ optionals (cfg.tls.certFile != null) [
+            "--cert-file"
+            cfg.tls.certFile
+          ]
+          ++ optionals (cfg.tls.certKey != null) [
+            "--cert-key"
+            cfg.tls.certKey
+          ]
           ++ cfg.extraOptions
         );
 
         Restart = "always";
         RuntimeDirectory = "netbird-signal";
+        RuntimeDirectoryMode = "0750";
         StateDirectory = "netbird-signal";
-        WorkingDirectory = "/var/lib/netbird-signal";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = stateDir;
 
         # hardening
         LockPersonality = true;
@@ -124,7 +200,7 @@ in
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
-        ProtectSystem = true;
+        ProtectSystem = "strict";
         RemoveIPC = true;
         RestrictNamespaces = true;
         RestrictRealtime = true;
@@ -134,6 +210,10 @@ in
       stopIfChanged = false;
     };
 
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
     services.nginx = mkIf cfg.enableNginx {
       enable = true;
 
