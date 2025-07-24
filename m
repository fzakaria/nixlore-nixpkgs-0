From: "Bach Nguyen" <root.bachnc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/cloudflared-service: clean redundant names
Date: Thu, 24 Jul 2025 05:05:51 +0000
Message-ID: <427964.patch.770fd2a4c683@nixpkgs.nixlore.dev>
In-Reply-To: <427964@nixpkgs.nixlore.dev>
References: <427964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427964/commits/770fd2a4c68386b20420e243e113fc575b15271e
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 3be151b7898a..34c1e2afdfb9 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -366,7 +366,7 @@ in
         after = [ "cloudflared-tunnel-${name}.service" ];
         unitConfig.StopWhenUnneeded = true;
       }
-    ) config.services.cloudflared.tunnels;
+    ) cfg.tunnels;
 
     systemd.services = lib.mapAttrs' (
       name: tunnel:
@@ -446,7 +446,7 @@ in
           TUNNEL_TRANSPORT_PROTOCOL = tunnel.protocol;
         };
       }
-    ) config.services.cloudflared.tunnels;
+    ) cfg.tunnels;
   };
 
   meta.maintainers = with lib.maintainers; [
