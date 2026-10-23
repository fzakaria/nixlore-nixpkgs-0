From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/58] linuxPackages.bbswitch: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:00 +0000
Message-ID: <578004.patch.87823b6d08a0@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/87823b6d08a064bffedd3aba9e98355e1b76a25b
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the installFlags/installTargets boilerplate and the
install-only makeFlags with the new
linuxPackages.kernelModuleInstallHook, which runs the kernel's
`modules_install` so the module is stripped, signed with kmodigest and
compressed, and its certificate is emitted next to it.
No functional change: the module keeps installing to kernel/misc.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/bbswitch/default.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index 7e5828101ef8..d572e0e7ac36 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
   runtimeShell,
 }:
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   hardeningDisable = [ "pic" ];
 
@@ -37,12 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/lib/modules" "${kernel.dev}/lib/modules"
   '';
 
-  makeFlags = kernelModuleMakeFlags ++ [
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=kernel/misc"
-    "INSTALL_MOD_STRIP=1"
-    "DEPMOD=true"
-  ];
+  makeFlags = kernelModuleMakeFlags;
+
+  kernelModuleInstallDir = "kernel/misc";
 
   postInstall = ''
     mkdir -p $out/bin
@@ -59,13 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/discrete_vga_poweroff $out/bin/discrete_vga_poweron
   '';
 
-  installFlags = [
-    "-C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
-
-  installTargets = [ "modules_install" ];
-
   meta = {
     description = "Module for powering off hybrid GPUs";
     platforms = [
