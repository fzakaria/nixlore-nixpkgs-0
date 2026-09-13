From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dhcpcd: allow chown syscall
Date: Sun, 13 Sep 2026 07:57:24 +0000
Message-ID: <562813.patch.6ceae2e7d148@nixpkgs.nixlore.dev>
In-Reply-To: <562813@nixpkgs.nixlore.dev>
References: <562813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562813/commits/6ceae2e7d148cbc5f8e5d554a0f8595104f2286f
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with v10.5.1, dhdpcd uses the chown syscall to adjust
permissions for its control socket.

See https://github.com/NetworkConfiguration/dhcpcd/pull/705 for
details.
---
 nixos/modules/services/networking/dhcpcd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 1a2a17d1756d..734b5ae9e491 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -388,6 +388,7 @@ in
           ++ lib.optionals (!cfg.allowSetuid) [
             "~@privileged"
             "~@resources"
+            "@chown"
           ];
           SystemCallArchitectures = "native";
           UMask = "0027";
