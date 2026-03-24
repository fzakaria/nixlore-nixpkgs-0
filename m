From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: Use new Artisan Console Command
Date: Tue, 24 Mar 2026 22:10:08 +0000
Message-ID: <503180.patch.7dfab0e1380d@nixpkgs.nixlore.dev>
In-Reply-To: <503180@nixpkgs.nixlore.dev>
References: <503180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503180/commits/7dfab0e1380d912406e2b740aa05715a8cf8e6cb
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/librenms/librenms/pull/18388/, rrdstep.php was
moved to an Artisan Console Command, so we need to update the script in
librenms-setup to use this new command since the older php script
doesn't exist anymore.
---
 nixos/modules/services/monitoring/librenms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 497cd38a4b09..db45fea66d86 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -705,7 +705,7 @@ in
           # convert rrd files when the oneMinutePolling option is changed
           OLD_ENABLED=$(cat ${cfg.dataDir}/one_minute_enabled)
           if [[ $OLD_ENABLED != "${lib.boolToString cfg.enableOneMinutePolling}" ]]; then
-            ${package}/scripts/rrdstep.php -h all
+            ${artisanWrapper}/bin/librenms-artisan maintenance:rrd-step all
             echo "${lib.boolToString cfg.enableOneMinutePolling}" > ${cfg.dataDir}/one_minute_enabled
           fi
 
