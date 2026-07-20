From: "Tanja" <git@tanja.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump proxied HTTP Version from 1.1 to 2 in Nginx
Date: Mon, 20 Jul 2026 06:39:43 +0000
Message-ID: <543721.patch.17e07509a373@nixpkgs.nixlore.dev>
In-Reply-To: <543721@nixpkgs.nixlore.dev>
References: <543721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543721/commits/17e07509a37312933141ddf2ba4782243f9809b9
X-GitHub-Login: Tanja-4732
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change Nginx recommended settings to use HTTP/2 upstream (internally to the backends) instead of HTTP/1.1
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index fe4b5e101151..d8ab3244e9da 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -260,7 +260,7 @@ let
               proxy_connect_timeout   ${cfg.proxyTimeout};
               proxy_send_timeout      ${cfg.proxyTimeout};
               proxy_read_timeout      ${cfg.proxyTimeout};
-              proxy_http_version      1.1;
+              proxy_http_version      2;
               # don't let clients close the keep-alive connection to upstream. See the nginx blog for details:
               # https://www.nginx.com/blog/avoiding-top-10-nginx-configuration-mistakes/#no-keepalives
               proxy_set_header        "Connection" "";
