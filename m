From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_060/100]_tinygo:_0.44.0_=E2=86=92_0.45.0?=
Date: Sun, 06 Dec 2026 17:29:09 +0000
Message-ID: <598381.patch.524d846eaff1@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/524d846eaff1520bd6de87e03835bee6286a25d9
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/Makefiles.patch | 26 +++++++++++++-------------
 pkgs/by-name/ti/tinygo/package.nix     |  6 +++---
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ti/tinygo/Makefiles.patch b/pkgs/by-name/ti/tinygo/Makefiles.patch
index cbcc98e9295f..e61d5fc760bc 100644
--- a/pkgs/by-name/ti/tinygo/Makefiles.patch
+++ b/pkgs/by-name/ti/tinygo/Makefiles.patch
@@ -1,7 +1,7 @@
-diff --git a/make/config.mk b/make/config.mk
-index 020024e4..f1020ed7 100644
---- a/make/config.mk
-+++ b/make/config.mk
+diff --git c/make/config.mk i/make/config.mk
+index 8e7dd810..96890ef6 100644
+--- c/make/config.mk
++++ i/make/config.mk
 @@ -20,11 +20,6 @@ LLVM_VERSIONS = 19 18 17 16 15
  errifempty = $(if $(1),$(1),$(error $(2)))
  detect = $(shell which $(call errifempty,$(firstword $(foreach p,$(2),$(shell command -v $(p) 2> /dev/null && echo $(p)))),failed to locate $(1) at any of: $(2)))
@@ -14,10 +14,10 @@ index 020024e4..f1020ed7 100644
  # First search for a custom built copy, then move on to explicitly version-tagged binaries, then just see if the tool is in path with its normal name.
  findLLVMTool = $(call detect,$(1),$(abspath llvm-build/bin/$(1)) $(foreach ver,$(LLVM_VERSIONS),$(call toolSearchPathsVersion,$(1),$(ver))) $(1))
  CLANG ?= $(call findLLVMTool,clang)
-diff --git a/make/release.mk b/make/release.mk
-index bf2e0f09..4ea9e581 100644
---- a/make/release.mk
-+++ b/make/release.mk
+diff --git c/make/release.mk i/make/release.mk
+index 054edd98..52ae8bdf 100644
+--- c/make/release.mk
++++ i/make/release.mk
 @@ -1,9 +1,8 @@
  # Build the release tarball and the Debian package.
  
@@ -37,13 +37,13 @@ index bf2e0f09..4ea9e581 100644
  	@cp -rp lib/CMSIS/CMSIS/Include      build/release/tinygo/lib/CMSIS/CMSIS
  	@cp -rp lib/CMSIS/README.md          build/release/tinygo/lib/CMSIS
  	@cp -rp lib/macos-minimal-sdk/*      build/release/tinygo/lib/macos-minimal-sdk
-@@ -125,8 +123,7 @@ endif
- 	@cp -rp lib/wasi-libc/libc-top-half/sources                     build/release/tinygo/lib/wasi-libc/libc-top-half
- 	@cp -rp lib/wasi-cli/wit                                        build/release/tinygo/lib/wasi-cli/wit
+@@ -127,8 +125,7 @@ endif
+ 	@cp -rp lib/wasi-libc-lockfile-stub.c                           build/release/tinygo/lib
+ 	@cp -rp lib/wasi-libc/wasi/p2/wit                                build/release/tinygo/lib/wasi-libc/wasi/p2
  	@cp -rp lib/xtensa/include                                      build/release/tinygo/lib/xtensa
 -	@cp -rp ${LLVM_PROJECTDIR}/compiler-rt/lib/builtins build/release/tinygo/lib/compiler-rt-builtins
 -	@cp -rp ${LLVM_PROJECTDIR}/compiler-rt/LICENSE.TXT  build/release/tinygo/lib/compiler-rt-builtins
 +	@cp -rp lib/compiler-rt-builtins     build/release/tinygo/lib/compiler-rt-builtins
- 	@cp -rp src                          build/release/tinygo/src
- 	@cp -rp targets                      build/release/tinygo/targets
+ 	@cp -rp src                          build/release/tinygo/
+ 	@cp -rp targets                      build/release/tinygo/
  
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index e9c3e075f3a6..c6eea157fdc7 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -38,7 +38,7 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "tinygo";
-  version = "0.44.0";
+  version = "0.45.0";
 
   __structuredAttrs = true;
 
@@ -46,7 +46,7 @@ buildGoModule (finalAttrs: {
     owner = "tinygo-org";
     repo = "tinygo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qf8/PtNaUdZEz8nn8oYdj0MWoSGzzHPC3AsjNo7zmRs=";
+    hash = "sha256-avq0HGLXNgKEOKYVui03votIikIPielonlIATgwRvyU=";
     fetchSubmodules = true;
     # The public hydra server on `hydra.nixos.org` is configured with
     # `max_output_size` of 3GB. The purpose of this `postFetch` step
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-PWU4bZOPdFFXDPG6FN8LbdJ0nKAri8o03nizvZ5rSWM=";
+  vendorHash = "sha256-tnyPygCaBv7I73SA1GSjr+/n4JWfh1d6KJARHKTAw0w=";
 
   patches = [
     ./Makefiles.patch
