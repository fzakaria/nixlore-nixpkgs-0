From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lasuite-meet: actually change default LIVEKIT_API_URL to https
Date: Wed, 30 Jul 2025 17:21:47 +0000
Message-ID: <429649.patch.f0fe00afab1d@nixpkgs.nixlore.dev>
In-Reply-To: <429649@nixpkgs.nixlore.dev>
References: <429649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429649/commits/f0fe00afab1db903d60960868798047e3af26ea1
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default should be https to prevent an insecure websocket connection, which in turn results in failed call connectivity due to mixed content blocking functionality in modern browsers.

Previous commit just changed the comment.
---
 nixos/modules/services/web-apps/lasuite-meet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index b3fe1241fb74..78629b7b03f0 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -275,7 +275,7 @@ in
 
           LIVEKIT_API_URL = mkOption {
             type = types.nullOr types.str;
-            default = if cfg.enableNginx && cfg.livekit.enable then "http://${cfg.domain}/livekit" else null;
+            default = if cfg.enableNginx && cfg.livekit.enable then "https://${cfg.domain}/livekit" else null;
             defaultText = lib.literalExpression ''
               if cfg.enableNginx && cfg.livekit.enable then
                 "https://$${cfg.domain}/livekit"
