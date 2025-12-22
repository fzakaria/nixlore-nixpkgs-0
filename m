From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/peering-manager: replace grab_prefixes with get_irr_data
Date: Mon, 22 Dec 2025 15:07:51 +0000
Message-ID: <473314.patch.40d2be94285c@nixpkgs.nixlore.dev>
In-Reply-To: <473314@nixpkgs.nixlore.dev>
References: <473314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473314/commits/40d2be94285c4c80d1107675594f99ca1583b2ab
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grab_prefixes command is deprecated and got replaced with
get_irr_data. While grab_prefixes still works, it is deprecated and will
be removed in a future version.

https://peering-manager.readthedocs.io/en/v1.10.1/integrations/irr-prefixes/#settings
---
 nixos/modules/services/web-apps/peering-manager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
index 40533ae760e1..31ee369dc4c0 100644
--- a/nixos/modules/services/web-apps/peering-manager.nix
+++ b/nixos/modules/services/web-apps/peering-manager.nix
@@ -350,7 +350,7 @@ in
           after = [ "peering-manager.service" ];
           serviceConfig = {
             Type = "oneshot";
-            ExecStart = "${pkg}/bin/peering-manager grab_prefixes";
+            ExecStart = "${pkg}/bin/peering-manager get_irr_data";
           };
         };
 
