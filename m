From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.drbd: mark as not broken
Date: Sun, 09 Aug 2026 00:35:44 +0000
Message-ID: <550655.patch.261384150d9d@nixpkgs.nixlore.dev>
In-Reply-To: <550655@nixpkgs.nixlore.dev>
References: <550655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550655/commits/261384150d9d310bd611500735128461788c10a9
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was marked as universally broken for 6.18, but builds+works fine now
---
 pkgs/by-name/dr/drbd/driver.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/dr/drbd/driver.nix b/pkgs/by-name/dr/drbd/driver.nix
index e070dc184290..7a822c170d2a 100644
--- a/pkgs/by-name/dr/drbd/driver.nix
+++ b/pkgs/by-name/dr/drbd/driver.nix
@@ -56,6 +56,5 @@ stdenv.mkDerivation (finalAttrs: {
       DRBD is a software-based, shared-nothing, replicated storage solution
       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
     '';
-    broken = kernel.kernelOlder "6.19" && kernel.kernelAtLeast "6.18";
   };
 })
