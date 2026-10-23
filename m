From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/58] linuxPackages.zenpower: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:45 +0000
Message-ID: <578004.patch.e99b3ecca9e9@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/e99b3ecca9e92ccbd753f7343eb478327daa5800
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
 pkgs/os-specific/linux/zenpower/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 5bdd75939eda..ffe274dd0b3d 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
   fetchFromGitHub,
   nix-update-script,
@@ -23,23 +24,13 @@ stdenv.mkDerivation {
     ./kernel-7.2-comp.patch
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNEL_BUILD=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=kernel/drivers/hwmon/zenpower"
-    "INSTALL_MOD_STRIP=1"
-    "DEPMOD=true"
   ];
 
-  installTargets = [ "modules_install" ];
-
-  installFlags = [
-    "-C"
-    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(PWD)"
-  ];
+  kernelModuleInstallDir = "kernel/drivers/hwmon/zenpower";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
