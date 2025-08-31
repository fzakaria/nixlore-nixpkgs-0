From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: remove X-XSS-Protection
Date: Sun, 31 Aug 2025 04:33:27 +0000
Message-ID: <438799.patch.cd5c9b49a433@nixpkgs.nixlore.dev>
In-Reply-To: <438799@nixpkgs.nixlore.dev>
References: <438799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438799/commits/cd5c9b49a433e753059496f4e3b3d55f5b8afcea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/nextcloud/server/pull/53476
---
 nixos/modules/services/web-apps/nextcloud.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index eac2d9622c4e..0572b9529c04 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1531,7 +1531,6 @@ in
             index index.php index.html /index.php$request_uri;
             ${lib.optionalString (cfg.nginx.recommendedHttpHeaders) ''
               add_header X-Content-Type-Options nosniff;
-              add_header X-XSS-Protection "1; mode=block";
               add_header X-Robots-Tag "noindex, nofollow";
               add_header X-Permitted-Cross-Domain-Policies none;
               add_header X-Frame-Options sameorigin;
