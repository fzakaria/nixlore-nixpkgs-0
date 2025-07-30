From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/lasuite-meet: change default LIVEKIT_API_URL to https
Date: Wed, 30 Jul 2025 17:21:46 +0000
Message-ID: <429649.patch.8c3ab10ff0a5@nixpkgs.nixlore.dev>
In-Reply-To: <429649@nixpkgs.nixlore.dev>
References: <429649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429649/commits/8c3ab10ff0a522e02cc9ee3cce18561f73f5c0b3
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default should be https to prevent an insecure websocket connection, which in turn results in failed call connectivity due to mixed content blocking functionality in modern browsers.
---
 nixos/modules/services/web-apps/lasuite-meet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index c1f1007c2886..b3fe1241fb74 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -278,7 +278,7 @@ in
             default = if cfg.enableNginx && cfg.livekit.enable then "http://${cfg.domain}/livekit" else null;
             defaultText = lib.literalExpression ''
               if cfg.enableNginx && cfg.livekit.enable then
-                "http://$${cfg.domain}/livekit"
+                "https://$${cfg.domain}/livekit"
               else
                 null
             '';
