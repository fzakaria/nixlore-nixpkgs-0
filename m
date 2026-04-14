From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/librenms: remove mtr since it is not used anymore
Date: Tue, 14 Apr 2026 12:06:56 +0000
Message-ID: <509943.patch.ede52337adc1@nixpkgs.nixlore.dev>
In-Reply-To: <509943@nixpkgs.nixlore.dev>
References: <509943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509943/commits/ede52337adc17d164316d88bebb44a9c9a27282f
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime dependency mtr was removed among others in PR
https://github.com/librenms/librenms/pull/19131 for security reasons.
---
 nixos/modules/services/monitoring/librenms.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index db45fea66d86..1c8f2e76818b 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -735,8 +735,6 @@ in
         '';
     };
 
-    programs.mtr.enable = true;
-
     services.logrotate = {
       enable = true;
       settings."${cfg.logDir}/librenms.log" = {
