From: "Dustin Sweigart" <dustin@swigg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/technitium-dns-server: set WorkingDirectory on systemd service
Date: Fri, 17 Jul 2026 00:57:34 +0000
Message-ID: <542763.patch.411a1103c352@nixpkgs.nixlore.dev>
In-Reply-To: <542763@nixpkgs.nixlore.dev>
References: <542763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542763/commits/411a1103c35271443e93fe440c1fe22aad7099ad
X-GitHub-Login: dustins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/technitium-dns-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
index 32aa247989aa..acb87e860978 100644
--- a/nixos/modules/services/networking/technitium-dns-server.nix
+++ b/nixos/modules/services/networking/technitium-dns-server.nix
@@ -66,6 +66,7 @@ in
 
         StateDirectory = "technitium-dns-server";
         LogsDirectory = "technitium";
+        WorkingDirectory = "%S/technitium-dns-server";
 
         Restart = "always";
         RestartSec = 10;
