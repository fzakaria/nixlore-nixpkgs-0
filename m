From: "Agustin Mista" <agustin@mista.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/llama-cpp: fix obsolete port option warning
Date: Fri, 12 Jun 2026 19:50:12 +0000
Message-ID: <531127.patch.82ba09e2a339@nixpkgs.nixlore.dev>
In-Reply-To: <531127@nixpkgs.nixlore.dev>
References: <531127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531127/commits/82ba09e2a3394df0ba7fd7485f058fea1c074148
X-GitHub-Login: agustinmista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index c2d267a1bc98..80a6ab17b0ce 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -164,7 +164,7 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.port;
   };
 
   meta.maintainers = with lib.maintainers; [
