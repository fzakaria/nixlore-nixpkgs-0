From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd driver: 9.2.14 -> 9.2.15
Date: Fri, 24 Oct 2025 19:40:17 +0000
Message-ID: <455346.patch.237d12de1059@nixpkgs.nixlore.dev>
In-Reply-To: <455346@nixpkgs.nixlore.dev>
References: <455346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455346/commits/237d12de10594da226ca8fa20b018c8a07fc4a8f
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 pkgs/os-specific/linux/drbd/driver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index dadfeb107d0d..cb0d86eda25e 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.2.14";
+  version = "9.2.15";
 
   src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-x8onWPTyBnKt17xofivVlU+42nq1XtCo9i14kSOSd98=";
+    hash = "sha256-bKaL7wtjlSbUkLRlMSrGYjab0jdS8lu5bgScTbfpllE=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -57,6 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
       DRBD is a software-based, shared-nothing, replicated storage solution
       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
     '';
-    broken = kernel.kernelAtLeast "6.16"; # several build errors with 6.16.x kernel versions
+    broken = kernel.kernelOlder "5.11" || kernel.kernelAtLeast "6.17";
   };
 })
