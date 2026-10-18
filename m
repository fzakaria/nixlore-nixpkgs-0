From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.lenovo-legion-module: install module through modules_install
Date: Sun, 18 Oct 2026 02:38:15 +0000
Message-ID: <575468.patch.288945330387@nixpkgs.nixlore.dev>
In-Reply-To: <575468@nixpkgs.nixlore.dev>
References: <575468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575468/commits/288945330387aef930af997b8f8a0d64e452606e
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
index 22a33305043c..f3e3b47139ae 100644
--- a/pkgs/os-specific/linux/lenovo-legion/default.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/default.nix
@@ -26,6 +26,15 @@ stdenv.mkDerivation {
     "INSTALLDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86"
     "MODDESTDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86"
     "DKMSDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}/misc"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "DEPMOD=true"
+  ];
+
+  installTargets = [ "modules_install" ];
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
   ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
