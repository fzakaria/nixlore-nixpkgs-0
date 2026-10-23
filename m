From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/58] linuxPackages.ethercat: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:21:53 +0000
Message-ID: <578004.patch.11c7eb1e8bcb@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/11c7eb1e8bcba6973e6f0486505b5c0e7bd54a43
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
 pkgs/by-name/et/ethercat/kernel-module.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/et/ethercat/kernel-module.nix b/pkgs/by-name/et/ethercat/kernel-module.nix
index 8586e273ae02..e5b89efe5fed 100644
--- a/pkgs/by-name/et/ethercat/kernel-module.nix
+++ b/pkgs/by-name/et/ethercat/kernel-module.nix
@@ -3,6 +3,7 @@ ethercat:
   lib,
   stdenv,
   kernelModuleMakeFlags,
+  kernelModuleInstallHook,
   kernel,
 }:
 let
@@ -28,7 +29,8 @@ stdenv.mkDerivation {
 
   inherit (ethercat) src;
 
-  nativeBuildInputs = kernel.moduleBuildDependencies ++ ethercat.nativeBuildInputs;
+  nativeBuildInputs =
+    kernel.moduleBuildDependencies ++ ethercat.nativeBuildInputs ++ [ kernelModuleInstallHook ];
 
   configureFlags = [
     "--with-linux-dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
@@ -48,14 +50,10 @@ stdenv.mkDerivation {
     "--enable-igc=yes"
   ];
 
-  makeFlags = kernelModuleMakeFlags ++ [
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-  ];
+  makeFlags = kernelModuleMakeFlags;
 
   buildFlags = [ "modules" ];
 
-  installTargets = [ "modules_install" ];
-
   meta = {
     description = ethercat.meta.description + " - kernel modules";
 
