From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/58] linuxPackages.gcadapter-oc-kmod: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:06 +0000
Message-ID: <578004.patch.7c4bde68f23b@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/7c4bde68f23b8e1624e1c945967c3ce25ccd1345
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
 .../linux/gcadapter-oc-kmod/default.nix            | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
index 57c26231b51c..d166361cbfa6 100644
--- a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
+++ b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
 }:
 
@@ -20,22 +21,13 @@ stdenv.mkDerivation {
     sha256 = "sha256-bHA1611rcO8/d48b1CHsiurEt3/n+5WErtHXAU7Eh1o=";
   };
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNEL_SOURCE_DIR=${kernel.dev}/${kerneldir}/build"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=extra"
-    "INSTALL_MOD_STRIP=1"
-    "DEPMOD=true"
   ];
 
-  installTargets = [ "modules_install" ];
-  installFlags = [
-    "-C"
-    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
+  kernelModuleInstallDir = "extra";
 
   meta = {
     description = "Kernel module for overclocking the Nintendo Wii U/Mayflash GameCube adapter";
