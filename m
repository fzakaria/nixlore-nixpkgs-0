From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: 0.42.0 -> 0.43.0
Date: Wed, 14 Oct 2026 13:15:25 +0000
Message-ID: <574004.patch.d86ffd960703@nixpkgs.nixlore.dev>
In-Reply-To: <574004@nixpkgs.nixlore.dev>
References: <574004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574004/commits/d86ffd9607032f522eb157eb3e6e0ef002865bbf
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/Makefiles.patch | 10 +++++-----
 pkgs/by-name/ti/tinygo/package.nix     |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ti/tinygo/Makefiles.patch b/pkgs/by-name/ti/tinygo/Makefiles.patch
index 79d6ed1cc937..cbcc98e9295f 100644
--- a/pkgs/by-name/ti/tinygo/Makefiles.patch
+++ b/pkgs/by-name/ti/tinygo/Makefiles.patch
@@ -1,5 +1,5 @@
 diff --git a/make/config.mk b/make/config.mk
-index 5b592d82..86481a21 100644
+index 020024e4..f1020ed7 100644
 --- a/make/config.mk
 +++ b/make/config.mk
 @@ -20,11 +20,6 @@ LLVM_VERSIONS = 19 18 17 16 15
@@ -15,7 +15,7 @@ index 5b592d82..86481a21 100644
  findLLVMTool = $(call detect,$(1),$(abspath llvm-build/bin/$(1)) $(foreach ver,$(LLVM_VERSIONS),$(call toolSearchPathsVersion,$(1),$(ver))) $(1))
  CLANG ?= $(call findLLVMTool,clang)
 diff --git a/make/release.mk b/make/release.mk
-index 89dc4c9e..b43bf814 100644
+index bf2e0f09..4ea9e581 100644
 --- a/make/release.mk
 +++ b/make/release.mk
 @@ -1,9 +1,8 @@
@@ -29,7 +29,7 @@ index 89dc4c9e..b43bf814 100644
  	@mkdir -p build/release/tinygo/lib/CMSIS/CMSIS
  	@mkdir -p build/release/tinygo/lib/macos-minimal-sdk
  	@mkdir -p build/release/tinygo/lib/mingw-w64/mingw-w64-crt/crt
-@@ -27,7 +26,6 @@ ifneq ($(USE_SYSTEM_BINARYEN),1)
+@@ -29,7 +28,6 @@ ifneq ($(USE_SYSTEM_BINARYEN),1)
  	@cp -p  build/wasm-opt$(EXE)         build/release/tinygo/bin
  endif
  	@cp -rp lib/bdwgc/*                  build/release/tinygo/lib/bdwgc
@@ -37,10 +37,10 @@ index 89dc4c9e..b43bf814 100644
  	@cp -rp lib/CMSIS/CMSIS/Include      build/release/tinygo/lib/CMSIS/CMSIS
  	@cp -rp lib/CMSIS/README.md          build/release/tinygo/lib/CMSIS
  	@cp -rp lib/macos-minimal-sdk/*      build/release/tinygo/lib/macos-minimal-sdk
-@@ -120,8 +118,7 @@ endif
- 	@cp -rp lib/wasi-libc/libc-top-half/musl/src/unistd             build/release/tinygo/lib/wasi-libc/libc-top-half/musl/src
+@@ -125,8 +123,7 @@ endif
  	@cp -rp lib/wasi-libc/libc-top-half/sources                     build/release/tinygo/lib/wasi-libc/libc-top-half
  	@cp -rp lib/wasi-cli/wit                                        build/release/tinygo/lib/wasi-cli/wit
+ 	@cp -rp lib/xtensa/include                                      build/release/tinygo/lib/xtensa
 -	@cp -rp ${LLVM_PROJECTDIR}/compiler-rt/lib/builtins build/release/tinygo/lib/compiler-rt-builtins
 -	@cp -rp ${LLVM_PROJECTDIR}/compiler-rt/LICENSE.TXT  build/release/tinygo/lib/compiler-rt-builtins
 +	@cp -rp lib/compiler-rt-builtins     build/release/tinygo/lib/compiler-rt-builtins
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index 9191ab4d0f8c..609f8fdc3236 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -38,13 +38,13 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "tinygo";
-  version = "0.42.0";
+  version = "0.43.0";
 
   src = fetchFromGitHub {
     owner = "tinygo-org";
     repo = "tinygo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9XIqkrq8lInPpQ7G2D5gxRs8Q+pf5ry6JMgvf6dXxds=";
+    hash = "sha256-TB0M1MCDIsDGfNHm5XJu9Cip/M6XxQ6zjcjRI+W5o/I=";
     fetchSubmodules = true;
     # The public hydra server on `hydra.nixos.org` is configured with
     # `max_output_size` of 3GB. The purpose of this `postFetch` step
