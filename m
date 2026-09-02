From: "gamma3591" <thomas.houdin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: 0.41.1 -> 0.42.0
Date: Wed, 02 Sep 2026 09:24:16 +0000
Message-ID: <559061.patch.7e9986f1e056@nixpkgs.nixlore.dev>
In-Reply-To: <559061@nixpkgs.nixlore.dev>
References: <559061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559061/commits/7e9986f1e05695d870fe7b1424d15bbed70a24f8
X-GitHub-Login: gamma3591
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/0001-GNUmakefile.patch | 46 -----------------
 pkgs/by-name/ti/tinygo/Makefiles.patch        | 49 +++++++++++++++++++
 pkgs/by-name/ti/tinygo/package.nix            | 22 ++++-----
 3 files changed, 60 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/ti/tinygo/0001-GNUmakefile.patch
 create mode 100644 pkgs/by-name/ti/tinygo/Makefiles.patch

diff --git a/pkgs/by-name/ti/tinygo/0001-GNUmakefile.patch b/pkgs/by-name/ti/tinygo/0001-GNUmakefile.patch
deleted file mode 100644
index 296462acc46d..000000000000
--- a/pkgs/by-name/ti/tinygo/0001-GNUmakefile.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-diff --git a/GNUmakefile b/GNUmakefile
-index f078bde5..901c8e08 100644
---- a/GNUmakefile
-+++ b/GNUmakefile
-@@ -21,11 +21,6 @@ LLVM_VERSIONS = 19 18 17 16 15
- errifempty = $(if $(1),$(1),$(error $(2)))
- detect = $(shell which $(call errifempty,$(firstword $(foreach p,$(2),$(shell command -v $(p) 2> /dev/null && echo $(p)))),failed to locate $(1) at any of: $(2)))
- toolSearchPathsVersion = $(1)-$(2)
--ifeq ($(uname),Darwin)
--	# Also explicitly search Brew's copy, which is not in PATH by default.
--	BREW_PREFIX := $(shell brew --prefix)
--	toolSearchPathsVersion += $(BREW_PREFIX)/opt/llvm@$(2)/bin/$(1)-$(2) $(BREW_PREFIX)/opt/llvm@$(2)/bin/$(1)
--endif
- # First search for a custom built copy, then move on to explicitly version-tagged binaries, then just see if the tool is in path with its normal name.
- findLLVMTool = $(call detect,$(1),$(abspath llvm-build/bin/$(1)) $(foreach ver,$(LLVM_VERSIONS),$(call toolSearchPathsVersion,$(1),$(ver))) $(1))
- CLANG ?= $(call findLLVMTool,clang)
-@@ -942,10 +937,9 @@ endif
- wasmtest:
- 	$(GO) test ./tests/wasm
- 
--build/release: tinygo gen-device $(if $(filter 1,$(USE_SYSTEM_BINARYEN)),,binaryen)
-+build/release:
- 	@mkdir -p build/release/tinygo/bin
- 	@mkdir -p build/release/tinygo/lib/bdwgc
--	@mkdir -p build/release/tinygo/lib/clang/include
- 	@mkdir -p build/release/tinygo/lib/CMSIS/CMSIS
- 	@mkdir -p build/release/tinygo/lib/macos-minimal-sdk
- 	@mkdir -p build/release/tinygo/lib/mingw-w64/mingw-w64-crt/crt
-@@ -968,7 +962,6 @@ ifneq ($(USE_SYSTEM_BINARYEN),1)
- 	@cp -p  build/wasm-opt$(EXE)         build/release/tinygo/bin
- endif
- 	@cp -rp lib/bdwgc/*                  build/release/tinygo/lib/bdwgc
--	@cp -p $(abspath $(CLANG_SRC))/lib/Headers/*.h build/release/tinygo/lib/clang/include
- 	@cp -rp lib/CMSIS/CMSIS/Include      build/release/tinygo/lib/CMSIS/CMSIS
- 	@cp -rp lib/CMSIS/README.md          build/release/tinygo/lib/CMSIS
- 	@cp -rp lib/macos-minimal-sdk/*      build/release/tinygo/lib/macos-minimal-sdk
-@@ -1060,8 +1053,7 @@ endif
- 	@cp -rp lib/wasi-libc/libc-top-half/musl/src/unistd             build/release/tinygo/lib/wasi-libc/libc-top-half/musl/src
- 	@cp -rp lib/wasi-libc/libc-top-half/sources                     build/release/tinygo/lib/wasi-libc/libc-top-half
- 	@cp -rp lib/wasi-cli/wit                                        build/release/tinygo/lib/wasi-cli/wit
--	@cp -rp llvm-project/compiler-rt/lib/builtins build/release/tinygo/lib/compiler-rt-builtins
--	@cp -rp llvm-project/compiler-rt/LICENSE.TXT  build/release/tinygo/lib/compiler-rt-builtins
-+	@cp -rp lib/compiler-rt-builtins     build/release/tinygo/lib/compiler-rt-builtins
- 	@cp -rp src                          build/release/tinygo/src
- 	@cp -rp targets                      build/release/tinygo/targets
- 
diff --git a/pkgs/by-name/ti/tinygo/Makefiles.patch b/pkgs/by-name/ti/tinygo/Makefiles.patch
new file mode 100644
index 000000000000..79d6ed1cc937
--- /dev/null
+++ b/pkgs/by-name/ti/tinygo/Makefiles.patch
@@ -0,0 +1,49 @@
+diff --git a/make/config.mk b/make/config.mk
+index 5b592d82..86481a21 100644
+--- a/make/config.mk
++++ b/make/config.mk
+@@ -20,11 +20,6 @@ LLVM_VERSIONS = 19 18 17 16 15
+ errifempty = $(if $(1),$(1),$(error $(2)))
+ detect = $(shell which $(call errifempty,$(firstword $(foreach p,$(2),$(shell command -v $(p) 2> /dev/null && echo $(p)))),failed to locate $(1) at any of: $(2)))
+ toolSearchPathsVersion = $(1)-$(2)
+-ifeq ($(uname),Darwin)
+-	# Also explicitly search Brew's copy, which is not in PATH by default.
+-	BREW_PREFIX := $(shell brew --prefix)
+-	toolSearchPathsVersion += $(BREW_PREFIX)/opt/llvm@$(2)/bin/$(1)-$(2) $(BREW_PREFIX)/opt/llvm@$(2)/bin/$(1)
+-endif
+ # First search for a custom built copy, then move on to explicitly version-tagged binaries, then just see if the tool is in path with its normal name.
+ findLLVMTool = $(call detect,$(1),$(abspath llvm-build/bin/$(1)) $(foreach ver,$(LLVM_VERSIONS),$(call toolSearchPathsVersion,$(1),$(ver))) $(1))
+ CLANG ?= $(call findLLVMTool,clang)
+diff --git a/make/release.mk b/make/release.mk
+index 89dc4c9e..b43bf814 100644
+--- a/make/release.mk
++++ b/make/release.mk
+@@ -1,9 +1,8 @@
+ # Build the release tarball and the Debian package.
+ 
+-build/release: tinygo gen-device $(if $(filter 1,$(USE_SYSTEM_BINARYEN)),,binaryen)
++build/release:
+ 	@mkdir -p build/release/tinygo/bin
+ 	@mkdir -p build/release/tinygo/lib/bdwgc
+-	@mkdir -p build/release/tinygo/lib/clang/include
+ 	@mkdir -p build/release/tinygo/lib/CMSIS/CMSIS
+ 	@mkdir -p build/release/tinygo/lib/macos-minimal-sdk
+ 	@mkdir -p build/release/tinygo/lib/mingw-w64/mingw-w64-crt/crt
+@@ -27,7 +26,6 @@ ifneq ($(USE_SYSTEM_BINARYEN),1)
+ 	@cp -p  build/wasm-opt$(EXE)         build/release/tinygo/bin
+ endif
+ 	@cp -rp lib/bdwgc/*                  build/release/tinygo/lib/bdwgc
+-	@cp -p $(abspath $(CLANG_SRC))/lib/Headers/*.h build/release/tinygo/lib/clang/include
+ 	@cp -rp lib/CMSIS/CMSIS/Include      build/release/tinygo/lib/CMSIS/CMSIS
+ 	@cp -rp lib/CMSIS/README.md          build/release/tinygo/lib/CMSIS
+ 	@cp -rp lib/macos-minimal-sdk/*      build/release/tinygo/lib/macos-minimal-sdk
+@@ -120,8 +118,7 @@ endif
+ 	@cp -rp lib/wasi-libc/libc-top-half/musl/src/unistd             build/release/tinygo/lib/wasi-libc/libc-top-half/musl/src
+ 	@cp -rp lib/wasi-libc/libc-top-half/sources                     build/release/tinygo/lib/wasi-libc/libc-top-half
+ 	@cp -rp lib/wasi-cli/wit                                        build/release/tinygo/lib/wasi-cli/wit
+-	@cp -rp ${LLVM_PROJECTDIR}/compiler-rt/lib/builtins build/release/tinygo/lib/compiler-rt-builtins
+-	@cp -rp ${LLVM_PROJECTDIR}/compiler-rt/LICENSE.TXT  build/release/tinygo/lib/compiler-rt-builtins
++	@cp -rp lib/compiler-rt-builtins     build/release/tinygo/lib/compiler-rt-builtins
+ 	@cp -rp src                          build/release/tinygo/src
+ 	@cp -rp targets                      build/release/tinygo/targets
+ 
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 817d6ce5e72d..9191ab4d0f8c 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -1,11 +1,11 @@
 {
   stdenv,
   lib,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
-  llvmPackages_20,
-  go_1_26,
+  llvmPackages_22,
+  go_1_27,
   xar,
   binaryen,
   avrdude,
@@ -18,10 +18,10 @@
 let
   # nixpkgs typically updates default llvm and go versions faster than tinygo releases
   # which ends up breaking this build. Use fixed versions for each release.
-  buildGoModule = buildGo126Module;
-  go = go_1_26;
+  buildGoModule = buildGo127Module;
+  go = go_1_27;
   llvmMajor = lib.versions.major llvm.version;
-  inherit (llvmPackages_20)
+  inherit (llvmPackages_22)
     llvm
     clang
     compiler-rt
@@ -38,13 +38,13 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "tinygo";
-  version = "0.41.1";
+  version = "0.42.0";
 
   src = fetchFromGitHub {
     owner = "tinygo-org";
     repo = "tinygo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8Zpvhx+xgC/Cjdm3zSpntLKOT4HsBU7lPWdLumWeFyw=";
+    hash = "sha256-9XIqkrq8lInPpQ7G2D5gxRs8Q+pf5ry6JMgvf6dXxds=";
     fetchSubmodules = true;
     # The public hydra server on `hydra.nixos.org` is configured with
     # `max_output_size` of 3GB. The purpose of this `postFetch` step
@@ -55,10 +55,10 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-OO8o/s71jZIypfYZCLT6jwUPyQJ89AKg3DfzTrbrD/A=";
+  vendorHash = "sha256-GkFyLorvYJ6pr1eNqV7AodilnJxitncnaaZDEav6jCo=";
 
   patches = [
-    ./0001-GNUmakefile.patch
+    ./Makefiles.patch
   ];
 
   nativeCheckInputs = [ binaryen ];
@@ -93,7 +93,7 @@ buildGoModule (finalAttrs: {
     mkdir -p lib/compiler-rt-builtins
     cp -a ${compiler-rt.src}/compiler-rt/lib/builtins/* lib/compiler-rt-builtins/
 
-    substituteInPlace GNUmakefile \
+    substituteInPlace make/release.mk \
       --replace "build/release/tinygo/bin" "$out/bin" \
       --replace "build/release/" "$out/share/"
   '';
