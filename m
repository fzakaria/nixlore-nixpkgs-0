From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/netbox: increase start timeout
Date: Tue, 28 Apr 2026 19:48:23 +0000
Message-ID: <514527.patch.9bdc55cfb71d@nixpkgs.nixlore.dev>
In-Reply-To: <514527@nixpkgs.nixlore.dev>
References: <514527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514527/commits/9bdc55cfb71dc8a74c57ec4bc97d024c6c799a84
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service kept failing on my machine when running the test,
which means it would propaply fail on a potato machine,
and we should be nice to potatoes!
---
 nixos/modules/services/web-apps/netbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index d380ab60bc41..65f761373cda 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -393,7 +393,7 @@ in
                 ${lib.concatStringsSep " " cfg.gunicornArgs}
             '';
             PrivateTmp = true;
-            TimeoutStartSec = lib.mkDefault "5min";
+            TimeoutStartSec = lib.mkDefault "10min";
           };
         };
 
