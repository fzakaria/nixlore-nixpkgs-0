From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.ajantv2: add kmodigest step
Date: Fri, 23 Oct 2026 08:41:09 +0000
Message-ID: <577714.patch.436d665987ca@nixpkgs.nixlore.dev>
In-Reply-To: <577714@nixpkgs.nixlore.dev>
References: <577714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577714/commits/436d665987ca59ab000e1004e08e5a27ccd5e418
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ajantv2 uses its own build system that doesn't invoke the normal kernel
build system, so we never get the kernel's signing step intended for out
of tree modules.

To mitigate this, separately kmodigest the modules after the build step,
otherwise adding the package to extraModulePackages won't work since
there's no certificate.
---
 pkgs/os-specific/linux/ajantv2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index 7f022f8d4eb4..9531e8647046 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  buildPackages,
   kernel,
   kernelModuleMakeFlags,
   libajantv2,
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  env.KMODIGEST = lib.getExe buildPackages.kmodigest;
   kmods = [
     "ajantv2"
     "ajardma"
@@ -41,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postBuild = ''
     for kmod in "''${kmods[@]}"; do
+      # ajantv2 uses its own build system and not the proper out-of-tree kernel bits
+      # so we have to do this ourselves. Very dull.
+      echo "kmodigest-ing $kmod" >&2
+      $KMODIGEST ''${kmod}.ko
       echo "compressing $kmod" >&2
       xz -k ''${kmod}.ko
     done
@@ -48,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     for kmod in "''${kmods[@]}"; do
+      install -D ''${kmod}.ko.cer $out/lib/modules/${kernel.modDirVersion}/misc/''${kmod}.ko.cer
       install ''${kmod}.ko.xz $out/lib/modules/${kernel.modDirVersion}/misc/''${kmod}.ko.xz
     done
   '';
