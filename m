From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/58] linuxPackages.msi-ec: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:15 +0000
Message-ID: <578004.patch.1b44d0ed17fc@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/1b44d0ed17fc9b7163d76485500105e2191ed8f3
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
 pkgs/os-specific/linux/msi-ec/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
index a2f7b226389b..bb827dae80bb 100644
--- a/pkgs/os-specific/linux/msi-ec/default.nix
+++ b/pkgs/os-specific/linux/msi-ec/default.nix
@@ -6,6 +6,7 @@
   git,
   kernel ? linuxPackages.kernel,
   kernelModuleMakeFlags,
+  kernelModuleInstallHook,
 }:
 stdenv.mkDerivation {
   pname = "msi-ec-kmods";
@@ -29,12 +30,12 @@ stdenv.mkDerivation {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=$(out)"
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ git ];
-
-  installTargets = [ "modules_install" ];
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    git
+    kernelModuleInstallHook
+  ];
 
   enableParallelBuilding = true;
 
