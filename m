From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/58] linuxPackages.openafs: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:21:54 +0000
Message-ID: <578004.patch.547ddf7c39c7@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/547ddf7c39c70187995fe6fdfc9daff055497de8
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
 pkgs/by-name/op/openafs/module.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 1873acf72e99..eb8450e9a87b 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  kernelModuleInstallHook,
   which,
   autoconf,
   automake,
@@ -18,7 +19,6 @@
 let
   inherit (import ./srcs.nix { inherit fetchurl; }) src version;
 
-  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/extra/openafs";
   kernelBuildDir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
 in
@@ -42,16 +42,16 @@ stdenv.mkDerivation {
     })
   ];
 
-  nativeBuildInputs = [
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
     autoconf
     automake
     flex
+    kernelModuleInstallHook
     libtool_2
     perl
     which
     bison
-  ]
-  ++ kernel.moduleBuildDependencies;
+  ];
 
   buildInputs = [ libkrb5 ];
 
@@ -80,12 +80,14 @@ stdenv.mkDerivation {
     make V=1 only_libafs
   '';
 
-  installPhase = ''
-    mkdir -p ${modDestDir}
-    cp src/libafs/MODLOAD-*/libafs-${kernel.modDirVersion}.* ${modDestDir}/libafs.ko
-    xz -f ${modDestDir}/libafs.ko
+  # OpenAFS names the directory MODLOAD-<version>-MP or -SP depending on its
+  # SMP probe. Resolve it at build time; the hook fails if nothing matches.
+  preInstall = ''
+    kernelModuleDirs=(src/libafs/MODLOAD-*)
   '';
 
+  kernelModuleInstallDir = "extra/openafs";
+
   meta = {
     description = "Open AFS client kernel module";
     homepage = "https://www.openafs.org";
