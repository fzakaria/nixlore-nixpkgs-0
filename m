From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/58] linuxPackages.openrazer: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:20 +0000
Message-ID: <578004.patch.1b72d196ce2b@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/1b72d196ce2baf6d87a2a2366071b21611449d0c
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the installFlags/installTargets boilerplate with the new
linuxPackages.kernelModuleInstallHook, which runs the kernel's
`modules_install` so the module is stripped, signed with kmodigest
and compressed, and its certificate is emitted next to it. No
functional change.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/openrazer/driver.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
index 2eb6ec19b70b..a87baaecc3f5 100644
--- a/pkgs/os-specific/linux/openrazer/driver.nix
+++ b/pkgs/os-specific/linux/openrazer/driver.nix
@@ -2,6 +2,7 @@
   coreutils,
   fetchFromGitHub,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
   stdenv,
   lib,
@@ -20,25 +21,19 @@ stdenv.mkDerivation (
     pname = "openrazer";
     version = "${common.version}-${kernel.version}";
 
-    nativeBuildInputs = [ udevCheckHook ] ++ kernel.moduleBuildDependencies;
+    nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+      kernelModuleInstallHook
+      udevCheckHook
+    ];
 
     makeFlags = kernelModuleMakeFlags ++ [
       "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-      "INSTALL_MOD_PATH=${placeholder "out"}"
-      "INSTALL_MOD_DIR=kernel/drivers/hid"
-      "INSTALL_MOD_STRIP=1"
-      "DEPMOD=true"
     ];
 
     doInstallCheck = true;
 
-    installTargets = [ "modules_install" ];
-
-    installFlags = [
-      "-C"
-      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-      "M=$(PWD)/driver"
-    ];
+    kernelModuleDirs = [ "driver" ];
+    kernelModuleInstallDir = "kernel/drivers/hid";
 
     postInstall = ''
       RAZER_MOUNT_OUT="$out/bin/razer_mount"
