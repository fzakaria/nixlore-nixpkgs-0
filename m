From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micropython: 1.27.0 -> 1.29.0
Date: Sun, 15 Nov 2026 11:00:27 +0000
Message-ID: <588549.patch.2e61f04df8ad@nixpkgs.nixlore.dev>
In-Reply-To: <588549@nixpkgs.nixlore.dev>
References: <588549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588549/commits/2e61f04df8add839850bb572c4ffd3a33d116eec
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../micropython/fix-cross-compilation.patch   |  8 +++---
 .../mi/micropython/fix-mpy-cross-path.patch   | 13 ---------
 pkgs/by-name/mi/micropython/package.nix       | 28 ++-----------------
 3 files changed, 7 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/mi/micropython/fix-mpy-cross-path.patch

diff --git a/pkgs/by-name/mi/micropython/fix-cross-compilation.patch b/pkgs/by-name/mi/micropython/fix-cross-compilation.patch
index cfbae1de1c3c..385e63d24f92 100644
--- a/pkgs/by-name/mi/micropython/fix-cross-compilation.patch
+++ b/pkgs/by-name/mi/micropython/fix-cross-compilation.patch
@@ -1,6 +1,6 @@
 --- a/ports/unix/Makefile
 +++ b/ports/unix/Makefile
-@@ -31,7 +31,7 @@
+@@ -38,7 +38,7 @@
  QSTR_GLOBAL_DEPENDENCIES += $(VARIANT_DIR)/mpconfigvariant.h
  
  # OS name, for simple autoconfig
@@ -9,7 +9,7 @@
  
  # include py core make definitions
  include $(TOP)/py/py.mk
-@@ -151,7 +151,7 @@
+@@ -156,7 +156,7 @@
  # If the variant enables it, enable modbluetooth.
  ifeq ($(MICROPY_PY_BLUETOOTH),1)
  ifeq ($(MICROPY_BLUETOOTH_BTSTACK),1)
@@ -18,8 +18,8 @@
  
  # Figure out which BTstack transport to use.
  ifeq ($(HAVE_LIBUSB),1)
-@@ -180,8 +180,8 @@
-  endif
+@@ -181,8 +181,8 @@
+ LIBFFI_LDFLAGS = $(BUILD)/lib/libffi/out/lib/libffi.a
  else
  # Use system version of libffi.
 -LIBFFI_CFLAGS := $(shell pkg-config --cflags libffi)
diff --git a/pkgs/by-name/mi/micropython/fix-mpy-cross-path.patch b/pkgs/by-name/mi/micropython/fix-mpy-cross-path.patch
deleted file mode 100644
index a69b021c7062..000000000000
--- a/pkgs/by-name/mi/micropython/fix-mpy-cross-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/mpy-cross/mpy_cross/__init__.py
-+++ b/mpy-cross/mpy_cross/__init__.py
-@@ -61,6 +61,10 @@
- def _find_mpy_cross_binary(mpy_cross):
-     if mpy_cross:
-         return mpy_cross
-+    # Check for MPY_CROSS environment variable first (for cross-compilation)
-+    env_mpy_cross = os.environ.get("MPY_CROSS")
-+    if env_mpy_cross:
-+        return env_mpy_cross
-     return os.path.abspath(os.path.join(os.path.dirname(__file__), "../build/mpy-cross"))
- 
- 
diff --git a/pkgs/by-name/mi/micropython/package.nix b/pkgs/by-name/mi/micropython/package.nix
index 8ffebb9b0fb6..10ebd982db48 100644
--- a/pkgs/by-name/mi/micropython/package.nix
+++ b/pkgs/by-name/mi/micropython/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   python3,
   libffi,
@@ -12,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "micropython";
-  version = "1.27.0";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "micropython";
     repo = "micropython";
     tag = "v${version}";
-    hash = "sha256-q1lpWEZbguH9EbDKa121C1Rro2Rjn6duVKcwj8RZtdQ=";
+    hash = "sha256-eTp7XuVG5X/2WlwDzB8e85YXUd1LIHLwm7VhGHsXPY4=";
     fetchSubmodules = true;
 
     # remove unused libraries from rp2 port's SDK. we leave this and the other
@@ -32,28 +31,7 @@ stdenv.mkDerivation rec {
     '';
   };
 
-  patches = [
-    # Fixes Mbed TLS submodule build with GCC 14.
-    #
-    # See:
-    # * <https://github.com/openwrt/openwrt/pull/15479>
-    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/openwrt/openwrt/52b6c9247997e51a97f13bb9e94749bc34e2d52e/package/libs/mbedtls/patches/100-fix-gcc14-build.patch";
-      stripLen = 1;
-      extraPrefix = "lib/mbedtls/";
-      hash = "sha256-Sllp/iWWEhykMJ3HALw5KzR4ta22120Jcl51JZCkZE0=";
-    })
-    ./fix-cross-compilation.patch
-    ./fix-mpy-cross-path.patch
-    # fix CVE-2026-1998
-    # https://github.com/micropython/micropython/issues/18639
-    # https://github.com/micropython/micropython/pull/18671
-    (fetchpatch {
-      url = "https://github.com/dpgeorge/micropython/commit/570744d06c5ba9dba59b4c3f432ca4f0abd396b6.patch";
-      hash = "sha256-j8xr4oqmrsYumJvyA71bx+/dg2HiUxSxdjKUR/2sclI=";
-    })
-  ];
+  patches = [ ./fix-cross-compilation.patch ];
 
   postPatch = ''
     # Fix cross-compilation by replacing uname and pkg-config
