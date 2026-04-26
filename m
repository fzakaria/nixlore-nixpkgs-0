From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/prometheus-restic-exporter: Set RESTIC_CACHE_DIR correctly without broken variable expansion
Date: Sun, 26 Apr 2026 08:48:40 +0000
Message-ID: <513633.patch.9b40e85913c8@nixpkgs.nixlore.dev>
In-Reply-To: <513633@nixpkgs.nixlore.dev>
References: <513633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513633/commits/9b40e85913c8c4befd91053bfb0654aa32a5ac3b
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variable expansion inside Environment= never worked, so the cache was never used (only an empty directory was created due to CacheDirectory=).
To quote from https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Environment= : Variable expansion is not performed inside the strings and the "$" character has no special meaning.
---
 .../modules/services/monitoring/prometheus/exporters/restic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
index 79d412bf0458..7cf61b5072ef 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
@@ -158,7 +158,7 @@ in
         LISTEN_ADDRESS = cfg.listenAddress;
         LISTEN_PORT = toString cfg.port;
         REFRESH_INTERVAL = toString cfg.refreshInterval;
-        RESTIC_CACHE_DIR = "$CACHE_DIRECTORY";
+        RESTIC_CACHE_DIR = "%C/restic-exporter";
       }
       // (mapAttrs' (
         name: value: nameValuePair (rcloneAttrToOpt name) (toRcloneVal value)
