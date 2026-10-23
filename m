From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/58] linuxPackages.sysdig: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:47 +0000
Message-ID: <578004.patch.622ec2f12e2e@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/622ec2f12e2eb917db15af7ff30d64a13a87dd0a
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake `make install_driver` path does not propagate
kernelModuleMakeFlags, so the probe was installed unsigned since
PR #571181 made the kernel sign all modules with the deterministic
kmodigest. The manual kernel.dev string scrubbing of the installed
module could not be kept either, as rewriting the module would
corrupt an appended signature.

Install the probe through the new linuxPackages.kernelModuleInstallHook
instead: the kernel's `modules_install` strips, signs and compresses
the module and emits its certificate next to it, which also makes the
reference scrubbing unnecessary.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/sysdig/default.nix | 27 +++++++++--------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index bbf03f18e69c..cf7173b1e5a9 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   kernel,
+  kernelModuleInstallHook ? null,
   installShellFiles,
   pkg-config,
   luajit,
@@ -67,7 +68,8 @@ stdenv.mkDerivation {
     perl
     installShellFiles
     pkg-config
-  ];
+  ]
+  ++ lib.optionals (kernel != null) [ kernelModuleInstallHook ];
   buildInputs = [
     luajit
     ncurses
@@ -152,6 +154,10 @@ stdenv.mkDerivation {
     export KERNELDIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   '';
 
+  postBuild = lib.optionalString (kernel != null) ''
+    cmake --build . --target driver
+  '';
+
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       # Fix the bash completion location
@@ -161,23 +167,12 @@ stdenv.mkDerivation {
       rmdir $out/etc
     ''
     + lib.optionalString (kernel != null) ''
-      make install_driver
-      kernel_dev=${kernel.dev}
-      kernel_dev=''${kernel_dev#${builtins.storeDir}/}
-      kernel_dev=''${kernel_dev%%-linux*dev*}
-      if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/scap.ko"; then
-          sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko
-      else
-          for i in $out/lib/modules/${kernel.modDirVersion}/{extra,updates}/scap.ko.xz; do
-            if test -f "$i"; then
-              xz -d $i
-              sed -i "s#$kernel_dev#................................#g" ''${i%.xz}
-              xz -9 ''${i%.xz}
-            fi
-          done
-      fi
+      installKernelModules
     '';
 
+  dontInstallKernelModules = true;
+  kernelModuleDirs = [ "driver/src" ];
+
   meta = {
     description = "Tracepoint-based system tracing tool for Linux (with clients for other OSes)";
     license = with lib.licenses; [
