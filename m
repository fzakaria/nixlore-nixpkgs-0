From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: prefer P-384 over X25519 and P-256
Date: Fri, 04 Dec 2026 21:08:26 +0000
Message-ID: <597656.patch.b9e47e83662b@nixpkgs.nixlore.dev>
In-Reply-To: <597656@nixpkgs.nixlore.dev>
References: <597656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597656/commits/b9e47e83662bfb1ca6a2435313626c19abb28b9d
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mozilla just issued this statement with guidance that we should follow
on the server side, too.

> We will continue to prefer X25519MLKEM768 where possible, but promote
> the use of the stronger P-384 elliptic curve ahead of X25519 and P-256
> where hybrid PQ is unavailable.

They also say

> We’ll be reconfiguring the key shares Firefox offers.

which means they'll send a P-384 key share, which we should prefer to
reduce round-trip time.

https://blog.mozilla.org/en/mozilla/post-quantum-transition/

(cherry picked from commit aeb32216f4f88185c60a8f7375a4f52ac94c888d)
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 41299f79fe7b..f2fced36681a 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -215,7 +215,7 @@ let
             ${optionalString cfg.recommendedTlsSettings ''
               # Consider https://ssl-config.mozilla.org/#server=nginx&config=intermediate as the lower bound
 
-              ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";
+              ssl_conf_command Groups "X25519MLKEM768:P-384:X25519:P-256";
               ssl_session_timeout 1d;
               ssl_session_cache shared:SSL:10m;
               # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
