From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/librenms: add gnused to PATH
Date: Tue, 25 Nov 2025 15:37:51 +0000
Message-ID: <464964.patch.62ac637e6473@nixpkgs.nixlore.dev>
In-Reply-To: <464964@nixpkgs.nixlore.dev>
References: <464964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464964/commits/62ac637e6473774ef6e05c03f3e8fabfabe02940
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42247bad468ec55a5220d421716a4d96dc67a228)
---
 nixos/modules/services/monitoring/librenms.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index c744ca2e4666..024a570ea42c 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -641,6 +641,8 @@ in
       script = ''
         set -euo pipefail
 
+        PATH=$PATH:${lib.makeBinPath (with pkgs; [ gnused ])}
+
         # config setup
         ln -sf ${configFile} ${cfg.dataDir}/config.php
         ${pkgs.envsubst}/bin/envsubst -i ${configJson} -o ${cfg.dataDir}/config.json
@@ -659,8 +661,8 @@ in
           echo "" >> ${cfg.dataDir}/.env
         else
           # .env file already exists --> only update database and cache config
-          ${pkgs.gnused}/bin/sed -i /^DB_/d ${cfg.dataDir}/.env
-          ${pkgs.gnused}/bin/sed -i /^CACHE_DRIVER/d ${cfg.dataDir}/.env
+          sed -i /^DB_/d ${cfg.dataDir}/.env
+          sed -i /^CACHE_DRIVER/d ${cfg.dataDir}/.env
         fi
         ${lib.optionalString (cfg.useDistributedPollers || cfg.distributedPoller.enable) ''
           echo "CACHE_DRIVER=memcached" >> ${cfg.dataDir}/.env
