From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nginx: reenable TLS session tickets
Date: Sun, 11 Oct 2026 15:44:02 +0000
Message-ID: <572861.patch.19b72a636962@nixpkgs.nixlore.dev>
In-Reply-To: <572861@nixpkgs.nixlore.dev>
References: <572861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572861/commits/19b72a636962c31fee7af552b88ee1bb71b63acb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx since 1.23.2 automatically rotates tickt encryption keys when used
with ssl_session_cache in shared memory.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7a0773e38514..7f3904fe643c 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -246,8 +246,6 @@ let
               ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";
               ssl_session_timeout 1d;
               ssl_session_cache shared:SSL:10m;
-              # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
-              ssl_session_tickets off;
               # We don't enable insecure ciphers by default, so this allows
               # clients to pick the most performant, per https://github.com/mozilla/server-side-tls/issues/260
               ssl_prefer_server_ciphers off;
