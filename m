From: "Dustin Sweigart" <dustin@swigg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/technitium-dns-server: set WorkingDirectory on systemd service
Date: Sun, 09 Aug 2026 16:36:13 +0000
Message-ID: <550847.patch.d010f50785de@nixpkgs.nixlore.dev>
In-Reply-To: <550847@nixpkgs.nixlore.dev>
References: <550847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550847/commits/d010f50785deae6310262dc9228d1e1f4f2af5b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 411a1103c35271443e93fe440c1fe22aad7099ad)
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
