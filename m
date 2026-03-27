From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24
Date: Fri, 27 Mar 2026 21:13:13 +0000
Message-ID: <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
In-Reply-To: <504226@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226/commits/7272b6ad4d631566ae1cfba328e881e6e092441e
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md          |  2 +
 nixos/tests/systemd-initrd-luks-fido2.nix     | 13 +++--
 .../ca/canokey-qemu/canokey-qemu-memcpy.patch | 41 --------------
 pkgs/by-name/ca/canokey-qemu/package.nix      | 53 +++++++++++++------
 4 files changed, 46 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 9d3bb68f5c06..c59d72f7da45 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -337,6 +337,8 @@ gnuradioMinimal.override {
 
 - The `neovim` package and module now disable by default the `python3` and `ruby` providers, unused by most users and reducing closure size from 365MiB to 240MiB. Host provider executables are not exposed anymore along with the neovim wrapper. You can still refer to those using the neovim provider variables (e.g., `python3_host_prog`).
 
+- `canokey-qemu` support for `qemu` was restored (although disabled by default), after being marked as broken since nixpkgs 25.11. Please note that the format of canokey files has changed, and that some data created with older canokey-qemu release cannot be read by the current version. See the [documentation](https://github.com/canokeys/canokey-qemu/tree/v1?tab=readme-ov-file#compatibility-warning) for details.
+
 ### Deprecations {#sec-nixpkgs-release-26.05-lib-deprecations}
 
 - `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
index 002281585064..a38c97e8b0dd 100644
--- a/nixos/tests/systemd-initrd-luks-fido2.nix
+++ b/nixos/tests/systemd-initrd-luks-fido2.nix
@@ -1,11 +1,13 @@
-{ lib, pkgs, ... }:
+{
+  lib,
+  pkgs,
+  hostPkgs,
+  ...
+}:
 {
   name = "systemd-initrd-luks-fido2";
 
-  meta = {
-    # `canokey-qemu` is marked broken.
-    broken = true;
-  };
+  qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; };
 
   nodes.machine =
     { pkgs, config, ... }:
@@ -22,6 +24,7 @@
           "-device canokey,bus=usb-bus.0,file=/tmp/canokey-file"
         ];
       };
+
       boot.loader.systemd-boot.enable = true;
 
       boot.initrd.systemd.enable = true;
diff --git a/pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch b/pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch
deleted file mode 100644
index 578c687f54cf..000000000000
--- a/pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 9e59480d941c40b868ebafa5138bbc71ca87f08e Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Sat, 18 May 2024 09:55:17 +0200
-Subject: [PATCH] Fix build where memcpy is a macro
-
-I got the following compiler error with Clang 16 building for
-x86_64-apple-darwin:
-
-	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:50: error: too many arguments provided to function-like macro invocation
-	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-	                                                 ^
-	/nix/store/vw8y07yai2pjv02s1piw3r5cyhmjbddf-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
-	#define memcpy(dest, src, len)                                  \
-	        ^
-	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:3: note: parentheses are required around macro argument containing braced initializer list
-	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-	  ^
-	                (                                                                            )
-	1 error generated.
-
-Link: https://github.com/canokeys/canokey-core/pull/85
----
- canokey-core/applets/oath/oath.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/canokey-core/applets/oath/oath.c b/canokey-core/applets/oath/oath.c
-index bd8361a..2d2c0ef 100644
---- a/canokey-core/applets/oath/oath.c
-+++ b/canokey-core/applets/oath/oath.c
-@@ -41,7 +41,7 @@ int oath_install(uint8_t reset) {
- static int oath_select(const CAPDU *capdu, RAPDU *rapdu) {
-   if (P2 != 0x00) EXCEPT(SW_WRONG_P1P2);
- 
--  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-+  memcpy(RDATA, ((uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}), 7);
-   if (read_attr(OATH_FILE, ATTR_HANDLE, RDATA + 7, HANDLE_LEN) < 0) return -1;
-   LL = 7 + HANDLE_LEN;
- 
--- 
-2.44.0
-
diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
index be8235b8dda4..78030234fc0c 100644
--- a/pkgs/by-name/ca/canokey-qemu/package.nix
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -3,29 +3,30 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  python3Packages,
   unstableGitUpdater,
 }:
 stdenv.mkDerivation rec {
   pname = "canokey-qemu";
-  version = "0-unstable-2023-06-06";
-  rev = "151568c34f5e92b086b7a3a62a11c43dd39f628b";
+  version = "0-unstable-2026-03-24";
+  rev = "41044ec17ddb835b3e5acb385a2e429aa74af627";
 
   src = fetchFromGitHub {
     owner = "canokeys";
     repo = "canokey-qemu";
     inherit rev;
     fetchSubmodules = true;
-    hash = "sha256-4V/2UOgGWgL+tFJO/k90bCDjWSVyIpxw3nYi9NU/OxA=";
+    hash = "sha256-eunhMRp3HJ80kCCZbiMGNjA9b0uUMzOsSeNh61d1iJU=";
   };
 
-  patches = [
-    ./canokey-qemu-memcpy.patch
-  ];
-
   postPatch = ''
     substituteInPlace canokey-core/CMakeLists.txt \
-      --replace "COMMAND git describe --always --tags --long --abbrev=8 --dirty >>" "COMMAND echo '$rev' >>"
-  '';
+      --replace-fail "git describe --always --tags --long --abbrev=8 --dirty >>" "echo '$rev' >>"
+  ''
+  + (lib.optionalString stdenv.hostPlatform.isStatic ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "add_library(canokey-qemu SHARED" "add_library(canokey-qemu STATIC"
+  '');
 
   preConfigure = ''
     cmakeFlagsArray+=(
@@ -38,6 +39,24 @@ stdenv.mkDerivation rec {
           ++ lib.optionals stdenv.cc.isClang [
             "-Wno-error=documentation"
           ]
+          ++ lib.optionals stdenv.cc.isGNU [
+            # canokey-qemu contains a vendored copy of mbedtls, and
+            # mbedtls widely uses a pattern of starting unions with an
+            # unsigned int dummy member, and then initializing those unions to
+            # { 0 }.  The problem with this is that it only initializes that
+            # first union member, so in the common case where the non-dummy
+            # members are larger than the dummy member, they will only be
+            # partially initialized since GCC 15[1].  Upstream has added
+            # ad-hoc memset calls to mitigate this issue, but initializers are
+            # also still widely used.  To avoid the risk of using
+            # uninitialized memory, force the compiler to zero all bits of
+            # unions, not just the first element, until upstream has a
+            # systemic fix in place[2].
+            #
+            # [1]: https://gcc.gnu.org/gcc-15/changes.html
+            # [2]: https://github.com/Mbed-TLS/mbedtls/issues/9885
+            "-fzero-init-padding-bits=unions"
+          ]
         )
       }
     )
@@ -48,19 +67,19 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    python3Packages.jsonschema
+    python3Packages.jinja2
+  ];
 
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
     homepage = "https://github.com/canokeys/canokey-qemu";
-    description = "CanoKey QEMU Virt Card";
+    description = "CanoKey QEMU Virtual Card";
+    longDescription = "A virtual OPENPGP and FIDO2 card. Only for testing purpose. There is no warranty on security.";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ oxalica ];
-    # Uses a four‐year‐old patched vendored version of Mbed TLS for
-    # cryptography that doesn’t build with CMake 4. Doesn’t build with
-    # gurrent versions of `canokey-core`, either. No upstream
-    # development since 2023.
-    broken = true;
+    maintainers = with lib.maintainers; [ symphorien ];
   };
 }
