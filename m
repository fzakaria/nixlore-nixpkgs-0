From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkrunfw: 5.5.0 -> 6.0.0
Date: Tue, 08 Dec 2026 16:17:52 +0000
Message-ID: <599472.patch.e5651ce2c111@nixpkgs.nixlore.dev>
In-Reply-To: <599472@nixpkgs.nixlore.dev>
References: <599472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599472/commits/e5651ce2c111d175fd145e4ee23428916832d31f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libkrun/libkrunfw/compare/v5.5.0...v6.0.0
---
 pkgs/by-name/li/libkrunfw/package.nix | 80 +++++++++++++++++++++------
 1 file changed, 62 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
index dedd6c90d58d..b79346712617 100644
--- a/pkgs/by-name/li/libkrunfw/package.nix
+++ b/pkgs/by-name/li/libkrunfw/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   fetchurl,
   flex,
@@ -10,6 +11,9 @@
   perl,
   elfutils,
   python3,
+  lld,
+  apple-sdk_15,
+  darwinMinVersionHook,
   variant ? null,
 }:
 
@@ -21,11 +25,13 @@ assert lib.elem variant [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrunfw" + lib.optionalString (variant != null) "-${variant}";
-  version = "5.5.0";
+  version = "6.0.0";
 
+  kernelRev = "68236f25ff94d308744506a41071f9e5bea49e88";
   kernelSrc = fetchurl {
-    url = "mirror://kernel/linux/kernel/v6.x/linux-6.12.91.tar.xz";
-    hash = "sha256-D/KrnhafnxlIVXRx+7RQ0wGPjFt3yvKI4aOYJYJZeWk=";
+    url = "https://github.com/libkrun/linux/archive/${finalAttrs.kernelRev}.tar.gz";
+    name = "libkrunfw-linux-${finalAttrs.kernelRev}.tar.gz";
+    hash = "sha256-WNavXAkHqUU4QwMBk/3yNr+3fnVgXCWzWoeFvK96frE=";
   };
 
   __structuredAttrs = true;
@@ -34,13 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libkrun";
     repo = "libkrunfw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MF1oDqhS4xqyQJIntl4DBfDBvuqCxQn9Zdws82Tn5Gg=";
+    hash = "sha256-SMuGcNcS4vGPmk6Yr3Xk6Mrp3Ly8IBZFCWolEKKQRCI=";
   };
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'curl $(KERNEL_REMOTE) -o $(KERNEL_TARBALL)' 'ln -s ${finalAttrs.kernelSrc} $(KERNEL_TARBALL)'
-  '';
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
 
   nativeBuildInputs = [
     flex
@@ -50,27 +55,63 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     python3
     python3.pkgs.pyelftools
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin [
+    lld
   ];
 
-  buildInputs = [
-    elfutils
-  ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      elfutils
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_15
+      (darwinMinVersionHook "15.4")
+    ];
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
+    "KERNEL_TARBALL=${finalAttrs.kernelSrc}"
+    "KERNEL_SOURCES=linux-${finalAttrs.kernelRev}"
   ]
   ++ lib.optionals (variant == "sev") [
     "SEV=1"
   ]
   ++ lib.optionals (variant == "tdx") [
     "TDX=1"
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin [
+    "MACOS_BUILDER=native"
+    "KERNEL_MAKE=make"
+    "KERNEL_CC:=$(CC)"
+    "KERNEL_LD:=ld.lld"
+    "KERNEL_AR:=$(AR)"
+    "KERNEL_NM:=$(NM)"
+    "KERNEL_OBJCOPY:=$(OBJCOPY)"
+    "KERNEL_OBJDUMP:=$(OBJDUMP)"
+    "KERNEL_STRIP:=$(STRIP)"
+    "KERNEL_READELF:=$(READELF)"
+    "KERNEL_HOSTCC:=$(CC_FOR_BUILD)"
   ];
 
-  # Fixes https://github.com/containers/libkrunfw/issues/55
-  env = lib.optionalAttrs stdenv.targetPlatform.isAarch64 {
-    NIX_CFLAGS_COMPILE = "-march=armv8-a+crypto";
+  env = {
+    NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = true;
+    NIX_CFLAGS_COMPILE = toString (
+      lib.optionals stdenv.hostPlatform.isAarch64 [
+        # Fixes https://github.com/containers/libkrunfw/issues/55
+        "-march=armv8-a+crypto"
+      ]
+      ++ lib.optionals stdenv.cc.isClang [
+        "-Wno-unused-command-line-argument"
+        "-Wno-error=int-conversion"
+      ]
+    );
   };
 
+  hardeningDisable = lib.optionals stdenv.cc.isClang [
+    "zerocallusedregs"
+  ];
+
   enableParallelBuilding = true;
 
   meta = {
@@ -88,9 +129,12 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
     ]
-    ++ lib.optionals (variant == null) [
-      "aarch64-linux"
-      "riscv64-linux"
-    ];
+    ++ lib.optionals (variant == null) (
+      [
+        "aarch64-linux"
+        "riscv64-linux"
+      ]
+      ++ lib.platforms.darwin
+    );
   };
 })
