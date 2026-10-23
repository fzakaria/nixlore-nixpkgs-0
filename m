From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/58] linuxPackages.hpuefi-mod: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:09 +0000
Message-ID: <578004.patch.becaff22b2ff@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/becaff22b2fffa9dbd34f43363f7f18c19588110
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
 pkgs/os-specific/linux/hpuefi-mod/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/hpuefi-mod/default.nix b/pkgs/os-specific/linux/hpuefi-mod/default.nix
index a2092b95f796..a3e1229ffcf3 100644
--- a/pkgs/os-specific/linux/hpuefi-mod/default.nix
+++ b/pkgs/os-specific/linux/hpuefi-mod/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchzip,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
   lib,
 }:
@@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
   strictDeps = true;
 
   makeFlags = kernelModuleMakeFlags ++ [
@@ -24,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     "DESTDIR=$(out)"
   ];
 
+  kernelModuleInstallDir = "kernel/drivers/hpuefi";
+
+  postInstall = ''
+    install -D -m 0744 mkdevhpuefi $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hpuefi/mkdevhpuefi
+  '';
+
   unpackPhase = ''
     tar -xzf "$src/non-rpms/hpuefi-mod-${finalAttrs.version}.tgz"
     cd hpuefi-mod-${finalAttrs.version}
