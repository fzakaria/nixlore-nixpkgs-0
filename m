From: "Matthew Donoughe" <mdonoughe@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale-auth: fix hang on request body
Date: Thu, 14 May 2026 05:35:42 +0000
Message-ID: <520010.patch.9c5fc25d723e@nixpkgs.nixlore.dev>
In-Reply-To: <520010@nixpkgs.nixlore.dev>
References: <520010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520010/commits/9c5fc25d723ec6374a05a9e4dbfd00ff353b2c41
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/tailscale-auth.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
index ffa5dede1194..bde0f04ff8a3 100644
--- a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
+++ b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
@@ -72,6 +72,10 @@ in
 
           proxy_pass http://unix:${cfgAuth.socketPath};
           proxy_pass_request_body off;
+          # Upstream does not unset Content-Length, but nginx documentation says to do this when discarding the request body,
+          # and failure to do this may cause requests with request bodies to hang.
+          # https://docs.nginx.com/nginx/admin-guide/security-controls/configuring-subrequest-authentication/#configuring-nginx-and-nginx-plus
+          proxy_set_header Content-Length "";
 
           # Upstream uses $http_host here, but we are using gixy to check nginx configurations
           # gixy wants us to use $host: https://github.com/yandex/gixy/blob/master/docs/en/plugins/hostspoofing.md
