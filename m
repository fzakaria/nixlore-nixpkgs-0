From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/pangolin: add raw resource TCP/UDP support
Date: Tue, 17 Feb 2026 21:30:49 +0000
Message-ID: <491513.patch.8170a7d9fec6@nixpkgs.nixlore.dev>
In-Reply-To: <491513@nixpkgs.nixlore.dev>
References: <491513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491513/commits/8170a7d9fec67f9c59c44f339f83de3900b9219b
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pangolin.nix  | 55 +++++++++++++++----
 1 file changed, 45 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index f090956a8b8f..1d13ba530dec 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -139,6 +139,20 @@ in
         example = "/srv/pangolin";
         description = "Path to variable state data directory for Pangolin.";
       };
+
+      rawTCPResources = lib.mkOption {
+        type = with lib.types; listOf port;
+        default = [ ];
+        example = [ 7777 ];
+        description = "Raw TCP resources to expose for pangolin";
+      };
+
+      rawUDPResources = lib.mkOption {
+        type = with lib.types; listOf port;
+        default = [ ];
+        example = [ 25565 ];
+        description = "Raw UDP resources to expose for pangolin";
+      };
     };
     gerbil = {
       port = lib.mkOption {
@@ -177,14 +191,23 @@ in
             -> (cfg.dnsProvider != "" && config.services.traefik.environmentFiles != [ ]);
           message = "services.pangolin.dnsProvider and services.traefik.environmentFile must be provided when prefer_wildcard_cert is true.";
         }
+      ]
+      ++ [
+        {
+          assertion =
+            (cfg.rawTCPResources ++ cfg.rawUDPResources != [ ])
+            -> cfg.settings.flags.allow_raw_resources or false;
+          message = "services.pangolin.settings.flags.allow_raw_resources must be true in able to use raw resources";
+        }
       ];
 
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [
         80
         443
-      ];
-      allowedUDPPorts = [ 51820 ];
+      ]
+      ++ cfg.rawTCPResources;
+      allowedUDPPorts = [ 51820 ] ++ cfg.rawUDPResources;
     };
 
     users = {
@@ -460,14 +483,26 @@ in
             storage = "${cfg.dataDir}/config/letsencrypt/acme.json";
             caServer = "https://acme-v02.api.letsencrypt.org/directory";
           };
-        entryPoints = {
-          web.address = ":80";
-          websecure = {
-            address = ":443";
-            transport.respondingTimeouts.readTimeout = "30m";
-            http.tls.certResolver = "letsencrypt";
-          };
-        };
+        entryPoints = lib.mkMerge [
+          {
+            web.address = ":80";
+            websecure = {
+              address = ":443";
+              transport.respondingTimeouts.readTimeout = "30m";
+              http.tls.certResolver = "letsencrypt";
+            };
+          }
+          (lib.mkIf (cfg.rawTCPResources != [ ]) lib.mkMerge (
+            map (tcpPort: {
+              "tcp-${toString tcpPort}".address = ":${toString tcpPort}/tcp";
+            })
+          ))
+          (lib.mkIf (cfg.rawUDPResources != [ ]) lib.mkMerge (
+            map (udpPort: {
+              "udp-${toString udpPort}".address = ":${toString udpPort}/udp";
+            })
+          ))
+        ];
       };
       dynamic.files."pangolin".settings = {
         http = {
