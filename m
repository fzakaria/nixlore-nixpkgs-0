From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/netbird: add relay metricsPort, default to 9091
Date: Thu, 05 Feb 2026 18:04:08 +0000
Message-ID: <487367.patch.88ca1dea04c6@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/88ca1dea04c61683d2f389325a10983ca2ea1515
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both relay and management servers default to port 9090 for metrics,
causing a bind conflict when colocated. Add an explicit metricsPort
option to the relay module defaulting to 9091.
---
 .../modules/services/networking/netbird/relay.nix  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
index 6ecaf6383040..a054e71360f3 100644
--- a/nixos/modules/services/networking/netbird/relay.nix
+++ b/nixos/modules/services/networking/netbird/relay.nix
@@ -112,6 +112,16 @@ in
       description = "Domain name for nginx virtual host configuration.";
     };
 
+    metricsPort = mkOption {
+      type = port;
+      default = 9091;
+      description = ''
+        Port for the relay metrics endpoint.
+        Defaults to 9091 to avoid conflict with the management server's
+        metrics port (9090).
+      '';
+    };
+
     extraOptions = mkOption {
       type = listOf str;
       default = [ ];
@@ -161,6 +171,10 @@ in
                 "--log-file"
                 "console"
               ]
+              ++ [
+                "--metrics-port"
+                (toString cfg.metricsPort)
+              ]
               ++ optionals cfg.stun.enable [
                 "--enable-stun"
                 "--stun-ports"
