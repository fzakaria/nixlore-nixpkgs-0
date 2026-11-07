From: "Thejesh" <35212698+thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/duckdns: verify TLS certificates
Date: Sat, 07 Nov 2026 21:11:55 +0000
Message-ID: <584697.patch.e9a0e3792888@nixpkgs.nixlore.dev>
In-Reply-To: <584697@nixpkgs.nixlore.dev>
References: <584697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584697/commits/e9a0e379288847e74e5cd7981266c6dc87492fca
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl was called with -k, so the DuckDNS token was sent without
checking the server certificate and could be captured by anyone able
to intercept the connection. NixOS provides a CA bundle at the path
curl uses by default, so verification works without extra setup.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/misc/duckdns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
index bf746595a093..e33b76b9b1af 100644
--- a/nixos/modules/services/misc/duckdns.nix
+++ b/nixos/modules/services/misc/duckdns.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.duckdns;
   duckdns = pkgs.writeShellScriptBin "duckdns" ''
-    DRESPONSE=$(curl -sS --max-time 60 --no-progress-meter -k -K- <<< "url = \"https://www.duckdns.org/update?verbose=true&domains=$DUCKDNS_DOMAINS&token=$DUCKDNS_TOKEN&ip=\"")
+    DRESPONSE=$(curl -sS --max-time 60 --no-progress-meter -K- <<< "url = \"https://www.duckdns.org/update?verbose=true&domains=$DUCKDNS_DOMAINS&token=$DUCKDNS_TOKEN&ip=\"")
     IPV4=$(echo "$DRESPONSE" | awk 'NR==2')
     IPV6=$(echo "$DRESPONSE" | awk 'NR==3')
     RESPONSE=$(echo "$DRESPONSE" | awk 'NR==1')
