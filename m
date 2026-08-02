From: "podocarp" <xdjiaxd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-exporters: add speedtest timeout option
Date: Sun, 02 Aug 2026 02:34:17 +0000
Message-ID: <548297.patch.191e803d79f0@nixpkgs.nixlore.dev>
In-Reply-To: <548297@nixpkgs.nixlore.dev>
References: <548297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548297/commits/191e803d79f08337140e878747003f880fae9f7b
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters/speedtest.nix        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix b/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
index 143cda300096..bb2c3e34256d 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
@@ -34,6 +34,14 @@ in
         If the configured serverID is unavailable, fall back to the closest available server.
       '';
     };
+
+    timeout = mkOption {
+      type = types.ints.positive;
+      default = 60;
+      description = ''
+        Request timeout in seconds for the execution of the speedtest.
+      '';
+    };
   };
 
   serviceOpts = {
@@ -43,6 +51,7 @@ in
           -listen-address ${cfg.listenAddress} \
           -port ${toString cfg.port} \
           -server_id ${toString cfg.serverID} \
+          -timeout ${toString cfg.timeout} \
           ${optionalString cfg.serverFallback "-server_fallback"} \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
