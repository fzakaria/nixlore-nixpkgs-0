From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard: fix misleading preShutdown/postShutdown option examples
Date: Fri, 25 Jul 2025 10:32:59 +0000
Message-ID: <428279.patch.3a5e1186ebed@nixpkgs.nixlore.dev>
In-Reply-To: <428279@nixpkgs.nixlore.dev>
References: <428279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428279/commits/3a5e1186ebedaf5c3c5708c085e84db8403ec0f3
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 7d266d483fb1..4777607fb3bd 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -101,7 +101,7 @@ let
         };
 
         preShutdown = mkOption {
-          example = literalExpression ''"''${pkgs.iproute2}/bin/ip netns del foo"'';
+          example = literalExpression ''"''${pkgs.wireguard-tools}/bin/wg show all transfer"'';
           default = "";
           type = with types; coercedTo (listOf str) (concatStringsSep "\n") lines;
           description = ''
@@ -110,7 +110,7 @@ let
         };
 
         postShutdown = mkOption {
-          example = literalExpression ''"''${pkgs.openresolv}/bin/resolvconf -d wg0"'';
+          example = literalExpression ''"''${pkgs.iproute2}/bin/ip netns del foo"'';
           default = "";
           type = with types; coercedTo (listOf str) (concatStringsSep "\n") lines;
           description = "Commands called after shutting down the interface.";
