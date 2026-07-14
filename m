From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/xandikos: use nginx/vhost-options.nix
Date: Tue, 14 Jul 2026 22:03:21 +0000
Message-ID: <541968.patch.d80b473ba40b@nixpkgs.nixlore.dev>
In-Reply-To: <541968@nixpkgs.nixlore.dev>
References: <541968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541968/commits/d80b473ba40b4ae4fafe22cff04142974d39743b
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/xandikos.nix  | 145 +++++++++---------
 1 file changed, 73 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index 908107a259a9..8905464c7605 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  options,
   ...
 }:
 
@@ -11,7 +12,6 @@ let
   cfg = config.services.xandikos;
 in
 {
-
   options = {
     services.xandikos = {
       enable = mkEnableOption "Xandikos CalDAV and CardDAV server";
@@ -57,89 +57,90 @@ in
         '';
       };
 
+      domain = mkOption {
+        type = types.nullOr types.str;
+        description = ''
+          If non-null, enables an nginx reverse proxy virtual host at this FQDN for xandikos.
+        '';
+        example = "xandikos.example.com";
+      };
+
       nginx = mkOption {
+        type = submodule {
+          imports = [
+            ../web-servers/nginx/vhost-options.nix
+            ../../misc/assertions.nix
+            (mkRemovedOptionModule [
+              "enable"
+            ] "Set ${options.services.xandikos.domain} to null if you want to disable the nginx integration.")
+            (mkRemovedOptionModule [ "hostName" ] "Set ${options.services.xandikos.domain} instead.")
+          ];
+        };
         default = { };
         description = ''
           Configuration for nginx reverse proxy.
         '';
-
-        type = types.submodule {
-          options = {
-            enable = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                Configure the nginx reverse proxy settings.
-              '';
-            };
-
-            hostName = mkOption {
-              type = types.str;
-              description = ''
-                The hostname use to setup the virtualhost configuration
-              '';
-            };
-          };
-        };
       };
-
     };
-
   };
 
   meta.maintainers = with lib.maintainers; [ _0x4A6F ];
 
-  config = mkIf cfg.enable (mkMerge [
-    {
-
-      systemd.services.xandikos = {
-        description = "A Simple Calendar and Contact Server";
-        after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-
-        serviceConfig = {
-          User = "xandikos";
-          Group = "xandikos";
-          DynamicUser = "yes";
-          RuntimeDirectory = "xandikos";
-          StateDirectory = "xandikos";
-          StateDirectoryMode = "0700";
-          PrivateDevices = true;
-          # Sandboxing
-          CapabilityBoundingSet = "CAP_NET_RAW CAP_NET_ADMIN";
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          PrivateTmp = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectControlGroups = true;
-          RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_PACKET AF_NETLINK";
-          RestrictNamespaces = true;
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          ExecStart = ''
-            ${cfg.package}/bin/xandikos \
-              --directory /var/lib/xandikos \
-              --listen-address ${cfg.address} \
-              --port ${toString cfg.port} \
-              --route-prefix ${cfg.routePrefix} \
-              ${lib.concatStringsSep " " cfg.extraOptions}
-          '';
-        };
+  config = mkIf cfg.enable {
+    systemd.services.xandikos = {
+      description = "A Simple Calendar and Contact Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = "xandikos";
+        Group = "xandikos";
+        DynamicUser = "yes";
+        RuntimeDirectory = "xandikos";
+        StateDirectory = "xandikos";
+        StateDirectoryMode = "0700";
+        PrivateDevices = true;
+        # Sandboxing
+        CapabilityBoundingSet = "CAP_NET_RAW CAP_NET_ADMIN";
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_PACKET AF_NETLINK";
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        ExecStart = ''
+          ${cfg.package}/bin/xandikos \
+            --directory /var/lib/xandikos \
+            --listen-address ${cfg.address} \
+            --port ${toString cfg.port} \
+            --route-prefix ${cfg.routePrefix} \
+            ${lib.concatStringsSep " " cfg.extraOptions}
+        '';
       };
-    }
+    };
 
-    (mkIf cfg.nginx.enable {
-      services.nginx = {
-        enable = true;
-        virtualHosts."${cfg.nginx.hostName}" = {
-          locations."/" = {
-            proxyPass = "http://${cfg.address}:${toString cfg.port}/";
+    services.nginx = mkIf (cfg.domain != null) {
+      enable = lib.mkDefault true;
+      virtualHosts."${cfg.domain}" = mkMerge [
+        (removeAttrs cfg.nginx [
+          "enable"
+          "hostName"
+          "assertions"
+          "warnings"
+        ])
+        {
+          locations."${cfg.routePrefix}" = {
+            proxyPass = mkDefault "http://${cfg.address}:${toString cfg.port}/";
+            recommendedProxySettings = mkDefault true;
           };
-        };
-      };
-    })
-  ]);
+        }
+      ];
+    };
+  };
 }
