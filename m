From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.virtualbox: enable module signing during install
Date: Sat, 17 Oct 2026 20:25:00 +0000
Message-ID: <575381.patch.7bd4fa646a08@nixpkgs.nixlore.dev>
In-Reply-To: <575381@nixpkgs.nixlore.dev>
References: <575381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575381/commits/7bd4fa646a083b3ef3091f9ca361ef826e9081cc
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled Makefile-footer.gmk passes
"CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL=" to the kernel's modules_install, so
the modules were installed unsigned and without the per-module certificate that
the kmod aggregator expects next to every external module since PR #571181.

Set VBOX_ALLOW_MODULE_SIGNING=1 and propagate kernelModuleMakeFlags (which
routes the signing rule to the deterministic kmodigest), so modinst
signs the modules and emits vboxdrv.ko.cer and friends alongside them.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/virtualbox/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
index 2c30499c23f9..97497d7ba1c0 100644
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ b/pkgs/os-specific/linux/virtualbox/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   virtualbox,
   kernel,
+  kernelModuleMakeFlags,
 }:
 
 stdenv.mkDerivation {
@@ -18,7 +19,10 @@ stdenv.mkDerivation {
 
   env.KERN_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
-  makeFlags = [ "INSTALL_MOD_PATH=$(out)" ];
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=$(out)"
+    "VBOX_ALLOW_MODULE_SIGNING=1"
+  ];
   installTargets = [ "install" ];
 
   enableParallelBuilding = true;
