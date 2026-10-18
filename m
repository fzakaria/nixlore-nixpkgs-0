From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.system76: install module through modules_install
Date: Sun, 18 Oct 2026 19:27:26 +0000
Message-ID: <575724.patch.e5d3094c67ba@nixpkgs.nixlore.dev>
In-Reply-To: <575724@nixpkgs.nixlore.dev>
References: <575724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575724/commits/e5d3094c67ba81a57311c8b0f03e9feb72de6c0b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install phase copied system76.ko into the output by hand, bypassing
the Kbuild module installation.  Since #571181, kernelModuleMakeFlags
makes Kbuild sign each module with kmodigest during modules_install,
which also writes a certificate next to the module, and aggregateModules
merges the certificates of all external modules into modules.cer.  The
hand-copied module has neither, so building a NixOS system with
hardware.system76.enableAll fails:

    cat: misc/system76.ko.cer: No such file or directory

The upstream Makefile has no install target, so call the Kbuild
modules_install target directly, as suggested for zenpower in #575192.
It strips, signs, and compresses the module and writes its certificate.
Keep the module under misc and leave depmod to aggregateModules.  Set
INSTALL_MOD_STRIP=1, as compression now happens before the strip phase,
which used to remove the debug information.  The hwdb file moves to
postInstall.

Assisted-by: Claude (claude-opus-5-5)
---
 pkgs/os-specific/linux/system76/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/system76/default.nix b/pkgs/os-specific/linux/system76/default.nix
index 5e18d1ff39cb..17fa5fb41450 100644
--- a/pkgs/os-specific/linux/system76/default.nix
+++ b/pkgs/os-specific/linux/system76/default.nix
@@ -26,14 +26,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  makeFlags = kernelModuleMakeFlags;
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=misc"
+    "INSTALL_MOD_STRIP=1"
+    "DEPMOD=true"
+  ];
 
   buildFlags = [
     "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   ];
 
-  installPhase = ''
-    install -D system76.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76.ko
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  postInstall = ''
     mkdir -p $out/lib/udev/hwdb.d
     mv lib/udev/hwdb.d/* $out/lib/udev/hwdb.d
   '';
