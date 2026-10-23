From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.ajantv2: compress kmod
Date: Fri, 23 Oct 2026 08:41:08 +0000
Message-ID: <577714.patch.934738fde53e@nixpkgs.nixlore.dev>
In-Reply-To: <577714@nixpkgs.nixlore.dev>
References: <577714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577714/commits/934738fde53e3889e1c138fd1f5475765d6657c6
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ajantv2/default.nix | 24 +++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index 96318ac1dd44..7f022f8d4eb4 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  lib,
   kernel,
   kernelModuleMakeFlags,
   libajantv2,
@@ -9,6 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ajantv2-module";
   version = libajantv2.version;
 
+  __structuredAttrs = true;
+
   inherit (libajantv2) src;
   sourceRoot = "${libajantv2.src.name}/driver/linux";
 
@@ -21,7 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  makeFlags = kernelModuleMakeFlags;
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
 
   preBuild = ''
     chmod -R +w ../../
@@ -29,13 +34,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  buildFlags = [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  kmods = [
+    "ajantv2"
+    "ajardma"
   ];
 
+  postBuild = ''
+    for kmod in "''${kmods[@]}"; do
+      echo "compressing $kmod" >&2
+      xz -k ''${kmod}.ko
+    done
+  '';
+
   installPhase = ''
-    install -D ajantv2.ko $out/lib/modules/${kernel.modDirVersion}/misc/ajantv2.ko
-    install -D ajardma.ko $out/lib/modules/${kernel.modDirVersion}/misc/ajardma.ko
+    for kmod in "''${kmods[@]}"; do
+      install ''${kmod}.ko.xz $out/lib/modules/${kernel.modDirVersion}/misc/''${kmod}.ko.xz
+    done
   '';
 
   meta = {
