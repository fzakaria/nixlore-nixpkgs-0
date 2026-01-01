From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxModules.vod: fix build with gcc 15
Date: Thu, 01 Jan 2026 21:37:57 +0000
Message-ID: <476041.patch.1e8a2bf1b806@nixpkgs.nixlore.dev>
In-Reply-To: <476041@nixpkgs.nixlore.dev>
References: <476041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476041/commits/1e8a2bf1b80626b14929d84d95b2e54e9fa16fc8
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 8d02ddf38bb9..8b558dcb85e8 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -1010,6 +1010,9 @@ let
             --replace-fail "MAX_CLIPS (128)" "MAX_CLIPS (1024)"
           substituteInPlace vod/subtitle/dfxp_format.c \
             --replace-fail '(!ctxt->wellFormed && !ctxt->recovery))' '!ctxt->wellFormed)'
+          # https://github.com/kaltura/nginx-vod-module/pull/1593
+          substituteInPlace ngx_http_vod_module.c \
+            --replace-fail 'ngx_http_vod_exit_process()' 'ngx_http_vod_exit_process(ngx_cycle_t *cycle)'
         '';
       };
 
