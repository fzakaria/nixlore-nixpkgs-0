From: "viberaven" <viberaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.27.0 -> 1.29.0
Date: Sun, 15 Nov 2026 12:19:54 +0000
Message-ID: <588549.c6894215295@nixpkgs.nixlore.dev>
In-Reply-To: <588549@nixpkgs.nixlore.dev>
References: <588549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588549#issuecomment-6894215295
X-GitHub-Login: viberaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up with an actual **x86_64-linux → aarch64-linux cross-build** at PR head `1b63c9cf7eac827224e7594c2d3f4be3bcf28d0e` (Nix 2.34.9, the PR's GCC 16.2.0 toolchain).

**Confirmed: the unchanged PR fails, and restoring the refreshed cross-compilation patch fixes this build.**

I extracted the exact PR tree and ran:

```sh
nix-build --no-out-link -A pkgsCross.aarch64-multiplatform.micropython .
```

Without the fix, the log contains:

```text
bash: line 1: pkg-config: command not found
bash: line 1: pkg-config: command not found
...
undefined reference to `ffi_prep_cif'
undefined reference to `ffi_call'
undefined reference to `ffi_closure_alloc'
...
collect2: error: ld returned 1 exit status
make: *** [../../py/mkrules.mk:247: build-standard/micropython] Error 1
```

With the patch below, the build, installation and fixup succeed. Output:

```text
/nix/store/cb66rh3ylih87i3fzs7gwkz509qw5zk6-micropython-aarch64-unknown-linux-gnu-1.29.0
```

`readelf` confirms `Machine: AArch64`, `NEEDED: libffi.so.8`, and a RUNPATH to the target AArch64 libffi. I also applied the exact combined diff below to a clean PR snapshot and verified that the command above resolves to the same successful derivation/output.

Only `fix-cross-compilation.patch` needed refreshing/restoring for this build; the other three removed patches stayed absent, including the mpy-cross path patch. This is cross-compilation/link verification, **not a target runtime test**: Nix skips the package's check phase for this cross build. It also does not exercise cross-OS `uname` selection or the optional Bluetooth/libusb configuration.

To apply manually, save the following diff as `micropython-1.29-cross.patch`, then run from the nixpkgs root at this PR head:

```sh
git apply --check micropython-1.29-cross.patch
git apply micropython-1.29-cross.patch
nix-build --no-out-link -A pkgsCross.aarch64-multiplatform.micropython .
```

The combined diff restores the version-adjusted Makefile patch, re-enables it in `package.nix`, and removes the unused `fetchpatch` argument. The existing `postPatch` substitutions then work again.

```diff
diff --git a/pkgs/by-name/mi/micropython/package.nix b/pkgs/by-name/mi/micropython/package.nix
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
@@ -31,6 +30,8 @@
       rm -rf $out/lib/pico-sdk/lib/{tinyusb,lwip,btstack}
     '';
   };
+
+  patches = [ ./fix-cross-compilation.patch ];
 
   postPatch = ''
     # Fix cross-compilation by replacing uname and pkg-config
diff --git a/pkgs/by-name/mi/micropython/fix-cross-compilation.patch b/pkgs/by-name/mi/micropython/fix-cross-compilation.patch
new file mode 100644
--- /dev/null
+++ b/pkgs/by-name/mi/micropython/fix-cross-compilation.patch
@@ -0,0 +1,31 @@
+--- a/ports/unix/Makefile
++++ b/ports/unix/Makefile
+@@ -38,7 +38,7 @@
+ QSTR_GLOBAL_DEPENDENCIES += $(VARIANT_DIR)/mpconfigvariant.h
+ 
+ # OS name, for simple autoconfig
+-UNAME_S := $(shell uname -s)
++UNAME_S := @UNAME_S@
+ 
+ # include py core make definitions
+ include $(TOP)/py/py.mk
+@@ -156,7 +156,7 @@
+ # If the variant enables it, enable modbluetooth.
+ ifeq ($(MICROPY_PY_BLUETOOTH),1)
+ ifeq ($(MICROPY_BLUETOOTH_BTSTACK),1)
+-HAVE_LIBUSB := $(shell (which pkg-config > /dev/null && pkg-config --exists libusb-1.0) 2>/dev/null && echo '1')
++HAVE_LIBUSB := $(shell (which @PKG_CONFIG@ > /dev/null && @PKG_CONFIG@ --exists libusb-1.0) 2>/dev/null && echo '1')
+ 
+ # Figure out which BTstack transport to use.
+ ifeq ($(HAVE_LIBUSB),1)
+@@ -181,8 +181,8 @@
+ LIBFFI_LDFLAGS = $(BUILD)/lib/libffi/out/lib/libffi.a
+ else
+ # Use system version of libffi.
+-LIBFFI_CFLAGS := $(shell pkg-config --cflags libffi)
+-LIBFFI_LDFLAGS := $(shell pkg-config --libs libffi)
++LIBFFI_CFLAGS := $(shell @PKG_CONFIG@ --cflags libffi)
++LIBFFI_LDFLAGS := $(shell @PKG_CONFIG@ --libs libffi)
+ endif
+ 
+ ifeq ($(UNAME_S),Linux)
```

Disclosure: prepared, cross-build tested and posted using OpenAI Codex (GPT-6 Astra), at the requesting user's direction.
