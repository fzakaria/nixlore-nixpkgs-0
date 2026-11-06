From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] buildLinux: enable structured attributes
Date: Fri, 06 Nov 2026 21:59:04 +0000
Message-ID: <584175.patch.df5fd58de930@nixpkgs.nixlore.dev>
In-Reply-To: <584175@nixpkgs.nixlore.dev>
References: <584175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584175/commits/df5fd58de93061ef4e2c016fa54fe42fa2758aab
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ef03d68fe9558fdb537896efe84bc0423b5267b)
---
 pkgs/os-specific/linux/kernel/generic.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index f1e46a32b9c1..9f9bdd85374f 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -155,7 +155,6 @@ lib.makeOverridable (
 
     configfile = stdenv.mkDerivation {
       inherit
-        ignoreConfigErrors
         autoModules
         preferBuiltin
         kernelArch
@@ -181,7 +180,10 @@ lib.makeOverridable (
         rustc-unwrapped
       ];
 
-      env.RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
+      env = {
+        RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
+        inherit ignoreConfigErrors;
+      };
 
       makeFlags = import ./common-flags.nix {
         inherit
@@ -215,17 +217,16 @@ lib.makeOverridable (
           export buildRoot="''${buildRoot:-build}"
 
           # Get a basic config file for later refinement with $generateConfig.
-          make $makeFlags \
+          make "''${makeFlags[@]}" \
               -C . O="$buildRoot" ${kernelBaseConfig} \
               ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
-              $makeFlags
 
           # Create the config file.
           echo "generating kernel configuration..."
           ln -s "${kernelIntermediateConfig}" "$buildRoot/kernel-config"
           DEBUG=1 ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
             KERNEL_CONFIG="$buildRoot/kernel-config" AUTO_MODULES=$autoModules \
-            PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="$makeFlags" \
+            PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="''${makeFlags[*]@Q}" \
             perl -w $generateConfig
         ''
         + lib.optionalString stdenv.cc.isClang ''
@@ -251,6 +252,8 @@ lib.makeOverridable (
 
       enableParallelBuilding = true;
 
+      __structuredAttrs = true;
+
       passthru = rec {
         module = import ../../../../nixos/modules/system/boot/kernel_config.nix;
         # used also in apache
