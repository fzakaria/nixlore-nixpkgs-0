From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dhcpcd: allow chown syscall
Date: Sat, 21 Nov 2026 13:46:40 +0000
Message-ID: <591315.patch.4b9989092501@nixpkgs.nixlore.dev>
In-Reply-To: <591315@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315/commits/4b9989092501333c98565bdc596b95df8bc01bd1
X-GitHub-Login: ostermayer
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
