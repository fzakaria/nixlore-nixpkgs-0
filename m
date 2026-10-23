From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/58] linuxPackages.xpad-noone: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:42 +0000
Message-ID: <578004.patch.15bbe577ebd7@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/15bbe577ebd70c806fb0dee59598f60426361e3e
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the module manually bypasses scripts/Makefile.modinst, so
it was neither stripped and compressed nor signed with the
deterministic kmodigest that the kernel uses since PR #571181, and no
per-module certificate was emitted. The kmod aggregator requires a
<module>.ko.cer next to every external module, breaking the module
closure of hosts using it.

Install through the new linuxPackages.kernelModuleInstallHook, so the
kernel's `modules_install` strips, signs and compresses the module and
emits the certificate.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/xpad-noone/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
index c5cd3f035417..e5500a2c27be 100644
--- a/pkgs/os-specific/linux/xpad-noone/default.nix
+++ b/pkgs/os-specific/linux/xpad-noone/default.nix
@@ -5,6 +5,7 @@
   fetchpatch2,
   kernel,
   kernelModuleMakeFlags,
+  kernelModuleInstallHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,14 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "pic" ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=kernel/drivers/xpad-noone"
   ];
 
+  kernelModuleInstallDir = "kernel/drivers/xpad-noone";
+
   patches = [
     # https://github.com/medusalix/xpad-noone/pull/9
     (fetchpatch2 {
@@ -41,14 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace-fail "/lib/modules/\$(shell uname -r)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   '';
 
-  installTargets = [ "modules_install" ];
-
-  installFlags = [
-    "-C"
-    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
