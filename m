From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lsof: a few minor changes
Date: Thu, 30 Jul 2026 23:36:34 +0000
Message-ID: <547587.patch.ba77adc808ec@nixpkgs.nixlore.dev>
In-Reply-To: <547587@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587/commits/ba77adc808ec4e8fae0460c00c5684e7b04ac532
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not change the output (modulo path)
---
 pkgs/by-name/ls/lsof/package.nix | 37 +++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index 0e9fd299592f..c01b2522dee2 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   enableParallelBuilding = true;
+  doCheck = false; # Does not play well with the Nix sandbox
   outputs = [
     "out"
     "man"
@@ -37,9 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs --build lib/dialects/*/Mksrc
-    # Do not re-build version.h in every 'make' to allow nuke-refs below.
-    # We remove phony 'FRC' target that forces rebuilds:
-    #   'version.h: FRC ...' is translated to 'version.h: ...'.
+  ''
+  # Do not re-build version.h in every 'make' to allow nuke-refs below.
+  # We remove phony 'FRC' target that forces rebuilds:
+  #   'version.h: FRC ...' is translated to 'version.h: ...'.
+  + ''
     sed -i lib/dialects/*/Makefile -e 's/version.h:\s*FRC/version.h:/'
   ''
   # help Configure find libproc.h in $SDKROOT
@@ -59,21 +62,31 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ ncurses ];
 
   # Stop build scripts from searching global include paths
-  env.LSOF_INCLUDE = "${lib.getDev stdenv.cc.libc}/include";
+  env.LSOF_INCLUDE = "${lib.getInclude stdenv.cc.libc}/include";
+
   configurePhase =
     let
-      genericFlags = "LSOF_CC=$CC LSOF_AR=\"$AR cr\" LSOF_RANLIB=$RANLIB";
-      linuxFlags = lib.optionalString stdenv.hostPlatform.isLinux "LINUX_CONF_CC=$CC_FOR_BUILD";
-      freebsdFlags = lib.optionalString stdenv.hostPlatform.isFreeBSD "FREEBSD_SYS=${freebsd.sys.src}/sys";
+      toVar = name: value: "${name}=\"${value}\"";
+      configEnv = {
+        LSOF_CC = "$CC";
+        LSOF_AR = "$AR cr";
+        LSOF_RANLIB = "$RANLIB";
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        LINUX_CONF_CC = "$CC_FOR_BUILD";
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+        FREEBSD_SYS = "${freebsd.sys.src}/sys";
+      };
     in
     ''
       runHook preConfigure
-      ${genericFlags} ${linuxFlags} ${freebsdFlags} ./Configure -n ${dialect}
+      ${lib.concatMapAttrsStringSep " " toVar configEnv} ./Configure -n ${dialect}
       runHook postConfigure
     '';
 
   preBuild = ''
-    for filepath in $(find dialects/${dialect} -type f); do
+    for filepath in $(find lib/dialects/${dialect} -type f); do
       sed -i "s,/usr/include,$LSOF_INCLUDE,g" $filepath
     done
 
@@ -82,11 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
     nuke-refs version.h
   '';
 
+  # Fix references from man page https://github.com/lsof-org/lsof/issues/66
   preInstall = ''
-    # Fix references from man page https://github.com/lsof-org/lsof/issues/66
     substituteInPlace Lsof.8 \
-      --replace ".so ./00DIALECTS" "" \
-      --replace ".so ./version" ".ds VN ${finalAttrs.version}"
+      --replace-fail ".so ./00DIALECTS" "" \
+      --replace-fail ".so ./version" ".ds VN ${finalAttrs.version}"
   '';
 
   installPhase = ''
