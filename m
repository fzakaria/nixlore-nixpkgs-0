From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.system76-io: install modules through modules_install
Date: Sun, 18 Oct 2026 19:27:27 +0000
Message-ID: <575724.patch.804340756be7@nixpkgs.nixlore.dev>
In-Reply-To: <575724@nixpkgs.nixlore.dev>
References: <575724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575724/commits/804340756be71942f5f87d38897b05f35356a203
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install phase copied system76-io.ko and system76-thelio-io.ko into
the output by hand, bypassing the Kbuild module installation.
Since #571181, kernelModuleMakeFlags makes Kbuild sign each module with
kmodigest during modules_install, which also writes a certificate next
to the module, and aggregateModules merges the certificates of all
external modules into modules.cer.  The hand-copied modules have
neither, so building a NixOS system with hardware.system76.enableAll
fails:

    cat: misc/system76-thelio-io.ko.cer: No such file or directory
    cat: misc/system76-io.ko.cer: No such file or directory

The upstream Makefile has no install target, so call the Kbuild
modules_install target directly, as suggested for zenpower in #575192.
It strips, signs, and compresses the modules and writes their
certificates.  Keep the modules under misc and leave depmod to
aggregateModules.  Set INSTALL_MOD_STRIP=1, as compression now happens
before the strip phase, which used to remove the debug information.

Assisted-by: Claude (claude-opus-5-5)
---
 pkgs/os-specific/linux/system76-io/default.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
index c3c6bd0c7dce..27ec568b7914 100644
--- a/pkgs/os-specific/linux/system76-io/default.nix
+++ b/pkgs/os-specific/linux/system76-io/default.nix
@@ -26,16 +26,24 @@ stdenv.mkDerivation (finalAttrs: {
 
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
-    install -D system76-io.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76-io.ko
-    install -D system76-thelio-io.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76-thelio-io.ko
-  '';
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
 
   meta = {
     maintainers = with lib.maintainers; [ ahoneybun ];
