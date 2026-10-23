From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/58] linuxPackages.rr-zen_workaround: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:21:55 +0000
Message-ID: <578004.patch.315fbf63a809@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/315fbf63a8098910219916d6946673039cd8a6a4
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
 .../tools/analysis/rr/zen_workaround.nix          | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/zen_workaround.nix b/pkgs/development/tools/analysis/rr/zen_workaround.nix
index 91b5036d82f2..4e47898c83d1 100644
--- a/pkgs/development/tools/analysis/rr/zen_workaround.nix
+++ b/pkgs/development/tools/analysis/rr/zen_workaround.nix
@@ -3,6 +3,7 @@
   lib,
   fetchpatch,
   kernel,
+  kernelModuleInstallHook,
   rr,
 }:
 
@@ -26,7 +27,7 @@ stdenv.mkDerivation {
   ];
 
   hardeningDisable = [ "pic" ];
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   makeFlags = [
     "-C${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
@@ -36,17 +37,7 @@ stdenv.mkDerivation {
   '';
   buildFlags = [ "modules" ];
 
-  installPhase =
-    let
-      modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel"; # TODO: longer path?
-    in
-    ''
-      runHook preInstall
-      mkdir -p "${modDestDir}"
-      cp *.ko "${modDestDir}/"
-      find ${modDestDir} -name '*.ko' -exec xz -f '{}' \;
-      runHook postInstall
-    '';
+  kernelModuleInstallDir = "kernel";
 
   meta = {
     description = "Kernel module supporting the rr debugger on (some) AMD Zen-based CPUs";
