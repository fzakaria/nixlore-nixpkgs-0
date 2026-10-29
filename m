From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig: build driver with kernelModuleMakeFlags
Date: Thu, 29 Oct 2026 11:20:18 +0000
Message-ID: <580470.patch.99dc2af1867c@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470/commits/99dc2af1867c7aa1a8b57f2034e95e028af898ab
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude
---
 pkgs/os-specific/linux/sysdig/default.nix | 28 +++++++++--------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index bbf03f18e69c..1872d7061435 100644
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
@@ -113,6 +114,11 @@ stdenv.mkDerivation {
       --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
       --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
 
+    # falcosecurity/libs#2574
+    substituteInPlace libs/userspace/libsinsp/utils.cpp \
+      --replace-fail "source_address, 100" "source_address, INET6_ADDRSTRLEN" \
+      --replace-fail "destination_address, 100" "destination_address, INET6_ADDRSTRLEN"
+
     cp -r ${driver} driver-src
     chmod -R +w driver-src
 
@@ -133,8 +139,8 @@ stdenv.mkDerivation {
     "-DVALIJSON_INCLUDE=${valijson}/include"
     "-DUTHASH_INCLUDE=${uthash}/include"
     (lib.cmakeBool "USE_BUNDLED_FALCOSECURITY_LIBS" true)
-  ]
-  ++ lib.optional (kernel == null) "-DBUILD_DRIVER=OFF";
+    (lib.cmakeBool "BUILD_DRIVER" false)
+  ];
 
   env.NIX_CFLAGS_COMPILE =
     # fix compiler warnings been treated as errors
@@ -161,23 +167,11 @@ stdenv.mkDerivation {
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
