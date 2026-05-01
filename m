From: "birkb" <github-001@beancloud.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd driver: 9.2.16 -> 9.3.2
Date: Fri, 01 May 2026 18:24:50 +0000
Message-ID: <515561.patch.fc5edf011d51@nixpkgs.nixlore.dev>
In-Reply-To: <515561@nixpkgs.nixlore.dev>
References: <515561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515561/commits/fc5edf011d51f587510fcb0aae4114947089cf0b
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birkb@users.noreply.github.com>
---
 pkgs/os-specific/linux/drbd/driver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index 612dfc0c4fa2..e070dc184290 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.2.16";
+  version = "9.3.2";
 
   src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2ff9XtSlUnJG5y6qrRYGTgQiZdEnzywKaKR96ItF8Zw=";
+    hash = "sha256-WtV2NNS2wRjpIICrW2bgGWnrslHZygFWLSNZi/OxZv4=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -56,6 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       DRBD is a software-based, shared-nothing, replicated storage solution
       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
     '';
-    broken = kernel.kernelOlder "5.11";
+    broken = kernel.kernelOlder "6.19" && kernel.kernelAtLeast "6.18";
   };
 })
