From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig: build driver with kernelModuleMakeFlags
Date: Thu, 29 Oct 2026 11:20:18 +0000
Message-ID: <580470.patch.da5a5a7bb9a1@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470/commits/da5a5a7bb9a12667605ab5b7dd346f7039f0f193
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude
---
 pkgs/os-specific/linux/sysdig/default.nix | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index bbf03f18e69c..7971d46aa372 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   kernel,
+  kernelModuleMakeFlags ? [ ],
   installShellFiles,
   pkg-config,
   luajit,
@@ -133,8 +134,8 @@ stdenv.mkDerivation {
     "-DVALIJSON_INCLUDE=${valijson}/include"
     "-DUTHASH_INCLUDE=${uthash}/include"
     (lib.cmakeBool "USE_BUNDLED_FALCOSECURITY_LIBS" true)
-  ]
-  ++ lib.optional (kernel == null) "-DBUILD_DRIVER=OFF";
+    (lib.cmakeBool "BUILD_DRIVER" false)
+  ];
 
   env.NIX_CFLAGS_COMPILE =
     # fix compiler warnings been treated as errors
@@ -161,23 +162,11 @@ stdenv.mkDerivation {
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
+      make install_driver ${lib.escapeShellArgs kernelModuleMakeFlags}
     '';
 
+  disallowedReferences = lib.optional (kernel != null) kernel.dev;
+
   meta = {
     description = "Tracepoint-based system tracing tool for Linux (with clients for other OSes)";
     license = with lib.licenses; [
