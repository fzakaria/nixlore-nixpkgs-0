From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] qemu: set cpu target using targetPlatform
Date: Tue, 23 Dec 2025 23:22:24 +0000
Message-ID: <473705.patch.7e0dcea8d044@nixpkgs.nixlore.dev>
In-Reply-To: <473705@nixpkgs.nixlore.dev>
References: <473705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473705/commits/7e0dcea8d0440dda5b5504b1cb3d1438bffc7635
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the target platform instead of the host allows us to build a
targetted QEMU to the desired platform we want to test. For example, to
test an ARM firmware, I can now call this to get a minimal QEMU:

> pkgsCross.arm-embedded.buildPackages.qemu.override
>   { targetCpuOnly = true }

Prior to this change, the QEMU would be built to execute x86-64 even if
the specified target is ARM. This commit is the natural successor of the
change I made to GDB [1].

[1] 28ded88a953a40a7f21920a4d37cd4ac6edc735f
---
 pkgs/by-name/qe/qemu/package.nix | 20 ++++++++++----------
 pkgs/top-level/all-packages.nix  |  4 ++--
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be472939ad21..7cf0c3f553a9 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -102,16 +102,16 @@
   enableDocs ? !minimal || toolsOnly,
   enableTools ? !minimal || toolsOnly,
   enableBlobs ? !minimal || toolsOnly,
-  hostCpuOnly ? false,
-  hostCpuTargets ? (
+  targetCpuOnly ? false,
+  targetList ? (
     if toolsOnly then
       [ ]
     else if xenSupport then
       [ "i386-softmmu" ]
-    else if hostCpuOnly then
+    else if targetCpuOnly then
       (
-        lib.optional stdenv.hostPlatform.isx86_64 "i386-softmmu"
-        ++ [ "${stdenv.hostPlatform.qemuArch}-softmmu" ]
+        [ "${stdenv.targetPlatform.qemuArch}-softmmu" ]
+        ++ lib.optional stdenv.targetPlatform.isx86_64 "i386-softmmu"
       )
     else
       null
@@ -125,18 +125,18 @@
 }:
 
 assert lib.assertMsg (
-  xenSupport -> hostCpuTargets == [ "i386-softmmu" ]
+  xenSupport -> targetList == [ "i386-softmmu" ]
 ) "Xen should not use any other QEMU architecture other than i386.";
 
 let
-  hexagonSupport = hostCpuTargets == null || lib.elem "hexagon" hostCpuTargets;
+  hexagonSupport = targetList == null || lib.elem "hexagon" targetList;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname =
     "qemu"
     + lib.optionalString xenSupport "-xen"
-    + lib.optionalString hostCpuOnly "-host-cpu-only"
+    + lib.optionalString targetCpuOnly "-target-cpu-only"
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
@@ -314,7 +314,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional smartcardSupport "--enable-smartcard"
   ++ lib.optional spiceSupport "--enable-spice"
   ++ lib.optional usbredirSupport "--enable-usb-redir"
-  ++ lib.optional (hostCpuTargets != null) "--target-list=${lib.concatStringsSep "," hostCpuTargets}"
+  ++ lib.optional (targetList != null) "--target-list=${lib.concatStringsSep "," targetList}"
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--enable-cocoa"
     "--enable-hvf"
@@ -414,7 +414,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
   postInstall = lib.optionalString (!minimal && !xenSupport) ''
-    ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
+    ln -s $out/bin/qemu-system-${stdenv.targetPlatform.qemuArch} $out/bin/qemu-kvm
   '';
 
   passthru = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b74acf1f8d7..2b7081583f06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8811,7 +8811,7 @@ with pkgs;
     else
       unixtools.procps;
 
-  qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
+  qemu_kvm = lowPrio (qemu.override { targetCpuOnly = true; });
   qemu_full = lowPrio (
     qemu.override {
       smbdSupport = lib.meta.availableOn stdenv.hostPlatform samba;
@@ -8824,7 +8824,7 @@ with pkgs;
 
   qemu_test = lowPrio (
     qemu.override {
-      hostCpuOnly = true;
+      targetCpuOnly = true;
       nixosTestRunner = true;
     }
   );
