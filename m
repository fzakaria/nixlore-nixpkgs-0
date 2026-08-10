From: "d18g" <gootvilig.davidhai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/misskey: fixes for attrTag submodule docs
Date: Mon, 10 Aug 2026 15:36:49 +0000
Message-ID: <551179.patch.1e96e496b2be@nixpkgs.nixlore.dev>
In-Reply-To: <551179@nixpkgs.nixlore.dev>
References: <551179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551179/commits/1e96e496b2beedf33756e3295a108e04c3554374
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the declaration location of attributes of submodules of attrTag

(cherry picked from commit f3c771e978d358c1ceb66a694178f3794febfc09)
---
 nixos/modules/services/web-apps/misskey.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
index e02e4106a5ad..0bc4efce5261 100644
--- a/nixos/modules/services/web-apps/misskey.nix
+++ b/nixos/modules/services/web-apps/misskey.nix
@@ -231,7 +231,7 @@ in
         webserver = lib.mkOption {
           type = lib.types.attrTag {
             nginx = lib.mkOption {
-              type = lib.types.submodule (import ../web-servers/nginx/vhost-options.nix);
+              type = lib.types.submodule ../web-servers/nginx/vhost-options.nix;
               default = { };
               description = ''
                 Extra configuration for the nginx virtual host of Misskey.
@@ -240,7 +240,7 @@ in
             };
             caddy = lib.mkOption {
               type = lib.types.submodule (
-                import ../web-servers/caddy/vhost-options.nix { cfg = config.services.caddy; }
+                lib.modules.importApply ../web-servers/caddy/vhost-options.nix { cfg = config.services.caddy; }
               );
               default = { };
               description = ''
