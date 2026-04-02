From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grocy: enforce data directory presence
Date: Thu, 02 Apr 2026 15:35:48 +0000
Message-ID: <506041.patch.4c039ca0e6cf@nixpkgs.nixlore.dev>
In-Reply-To: <506041@nixpkgs.nixlore.dev>
References: <506041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506041/commits/4c039ca0e6cf21d26838862f6d8266874aabc002
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of mounted directories, systemd needs to know that this
script depends on this path to add the adequate dependency.

(cherry picked from commit 10183441d061a972f33975746fc78f49d439eaa6)
---
 nixos/modules/services/web-apps/grocy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index ce5be95ce6f3..cc501947384d 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -169,6 +169,7 @@ in
     systemd.services.grocy-setup = {
       wantedBy = [ "multi-user.target" ];
       before = [ "phpfpm-grocy.service" ];
+      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
       script = ''
         rm -rf ${cfg.dataDir}/viewcache/*
       '';
