From: "Pierre Fraisse" <pierre.fraisse@nebulous.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.openrazer: install modules through modules_install
Date: Tue, 20 Oct 2026 08:43:00 +0000
Message-ID: <576293.patch.0923331843f0@nixpkgs.nixlore.dev>
In-Reply-To: <576293@nixpkgs.nixlore.dev>
References: <576293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576293/commits/0923331843f01909ddbd657690468643cf2a5aec
X-GitHub-Login: jeanbono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver copied its .ko files by hand, so no .ko.cer certificates were
generated and aggregateModules failed. The upstream Makefile has no Kbuild
install target, so run modules_install on the kernel build directory.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/openrazer/driver.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/openrazer/driver.nix b/pkgs/os-specific/linux/openrazer/driver.nix
index 18fbc5f9ba95..2eb6ec19b70b 100644
--- a/pkgs/os-specific/linux/openrazer/driver.nix
+++ b/pkgs/os-specific/linux/openrazer/driver.nix
@@ -24,16 +24,23 @@ stdenv.mkDerivation (
 
     makeFlags = kernelModuleMakeFlags ++ [
       "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "INSTALL_MOD_PATH=${placeholder "out"}"
+      "INSTALL_MOD_DIR=kernel/drivers/hid"
+      "INSTALL_MOD_STRIP=1"
+      "DEPMOD=true"
     ];
 
     doInstallCheck = true;
 
-    installPhase = ''
-      runHook preInstall
+    installTargets = [ "modules_install" ];
 
-      binDir="$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid"
-      mkdir -p "$binDir"
-      cp -v driver/*.ko "$binDir"
+    installFlags = [
+      "-C"
+      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "M=$(PWD)/driver"
+    ];
+
+    postInstall = ''
       RAZER_MOUNT_OUT="$out/bin/razer_mount"
       RAZER_RULES_OUT="$out/etc/udev/rules.d/99-razer.rules"
       install -m 644 -v -D install_files/udev/99-razer.rules $RAZER_RULES_OUT
@@ -46,8 +53,6 @@ stdenv.mkDerivation (
         --replace chgrp ${coreutils}/bin/chgrp \
         --replace "PATH='/sbin:/bin:/usr/sbin:/usr/bin'" "" \
         --replace plugdev openrazer
-
-      runHook postInstall
     '';
 
     enableParallelBuilding = true;
