From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/58] linuxPackages.hid-fanatecff: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:07 +0000
Message-ID: <578004.patch.a1c037a934ba@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/a1c037a934baf83ba0a27ad886c5b90089a27491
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
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index d368e6954102..834225a2b068 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
+  kernelModuleInstallHook,
   bashNonInteractive,
   linuxConsoleTools,
   nix-update-script,
@@ -23,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lJ+Pn1OLgZK+T1dsV1mwzAwJJgsouFFwDH7bFUD1SGI=";
   };
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   postInstall = ''
     install -Dm644 fanatec.rules \
@@ -39,17 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = kernelModuleMakeFlags ++ [
     "KVERSION=${kernel.modDirVersion}"
     "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=kernel/drivers/hid"
   ];
 
-  installTargets = [ "modules_install" ];
-
-  installFlags = [
-    "-C"
-    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
+  kernelModuleInstallDir = "kernel/drivers/hid";
 
   passthru.updateScript = nix-update-script { };
 
