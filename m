From: "Alan Norbauer" <alan@norbauer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: fix coturn TURN port for UDP
Date: Fri, 27 Mar 2026 00:10:31 +0000
Message-ID: <503897.patch.deff67ea124f@nixpkgs.nixlore.dev>
In-Reply-To: <503897@nixpkgs.nixlore.dev>
References: <503897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503897/commits/deff67ea124ff626f313eeeff7d53f3cb8e18937
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird/server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird/server.nix b/nixos/modules/services/networking/netbird/server.nix
index aa3127f1d67b..d5f6ebda2bb5 100644
--- a/nixos/modules/services/networking/netbird/server.nix
+++ b/nixos/modules/services/networking/netbird/server.nix
@@ -56,7 +56,7 @@ in
       }
       // (optionalAttrs cfg.coturn.enable rec {
         turnDomain = cfg.domain;
-        turnPort = config.services.coturn.tls-listening-port;
+        turnPort = config.services.coturn.listening-port;
         # We cannot merge a list of attrsets so we have to redefine the whole list
         settings = {
           TURNConfig.Turns = mkDefault [
