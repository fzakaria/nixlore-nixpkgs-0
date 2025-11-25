From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/librenms: do not erase variable beginning with CACHE_DRIVER
Date: Tue, 25 Nov 2025 15:37:53 +0000
Message-ID: <464964.patch.141913797672@nixpkgs.nixlore.dev>
In-Reply-To: <464964@nixpkgs.nixlore.dev>
References: <464964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464964/commits/141913797672ad446018089af6ab4b98beb33787
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5ad39852d6d42ec85efd920b0a8eaad663edf1f)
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
