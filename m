From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.sp_smapi: install module through modules_install
Date: Thu, 03 Dec 2026 18:28:47 +0000
Message-ID: <597163.patch.554e3a2e7ff8@nixpkgs.nixlore.dev>
In-Reply-To: <597163@nixpkgs.nixlore.dev>
References: <597163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597163/commits/554e3a2e7ff82e6fe68a10ee60c8026c09a75977
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71cf1ffbb5220457f7bd34e6f2f247f26c420cf1)
---
 pkgs/os-specific/linux/tp_smapi/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
index c89c8a02a619..4b43d5bd5079 100644
--- a/pkgs/os-specific/linux/tp_smapi/default.nix
+++ b/pkgs/os-specific/linux/tp_smapi/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,21 +33,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "pic" ];
 
-  makeFlags = [
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/firmware"
     "KBASE=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
     "SHELL=${stdenv.shell}"
     "HDAPS=1"
   ];
 
-  installPhase = ''
-    runHook preInstall
+  installTargets = [ "modules_install" ];
 
-    install -v -D -m 644 thinkpad_ec.ko "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/firmware/thinkpad_ec.ko"
-    install -v -D -m 644 tp_smapi.ko "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/firmware/tp_smapi.ko"
-    install -v -D -m 644 hdaps.ko "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/firmware/hdapsd.ko"
-
-    runHook postInstall
-  '';
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
 
   dontStrip = true;
 
