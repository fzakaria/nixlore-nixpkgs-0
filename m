From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: refresh TLS Groups and prefer server order
Date: Sun, 06 Dec 2026 20:18:23 +0000
Message-ID: <598444.patch.803842c58421@nixpkgs.nixlore.dev>
In-Reply-To: <598444@nixpkgs.nixlore.dev>
References: <598444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598444/commits/803842c584213da9b421fcc6167a651ac409c833
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces the remaining key exchanges from RFC 10024 and offers
them as fallbacks in the highest tier we offer. Next we prioritize EC384
and EC512 before we offer the remaining compat for EC256.

Reenables server preference, which is a mis-nomer, as it affects ciphers,
signatures and curves/groups all the same.

The rationale for the order of the hybrids is that X25519MLKEM768 is
recommended per RFC10024 while the SecP256r1/SecP384r1 are not. This may
may need to be revisited down the line.
---
 nixos/modules/services/web-servers/nginx/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9cff45b1df2d..2e99cfbf73b4 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -245,11 +245,10 @@ let
             ${optionalString cfg.recommendedTlsSettings ''
               # Consider https://configurator.tlsref.org/#server=nginx&config=intermediate as the lower bound
 
-              ssl_conf_command Groups "X25519MLKEM768:P-384:X25519:P-256";
+              ssl_conf_command Groups "X25519MLKEM768:SecP256r1MLKEM768:SecP384r1MLKEM1024 / P-384:P-521 / X25519:P-256";
 
-              # Allow clients to choose the most performant ciphersuite from our safe allowlist
-              # https://github.com/mozilla/server-side-tls/issues/260
-              ssl_prefer_server_ciphers off;
+              # While we allow EC256 key exchanges, prefer server cipher order and deprioritize them.
+              ssl_prefer_server_ciphers on;
 
               # Support TLS session resumption (cache and tickets)
               ssl_session_cache shared:SSL:10m; # ~40k sessions
