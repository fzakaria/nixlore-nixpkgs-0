From: "byte-sized-emi" <emilia.git@byte-sized.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cloudflared: remove warp-routing option
Date: Sun, 22 Feb 2026 16:50:46 +0000
Message-ID: <493082.patch.62c94d86c6c3@nixpkgs.nixlore.dev>
In-Reply-To: <493082@nixpkgs.nixlore.dev>
References: <493082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493082/commits/62c94d86c6c37bfc4e47a2a6bcc516380e8cc585
X-GitHub-Login: byte-sized-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option was removed from cloudflared in the 2023.9.0 release
(https://github.com/cloudflare/cloudflared/blob/master/CHANGES.md#202390)
---
 nixos/modules/services/networking/cloudflared.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index e2691d0b03e6..ed7a598bebee 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -277,18 +277,6 @@ in
                 '';
               };
 
-              warp-routing = {
-                enabled = lib.mkOption {
-                  type = with lib.types; nullOr bool;
-                  default = null;
-                  description = ''
-                    Enable warp routing.
-
-                    See [Connect from WARP to a private network on Cloudflare using Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/tutorials/warp-to-tunnel/).
-                  '';
-                };
-              };
-
               edgeIPVersion = lib.mkOption {
                 type = lib.types.enum [
                   "auto"
