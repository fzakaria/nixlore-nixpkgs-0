From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.broadcom_sta: install module through modules_install
Date: Wed, 21 Oct 2026 02:39:27 +0000
Message-ID: <576651.patch.6f5f4edd2eb1@nixpkgs.nixlore.dev>
In-Reply-To: <576651@nixpkgs.nixlore.dev>
References: <576651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576651/commits/6f5f4edd2eb178848669e9f751f76e3964222128
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since aggregateModules merges the certificates of external modules,
building a system with broadcom_sta fails with

  cat: kernel/net/wireless/wl.ko.cer: No such file or directory

because the package copies wl.ko by hand. Build with
kernelModuleMakeFlags and install through kbuild's modules_install
(Broadcom's Makefile has none), which signs the module and writes
wl.ko.cer, like the fixes for the other external modules.

Part of https://github.com/NixOS/nixpkgs/issues/575192

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../linux/broadcom-sta/default.nix            | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
index 86b0bc3a00e9..b550cf3c03e8 100644
--- a/pkgs/os-specific/linux/broadcom-sta/default.nix
+++ b/pkgs/os-specific/linux/broadcom-sta/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
 }:
 
 let
@@ -85,7 +86,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = map (patch: "${rpmFusionPatches}/${patch}") patchset;
 
-  makeFlags = [ "KBASE=${kernel.dev}/lib/modules/${kernel.modDirVersion}" ];
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KBASE=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/net/wireless"
+    "DEPMOD=true"
+  ];
+
+  # Broadcom's Makefile has no modules_install target, so call kbuild's
+  # directly; it signs the module and writes the wl.ko.cer certificate
+  # aggregateModules expects.
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  installTargets = [ "modules_install" ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -95,14 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postUnpack
   '';
 
-  installPhase = ''
-    runHook preInstall
-    binDir="$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
-    docDir="$out/share/doc/broadcom-sta/"
-    mkdir -p "$binDir" "$docDir"
-    cp wl.ko "$binDir"
-    cp lib/LICENSE.txt "$docDir"
-    runHook postInstall
+  postInstall = ''
+    install -Dm644 lib/LICENSE.txt -t "$out/share/doc/broadcom-sta"
   '';
 
   meta = {
