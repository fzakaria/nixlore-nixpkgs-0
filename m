From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linuxPackages.mbp2018-bridge-drv: restrict to x86 linux
Date: Tue, 22 Sep 2026 11:44:34 +0000
Message-ID: <565822.patch.d0361bd7c6c7@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822/commits/d0361bd7c6c77ba392b15bbdc7d2550151b62b43
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/mbp-modules/mbp2018-bridge-drv/default.nix         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
index 0800a22c7dbe..f0fe4fe13261 100644
--- a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
+++ b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation {
     '';
     homepage = "https://github.com/MCMrARM/mbp2018-bridge-drv";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     maintainers = [ lib.maintainers.hlolli ];
     broken = kernel.kernelOlder "5.4";
   };
