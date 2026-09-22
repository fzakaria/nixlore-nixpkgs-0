From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxPackages.msi-ec: restrict to x86 linux
Date: Tue, 22 Sep 2026 11:44:33 +0000
Message-ID: <565822.patch.a332a4df61c6@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822/commits/a332a4df61c6afeed8de0ec4c9f9423c120c3063
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/msi-ec/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
index 81d2930a622d..0ecdc90da405 100644
--- a/pkgs/os-specific/linux/msi-ec/default.nix
+++ b/pkgs/os-specific/linux/msi-ec/default.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation {
     homepage = "https://github.com/BeardOverflow/msi-ec";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.m1dugh ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     broken = kernel.kernelOlder "6.5";
   };
 }
