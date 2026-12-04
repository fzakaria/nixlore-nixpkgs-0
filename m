From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: prefer P-384 over X25519 and P-256
Date: Fri, 04 Dec 2026 16:53:02 +0000
Message-ID: <597565.patch.d2bd227e7afb@nixpkgs.nixlore.dev>
In-Reply-To: <597565@nixpkgs.nixlore.dev>
References: <597565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597565/commits/d2bd227e7afb788a236296ac9c93e3c6c646bee2
X-GitHub-Login: nixpkgs-ci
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
index f858f5c926b6..9cff45b1df2d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -245,7 +245,7 @@ let
             ${optionalString cfg.recommendedTlsSettings ''
               # Consider https://configurator.tlsref.org/#server=nginx&config=intermediate as the lower bound
 
-              ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";
+              ssl_conf_command Groups "X25519MLKEM768:P-384:X25519:P-256";
 
               # Allow clients to choose the most performant ciphersuite from our safe allowlist
               # https://github.com/mozilla/server-side-tls/issues/260
