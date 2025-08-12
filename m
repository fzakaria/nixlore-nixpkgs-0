From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libkrunfw: enable darwin build
Date: Tue, 12 Aug 2025 04:52:56 +0000
Message-ID: <432992.patch.ab92a26740d5@nixpkgs.nixlore.dev>
In-Reply-To: <432992@nixpkgs.nixlore.dev>
References: <432992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432992/commits/ab92a26740d575e4d698a064c9b273d9796624ba
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../enable-native-build-darwin.patch          | 34 +++++++++++++++++++
 pkgs/by-name/li/libkrunfw/package.nix         | 33 ++++++++++++++++--
 .../linux/kernel-headers/default.nix          |  4 +++
 3 files changed, 69 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/libkrunfw/enable-native-build-darwin.patch

diff --git a/pkgs/by-name/li/libkrunfw/enable-native-build-darwin.patch b/pkgs/by-name/li/libkrunfw/enable-native-build-darwin.patch
new file mode 100644
index 000000000000..0e09ef8ef606
--- /dev/null
+++ b/pkgs/by-name/li/libkrunfw/enable-native-build-darwin.patch
@@ -0,0 +1,34 @@
+diff --git a/Makefile b/Makefile
+index e0fe676..505207c 100644
+--- a/Makefile
++++ b/Makefile
+@@ -25,11 +25,11 @@ ifeq ($(ARCH),)
+ 	STRIP := strip
+ else ifeq ($(ARCH),arm64)
+ 	GUESTARCH := aarch64
+-	CC := $(CROSS_COMPILE)gcc
++	CC := $(CROSS_COMPILE)cc
+ 	STRIP := $(CROSS_COMPILE)strip
+ else
+ 	GUESTARCH := $(ARCH)
+-	CC := $(CROSS_COMPILE)gcc
++	CC := $(CROSS_COMPILE)cc
+ 	STRIP := $(CROSS_COMPILE)strip
+ endif
+ 
+@@ -80,15 +80,9 @@ $(KERNEL_SOURCES): $(KERNEL_TARBALL)
+ $(KERNEL_BINARY_$(GUESTARCH)): $(KERNEL_SOURCES)
+ 	cd $(KERNEL_SOURCES) ; rm -f .version ; $(MAKE) $(MAKEFLAGS) $(KERNEL_FLAGS)
+ 
+-ifeq ($(OS),Darwin)
+-$(KERNEL_C_BUNDLE):
+-	@echo "Building on macOS, using ./build_on_krunvm.sh"
+-	./build_on_krunvm.sh
+-else
+ $(KERNEL_C_BUNDLE): $(KERNEL_BINARY_$(GUESTARCH))
+ 	@echo "Generating $(KERNEL_C_BUNDLE) from $(KERNEL_BINARY_$(GUESTARCH))..."
+ 	@python3 bin2cbundle.py -t $(KBUNDLE_TYPE_$(GUESTARCH)) $(KERNEL_BINARY_$(GUESTARCH)) kernel.c
+-endif
+ 
+ ifeq ($(SEV),1)
+ $(QBOOT_C_BUNDLE): $(QBOOT_BINARY)
diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
index 395d892c971e..e819f3c1a9d2 100644
--- a/pkgs/by-name/li/libkrunfw/package.nix
+++ b/pkgs/by-name/li/libkrunfw/package.nix
@@ -8,11 +8,20 @@
   bc,
   cpio,
   perl,
+  pkgsCross,
   elfutils,
   python3,
   sevVariant ? false,
+  efiVariant ? stdenv.hostPlatform.isDarwin,
+  llvmPackages_20,
+  llvm,
+  linuxHeaders,
+  elf-header-real,
 }:
 
+let
+  elfutils' = if stdenv.hostPlatform.isLinux then elfutils else pkgsCross.aarch64-multiplatform.elfutils;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrunfw";
   version = "4.9.0";
@@ -29,6 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Iw6JsHsKuC508H7MG+4xBdyoHQ70qX+QCSnEBySbasc=";
   };
 
+  patches = [
+    ./enable-native-build-darwin.patch
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace 'curl $(KERNEL_REMOTE) -o $(KERNEL_TARBALL)' 'ln -s $(kernelSrc) $(KERNEL_TARBALL)'
@@ -45,7 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    elfutils
+    elfutils'
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    llvmPackages_20.lld
+    llvm
   ];
 
   makeFlags = [
@@ -53,8 +70,20 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals sevVariant [
     "SEV=1"
+    ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "CC=${lib.getExe llvmPackages_20.clang}"
+    "ARCH=arm64"
+    "LLVM=1"
   ];
 
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeFlagsArray+=(HOSTCFLAGS="-D_UUID_T -D__GETHOSTUUID_H -I${elf-header-real}/include -I${linuxHeaders.passthru.darwin-byteswap-h}/include")
+    makeFlagsArray+=(CLANG_FLAGS="-fintegrated-as --target=${elfutils'.stdenv.system}")
+  '';
+
+  hardeningDisable = lib.optional stdenv.hostPlatform.isAarch64 "zerocallusedregs";
+
   # Fixes https://github.com/containers/libkrunfw/issues/55
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.targetPlatform.isAarch64 "-march=armv8-a+crypto";
 
@@ -72,6 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
       RossComputerGuy
       nrabulinski
     ];
-    platforms = [ "x86_64-linux" ] ++ lib.optionals (!sevVariant) [ "aarch64-linux" ];
+    platforms = [ "x86_64-linux" ] ++ lib.optionals (!sevVariant) [ "aarch64-linux" ] ++ lib.optionals efiVariant [ "aarch64-darwin" ];
   };
 })
diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 371eb343f74d..720df4dfe2d5 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -129,6 +129,10 @@ let
         echo "${version}-default" > $out/include/config/kernel.release
       '';
 
+      passthru = {
+        darwin-byteswap-h = darwin-byteswap-h;
+      };
+
       meta = {
         description = "Header files and scripts for Linux kernel";
         license = lib.licenses.gpl2Only;
