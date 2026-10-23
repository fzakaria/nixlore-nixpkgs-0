From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/58] linuxPackages.system76-io: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:33 +0000
Message-ID: <578004.patch.b4a556f0cbe8@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/b4a556f0cbe88ca3e1c2cf11eeda2dab2f2744ce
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
 pkgs/os-specific/linux/system76-io/default.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
index 27ec568b7914..fdb2d7f1460c 100644
--- a/pkgs/os-specific/linux/system76-io/default.nix
+++ b/pkgs/os-specific/linux/system76-io/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
 }:
 let
@@ -24,26 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "pic" ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
-  makeFlags = kernelModuleMakeFlags ++ [
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=misc"
-    "INSTALL_MOD_STRIP=1"
-    "DEPMOD=true"
-  ];
+  makeFlags = kernelModuleMakeFlags;
 
   buildFlags = [
     "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   ];
 
-  installTargets = [ "modules_install" ];
-
-  installFlags = [
-    "-C"
-    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
+  kernelModuleInstallDir = "misc";
 
   meta = {
     maintainers = with lib.maintainers; [ ahoneybun ];
