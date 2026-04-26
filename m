From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-restic-exporter: Add services.prometheus.exporters.restic.cacheDirectory option
Date: Sun, 26 Apr 2026 08:48:41 +0000
Message-ID: <513633.patch.b5185edd8f1f@nixpkgs.nixlore.dev>
In-Reply-To: <513633@nixpkgs.nixlore.dev>
References: <513633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513633/commits/b5185edd8f1f29726392883efd442b1f7c162c43
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters/restic.nix       | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
index 7cf61b5072ef..b9c8f46a5780 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
@@ -125,6 +125,14 @@ in
         :::
       '';
     };
+
+    cacheDirectory = mkOption {
+      type = types.str;
+      default = "restic-exporter";
+      description = ''
+        The directory where restic will store cache data below /var/cache.
+      '';
+    };
   };
 
   serviceOpts = {
@@ -140,7 +148,7 @@ in
         ${concatStringsSep " \\\n  " cfg.extraFlags}
     '';
     serviceConfig = {
-      CacheDirectory = "restic-exporter";
+      CacheDirectory = cfg.cacheDirectory;
       EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
       LoadCredential = [
         "RESTIC_PASSWORD_FILE:${cfg.passwordFile}"
@@ -158,7 +166,7 @@ in
         LISTEN_ADDRESS = cfg.listenAddress;
         LISTEN_PORT = toString cfg.port;
         REFRESH_INTERVAL = toString cfg.refreshInterval;
-        RESTIC_CACHE_DIR = "%C/restic-exporter";
+        RESTIC_CACHE_DIR = "%C/${cfg.cacheDirectory}";
       }
       // (mapAttrs' (
         name: value: nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
