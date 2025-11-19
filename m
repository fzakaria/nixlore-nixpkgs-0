From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/librenms: do not erase variable beginning with CACHE_DRIVER
Date: Wed, 19 Nov 2025 23:53:21 +0000
Message-ID: <463326.patch.a5ad39852d6d@nixpkgs.nixlore.dev>
In-Reply-To: <463326@nixpkgs.nixlore.dev>
References: <463326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463326/commits/a5ad39852d6d42ec85efd920b0a8eaad663edf1f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/librenms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 5f7031d1b455..86f33143d27b 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -669,7 +669,7 @@ in
             # .env file already exists --> only update database and cache config
             sed -i /^APP_URL=/d ${cfg.dataDir}/.env
             sed -i /^DB_/d ${cfg.dataDir}/.env
-            sed -i /^CACHE_DRIVER/d ${cfg.dataDir}/.env
+            sed -i /^CACHE_DRIVER=/d ${cfg.dataDir}/.env
           fi
           ${lib.optionalString (cfg.useDistributedPollers || cfg.distributedPoller.enable) ''
             echo "CACHE_DRIVER=memcached" >> ${cfg.dataDir}/.env
