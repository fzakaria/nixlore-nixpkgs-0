From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] buildLinux: enable structured attributes
Date: Wed, 07 Oct 2026 01:38:19 +0000
Message-ID: <571141.patch.0ef03d68fe95@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/0ef03d68fe9558fdb537896efe84bc0423b5267b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 284f3f1e1820..8d4beab81183 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -162,7 +162,6 @@ lib.makeOverridable (
 
     configfile = stdenv.mkDerivation {
       inherit
-        ignoreConfigErrors
         autoModules
         preferBuiltin
         kernelArch
@@ -188,7 +187,10 @@ lib.makeOverridable (
         rustc-unwrapped
       ];
 
-      env.RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
+      env = {
+        RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
+        inherit ignoreConfigErrors;
+      };
 
       makeFlags = import ./common-flags.nix {
         inherit
@@ -221,17 +223,16 @@ lib.makeOverridable (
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
@@ -257,6 +258,8 @@ lib.makeOverridable (
 
       enableParallelBuilding = true;
 
+      __structuredAttrs = true;
+
       passthru = rec {
         module = import ../../../../nixos/modules/system/boot/kernel_config.nix;
         # used also in apache
