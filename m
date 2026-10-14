From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/56] nixos/fluxer: lints
Date: Wed, 14 Oct 2026 17:11:20 +0000
Message-ID: <574069.patch.d0bc73f608cd@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/d0bc73f608cd5de2df9dfb433ccfb0d3a8e8e4aa
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/fluxer/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 259262aa1424..d6475fe99f18 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -454,7 +454,7 @@ in
               secret_key.file = mkOption {
                 description = ''
                   Signing key for media proxy `/external/` URLs for third-party media
-                  (link previews, embed images and icons, GIF results). 
+                  (link previews, embed images and icons, GIF results).
 
                   Ephemeral.
                 '';
@@ -667,7 +667,9 @@ in
       nginx = {
         enable = lib.mkEnableOption "Nginx as reverse proxy for fluxer";
         virtualHost = lib.mkOption {
-          type = lib.types.submodule (import ../../web-servers/nginx/vhost-options.nix { inherit config lib; });
+          type = lib.types.submodule (
+            import ../../web-servers/nginx/vhost-options.nix { inherit config lib; }
+          );
           default = { };
           example = lib.literalExpression ''
             {
@@ -758,12 +760,12 @@ in
 
             handle /_health { respond "OK" 200 }
 
-            handle_path /api/* { 
-              reverse_proxy ${cfg.settings.internal.api_endpoint} 
+            handle_path /api/* {
+              reverse_proxy ${cfg.settings.internal.api_endpoint}
             }
 
             handle /gateway {
-              rewrite * / 
+              rewrite * /
               reverse_proxy ${cfg.settings.internal.gateway_endpoint}
             }
 
@@ -947,7 +949,7 @@ in
             -genkey \
             -noout \
             -out "$STATE_DIRECTORY/vapid_private_key.pem"
-          
+
           openssl ec \
             -in "$STATE_DIRECTORY/vapid_private_key.pem" \
             -pubout \
@@ -957,7 +959,7 @@ in
             | tr "+/" "-_" \
             | tr -d "=" \
             > "$STATE_DIRECTORY/vapid_public_key"
-          
+
           openssl ec \
             -in "$STATE_DIRECTORY/vapid_private_key.pem" \
             -outform DER 2>/dev/null \
