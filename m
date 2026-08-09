From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.platforms: preprocess instead of generating at eval time
Date: Sun, 09 Aug 2026 18:46:55 +0000
Message-ID: <550871.patch.0f5e91c8c21b@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871/commits/0f5e91c8c21b28c5d3346f3e78c9d8b853c979ea
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done for performance reasons, as running this logic on every
single evaluation is noticeably expensive for small package.
---
 lib/default.nix              |   4 +-
 lib/platforms/default.nix    |   1 +
 lib/platforms/generate.nix   | 221 +++++++++++++++
 lib/platforms/generate.sh    |   5 +
 lib/platforms/generated.json | 514 +++++++++++++++++++++++++++++++++++
 lib/systems/default.nix      |   2 +-
 lib/systems/doubles.nix      | 219 ---------------
 lib/tests/systems.nix        | 217 ++-------------
 8 files changed, 766 insertions(+), 417 deletions(-)
 create mode 100644 lib/platforms/default.nix
 create mode 100644 lib/platforms/generate.nix
 create mode 100755 lib/platforms/generate.sh
 create mode 100644 lib/platforms/generated.json
 delete mode 100644 lib/systems/doubles.nix

diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..5f230fcc39d2 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -96,8 +96,8 @@ let
       fileset = callLibs ./fileset;
       sources = callLibs ./sources.nix;
 
-      # back-compat aliases
-      platforms = self.systems.doubles;
+      # also `lib.systems.doubles`, but aliased for backcompat reasons
+      platforms = callLibs ./platforms;
 
       # linux kernel configuration
       kernel = callLibs ./kernel.nix;
diff --git a/lib/platforms/default.nix b/lib/platforms/default.nix
new file mode 100644
index 000000000000..d2de2225ad7b
--- /dev/null
+++ b/lib/platforms/default.nix
@@ -0,0 +1 @@
+{ lib }: lib.importJSON ./generated.json
diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
new file mode 100644
index 000000000000..edc87b930932
--- /dev/null
+++ b/lib/platforms/generate.nix
@@ -0,0 +1,221 @@
+{
+  lib ? import ../default.nix,
+}:
+let
+  /*
+    We pregenerate the lib.platforms lists for performance reasons.
+
+    To add a new system to nixpkgs:
+
+    1. Add it to this list of all the doubles we support
+
+    2. Modify `lib/systems/parse.nix` to properly handle the new system
+
+    3. Execute the `lib/platforms/generate.sh` script to regenerate the platforms data
+    ```
+  */
+  all = [
+    # primary systems at the top for fastest check-meta matching
+    "x86_64-linux"
+    "aarch64-darwin"
+    "aarch64-linux"
+
+    # Cygwin
+    "i686-cygwin"
+    "x86_64-cygwin"
+
+    # FreeBSD
+    "i686-freebsd"
+    "x86_64-freebsd"
+    "aarch64-freebsd"
+
+    # Genode
+    "aarch64-genode"
+    "i686-genode"
+    "x86_64-genode"
+
+    # illumos
+    "x86_64-solaris"
+
+    # JS
+    "javascript-ghcjs"
+
+    # Linux (excluding the primary two at the top)
+    "arc-linux"
+    "armv5tel-linux"
+    "armv6l-linux"
+    "armv7a-linux"
+    "armv7l-linux"
+    "i686-linux"
+    "loongarch64-linux"
+    "m68k-linux"
+    "sh4-linux"
+    "microblaze-linux"
+    "microblazeel-linux"
+    "mips-linux"
+    "mips64-linux"
+    "mips64el-linux"
+    "mipsel-linux"
+    "powerpc-linux"
+    "powerpc64-linux"
+    "powerpc64le-linux"
+    "riscv32-linux"
+    "riscv64-linux"
+    "s390-linux"
+    "s390x-linux"
+
+    # MMIXware
+    "mmix-mmixware"
+
+    # NetBSD
+    "aarch64-netbsd"
+    "armv6l-netbsd"
+    "armv7a-netbsd"
+    "armv7l-netbsd"
+    "i686-netbsd"
+    "m68k-netbsd"
+    "mipsel-netbsd"
+    "powerpc-netbsd"
+    "riscv32-netbsd"
+    "riscv64-netbsd"
+    "x86_64-netbsd"
+
+    # none
+    "aarch64_be-none"
+    "aarch64-none"
+    "arm-none"
+    "armv6l-none"
+    "avr-none"
+    "i686-none"
+    "microblaze-none"
+    "microblazeel-none"
+    "mips-none"
+    "mips64-none"
+    "msp430-none"
+    "or1k-none"
+    "m68k-none"
+    "powerpc-none"
+    "powerpcle-none"
+    "riscv32-none"
+    "riscv64-none"
+    "rx-none"
+    "s390-none"
+    "s390x-none"
+    "vc4-none"
+    "x86_64-none"
+
+    # OpenBSD
+    "i686-openbsd"
+    "x86_64-openbsd"
+
+    # Redox
+    "x86_64-redox"
+
+    # WASI
+    "wasm64-wasip1"
+    "wasm32-wasip1"
+
+    # Windows
+    "aarch64-windows"
+    "x86_64-windows"
+    "i686-windows"
+
+    # UEFI
+    "aarch64-uefi"
+    "x86_64-uefi"
+  ];
+
+  inherit (lib)
+    lists
+    ;
+  inherit (lib.systems) parse;
+  inherit (parse)
+    mkSystemFromString
+    doubleFromSystem
+    ;
+  inherit (lib.systems.inspect) predicates;
+  inherit (lib.attrsets) matchAttrs;
+
+  allParsed = map mkSystemFromString all;
+
+  filterDoubles = f: map doubleFromSystem (lists.filter f allParsed);
+in
+{
+  inherit all;
+
+  none = [ ];
+
+  arm = filterDoubles predicates.isAarch32;
+  armv7 = filterDoubles predicates.isArmv7;
+  aarch = filterDoubles predicates.isAarch;
+  aarch64 = filterDoubles predicates.isAarch64;
+  x86 = filterDoubles predicates.isx86;
+  i686 = filterDoubles predicates.isi686;
+  x86_64 = filterDoubles predicates.isx86_64;
+  microblaze = filterDoubles predicates.isMicroBlaze;
+  mips = filterDoubles predicates.isMips;
+  mmix = filterDoubles predicates.isMmix;
+  power = filterDoubles predicates.isPower;
+  riscv = filterDoubles predicates.isRiscV;
+  riscv32 = filterDoubles predicates.isRiscV32;
+  riscv64 = filterDoubles predicates.isRiscV64;
+  rx = filterDoubles predicates.isRx;
+  vc4 = filterDoubles predicates.isVc4;
+  or1k = filterDoubles predicates.isOr1k;
+  m68k = filterDoubles predicates.isM68k;
+  arc = filterDoubles predicates.isArc;
+  sh4 = filterDoubles predicates.isSh4;
+  s390 = filterDoubles predicates.isS390;
+  s390x = filterDoubles predicates.isS390x;
+  loongarch64 = filterDoubles predicates.isLoongArch64;
+  js = filterDoubles predicates.isJavaScript;
+
+  bigEndian = filterDoubles predicates.isBigEndian;
+  littleEndian = filterDoubles predicates.isLittleEndian;
+
+  cygwin = filterDoubles predicates.isCygwin;
+  darwin = filterDoubles predicates.isDarwin;
+  freebsd = filterDoubles predicates.isFreeBSD;
+  # Should be better, but MinGW is unclear.
+  gnu =
+    filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnu;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnueabi;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnueabihf;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnuabin32;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnuabi64;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnuabielfv1;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnuabielfv2;
+    });
+  illumos = filterDoubles predicates.isSunOS;
+  linux = filterDoubles predicates.isLinux;
+  netbsd = filterDoubles predicates.isNetBSD;
+  openbsd = filterDoubles predicates.isOpenBSD;
+  unix = filterDoubles predicates.isUnix;
+  wasi = filterDoubles predicates.isWasi;
+  redox = filterDoubles predicates.isRedox;
+  windows = filterDoubles predicates.isWindows;
+  genode = filterDoubles predicates.isGenode;
+  uefi = filterDoubles predicates.isUefi;
+
+  embedded = filterDoubles predicates.isNone;
+}
diff --git a/lib/platforms/generate.sh b/lib/platforms/generate.sh
new file mode 100755
index 000000000000..3f43082a1baf
--- /dev/null
+++ b/lib/platforms/generate.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p jq -i bash
+
+cd "$(dirname "$0")"
+nix-instantiate --eval --raw --expr 'builtins.toJSON (import ./generate.nix {})' | jq > generated.json
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
new file mode 100644
index 000000000000..2e03f75c1f35
--- /dev/null
+++ b/lib/platforms/generated.json
@@ -0,0 +1,514 @@
+{
+  "aarch": [
+    "aarch64-darwin",
+    "aarch64-linux",
+    "aarch64-freebsd",
+    "aarch64-genode",
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "aarch64-netbsd",
+    "armv6l-netbsd",
+    "armv7a-netbsd",
+    "armv7l-netbsd",
+    "aarch64_be-none",
+    "aarch64-none",
+    "arm-none",
+    "armv6l-none",
+    "aarch64-windows",
+    "aarch64-uefi"
+  ],
+  "aarch64": [
+    "aarch64-darwin",
+    "aarch64-linux",
+    "aarch64-freebsd",
+    "aarch64-genode",
+    "aarch64-netbsd",
+    "aarch64_be-none",
+    "aarch64-none",
+    "aarch64-windows",
+    "aarch64-uefi"
+  ],
+  "all": [
+    "x86_64-linux",
+    "aarch64-darwin",
+    "aarch64-linux",
+    "i686-cygwin",
+    "x86_64-cygwin",
+    "i686-freebsd",
+    "x86_64-freebsd",
+    "aarch64-freebsd",
+    "aarch64-genode",
+    "i686-genode",
+    "x86_64-genode",
+    "x86_64-solaris",
+    "javascript-ghcjs",
+    "arc-linux",
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "i686-linux",
+    "loongarch64-linux",
+    "m68k-linux",
+    "sh4-linux",
+    "microblaze-linux",
+    "microblazeel-linux",
+    "mips-linux",
+    "mips64-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "powerpc-linux",
+    "powerpc64-linux",
+    "powerpc64le-linux",
+    "riscv32-linux",
+    "riscv64-linux",
+    "s390-linux",
+    "s390x-linux",
+    "mmix-mmixware",
+    "aarch64-netbsd",
+    "armv6l-netbsd",
+    "armv7a-netbsd",
+    "armv7l-netbsd",
+    "i686-netbsd",
+    "m68k-netbsd",
+    "mipsel-netbsd",
+    "powerpc-netbsd",
+    "riscv32-netbsd",
+    "riscv64-netbsd",
+    "x86_64-netbsd",
+    "aarch64_be-none",
+    "aarch64-none",
+    "arm-none",
+    "armv6l-none",
+    "avr-none",
+    "i686-none",
+    "microblaze-none",
+    "microblazeel-none",
+    "mips-none",
+    "mips64-none",
+    "msp430-none",
+    "or1k-none",
+    "m68k-none",
+    "powerpc-none",
+    "powerpcle-none",
+    "riscv32-none",
+    "riscv64-none",
+    "rx-none",
+    "s390-none",
+    "s390x-none",
+    "vc4-none",
+    "x86_64-none",
+    "i686-openbsd",
+    "x86_64-openbsd",
+    "x86_64-redox",
+    "wasm64-wasip1",
+    "wasm32-wasip1",
+    "aarch64-windows",
+    "x86_64-windows",
+    "i686-windows",
+    "aarch64-uefi",
+    "x86_64-uefi"
+  ],
+  "arc": [
+    "arc-linux"
+  ],
+  "arm": [
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "armv6l-netbsd",
+    "armv7a-netbsd",
+    "armv7l-netbsd",
+    "arm-none",
+    "armv6l-none"
+  ],
+  "armv7": [
+    "armv7a-linux",
+    "armv7l-linux",
+    "armv7a-netbsd",
+    "armv7l-netbsd"
+  ],
+  "bigEndian": [
+    "m68k-linux",
+    "microblaze-linux",
+    "mips-linux",
+    "mips64-linux",
+    "powerpc-linux",
+    "powerpc64-linux",
+    "s390-linux",
+    "s390x-linux",
+    "mmix-mmixware",
+    "m68k-netbsd",
+    "powerpc-netbsd",
+    "aarch64_be-none",
+    "microblaze-none",
+    "mips-none",
+    "mips64-none",
+    "or1k-none",
+    "m68k-none",
+    "powerpc-none",
+    "s390-none",
+    "s390x-none"
+  ],
+  "cygwin": [
+    "i686-cygwin",
+    "x86_64-cygwin"
+  ],
+  "darwin": [
+    "aarch64-darwin"
+  ],
+  "embedded": [
+    "aarch64_be-none",
+    "aarch64-none",
+    "arm-none",
+    "armv6l-none",
+    "avr-none",
+    "i686-none",
+    "microblaze-none",
+    "microblazeel-none",
+    "mips-none",
+    "mips64-none",
+    "msp430-none",
+    "or1k-none",
+    "m68k-none",
+    "powerpc-none",
+    "powerpcle-none",
+    "riscv32-none",
+    "riscv64-none",
+    "rx-none",
+    "s390-none",
+    "s390x-none",
+    "vc4-none",
+    "x86_64-none"
+  ],
+  "freebsd": [
+    "i686-freebsd",
+    "x86_64-freebsd",
+    "aarch64-freebsd"
+  ],
+  "genode": [
+    "aarch64-genode",
+    "i686-genode",
+    "x86_64-genode"
+  ],
+  "gnu": [
+    "x86_64-linux",
+    "aarch64-linux",
+    "arc-linux",
+    "i686-linux",
+    "loongarch64-linux",
+    "m68k-linux",
+    "sh4-linux",
+    "microblaze-linux",
+    "microblazeel-linux",
+    "mips-linux",
+    "mips64-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "powerpc-linux",
+    "powerpc64le-linux",
+    "riscv32-linux",
+    "riscv64-linux",
+    "s390-linux",
+    "s390x-linux",
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "powerpc64-linux"
+  ],
+  "i686": [
+    "i686-cygwin",
+    "i686-freebsd",
+    "i686-genode",
+    "i686-linux",
+    "i686-netbsd",
+    "i686-none",
+    "i686-openbsd",
+    "i686-windows"
+  ],
+  "illumos": [
+    "x86_64-solaris"
+  ],
+  "js": [
+    "javascript-ghcjs"
+  ],
+  "linux": [
+    "x86_64-linux",
+    "aarch64-linux",
+    "arc-linux",
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "i686-linux",
+    "loongarch64-linux",
+    "m68k-linux",
+    "sh4-linux",
+    "microblaze-linux",
+    "microblazeel-linux",
+    "mips-linux",
+    "mips64-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "powerpc-linux",
+    "powerpc64-linux",
+    "powerpc64le-linux",
+    "riscv32-linux",
+    "riscv64-linux",
+    "s390-linux",
+    "s390x-linux"
+  ],
+  "littleEndian": [
+    "x86_64-linux",
+    "aarch64-darwin",
+    "aarch64-linux",
+    "i686-cygwin",
+    "x86_64-cygwin",
+    "i686-freebsd",
+    "x86_64-freebsd",
+    "aarch64-freebsd",
+    "aarch64-genode",
+    "i686-genode",
+    "x86_64-genode",
+    "x86_64-solaris",
+    "javascript-ghcjs",
+    "arc-linux",
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "i686-linux",
+    "loongarch64-linux",
+    "sh4-linux",
+    "microblazeel-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "powerpc64le-linux",
+    "riscv32-linux",
+    "riscv64-linux",
+    "aarch64-netbsd",
+    "armv6l-netbsd",
+    "armv7a-netbsd",
+    "armv7l-netbsd",
+    "i686-netbsd",
+    "mipsel-netbsd",
+    "riscv32-netbsd",
+    "riscv64-netbsd",
+    "x86_64-netbsd",
+    "aarch64-none",
+    "arm-none",
+    "armv6l-none",
+    "i686-none",
+    "microblazeel-none",
+    "msp430-none",
+    "powerpcle-none",
+    "riscv32-none",
+    "riscv64-none",
+    "rx-none",
+    "vc4-none",
+    "x86_64-none",
+    "i686-openbsd",
+    "x86_64-openbsd",
+    "x86_64-redox",
+    "wasm64-wasip1",
+    "wasm32-wasip1",
+    "aarch64-windows",
+    "x86_64-windows",
+    "i686-windows",
+    "aarch64-uefi",
+    "x86_64-uefi"
+  ],
+  "loongarch64": [
+    "loongarch64-linux"
+  ],
+  "m68k": [
+    "m68k-linux",
+    "m68k-netbsd",
+    "m68k-none"
+  ],
+  "microblaze": [
+    "microblaze-linux",
+    "microblazeel-linux",
+    "microblaze-none",
+    "microblazeel-none"
+  ],
+  "mips": [
+    "mips-linux",
+    "mips64-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "mipsel-netbsd",
+    "mips-none",
+    "mips64-none"
+  ],
+  "mmix": [
+    "mmix-mmixware"
+  ],
+  "netbsd": [
+    "aarch64-netbsd",
+    "armv6l-netbsd",
+    "armv7a-netbsd",
+    "armv7l-netbsd",
+    "i686-netbsd",
+    "m68k-netbsd",
+    "mipsel-netbsd",
+    "powerpc-netbsd",
+    "riscv32-netbsd",
+    "riscv64-netbsd",
+    "x86_64-netbsd"
+  ],
+  "none": [],
+  "openbsd": [
+    "i686-openbsd",
+    "x86_64-openbsd"
+  ],
+  "or1k": [
+    "or1k-none"
+  ],
+  "power": [
+    "powerpc-linux",
+    "powerpc64-linux",
+    "powerpc64le-linux",
+    "powerpc-netbsd",
+    "powerpc-none",
+    "powerpcle-none"
+  ],
+  "redox": [
+    "x86_64-redox"
+  ],
+  "riscv": [
+    "riscv32-linux",
+    "riscv64-linux",
+    "riscv32-netbsd",
+    "riscv64-netbsd",
+    "riscv32-none",
+    "riscv64-none"
+  ],
+  "riscv32": [
+    "riscv32-linux",
+    "riscv32-netbsd",
+    "riscv32-none"
+  ],
+  "riscv64": [
+    "riscv64-linux",
+    "riscv64-netbsd",
+    "riscv64-none"
+  ],
+  "rx": [
+    "rx-none"
+  ],
+  "s390": [
+    "s390-linux",
+    "s390x-linux",
+    "s390-none",
+    "s390x-none"
+  ],
+  "s390x": [
+    "s390x-linux",
+    "s390x-none"
+  ],
+  "sh4": [
+    "sh4-linux"
+  ],
+  "uefi": [
+    "aarch64-uefi",
+    "x86_64-uefi"
+  ],
+  "unix": [
+    "x86_64-linux",
+    "aarch64-darwin",
+    "aarch64-linux",
+    "i686-cygwin",
+    "x86_64-cygwin",
+    "i686-freebsd",
+    "x86_64-freebsd",
+    "aarch64-freebsd",
+    "x86_64-solaris",
+    "arc-linux",
+    "armv5tel-linux",
+    "armv6l-linux",
+    "armv7a-linux",
+    "armv7l-linux",
+    "i686-linux",
+    "loongarch64-linux",
+    "m68k-linux",
+    "sh4-linux",
+    "microblaze-linux",
+    "microblazeel-linux",
+    "mips-linux",
+    "mips64-linux",
+    "mips64el-linux",
+    "mipsel-linux",
+    "powerpc-linux",
+    "powerpc64-linux",
+    "powerpc64le-linux",
+    "riscv32-linux",
+    "riscv64-linux",
+    "s390-linux",
+    "s390x-linux",
+    "aarch64-netbsd",
+    "armv6l-netbsd",
+    "armv7a-netbsd",
+    "armv7l-netbsd",
+    "i686-netbsd",
+    "m68k-netbsd",
+    "mipsel-netbsd",
+    "powerpc-netbsd",
+    "riscv32-netbsd",
+    "riscv64-netbsd",
+    "x86_64-netbsd",
+    "i686-openbsd",
+    "x86_64-openbsd",
+    "x86_64-redox"
+  ],
+  "vc4": [
+    "vc4-none"
+  ],
+  "wasi": [
+    "wasm64-wasip1",
+    "wasm32-wasip1"
+  ],
+  "windows": [
+    "aarch64-windows",
+    "x86_64-windows",
+    "i686-windows"
+  ],
+  "x86": [
+    "x86_64-linux",
+    "i686-cygwin",
+    "x86_64-cygwin",
+    "i686-freebsd",
+    "x86_64-freebsd",
+    "i686-genode",
+    "x86_64-genode",
+    "x86_64-solaris",
+    "i686-linux",
+    "i686-netbsd",
+    "x86_64-netbsd",
+    "i686-none",
+    "x86_64-none",
+    "i686-openbsd",
+    "x86_64-openbsd",
+    "x86_64-redox",
+    "x86_64-windows",
+    "i686-windows",
+    "x86_64-uefi"
+  ],
+  "x86_64": [
+    "x86_64-linux",
+    "x86_64-cygwin",
+    "x86_64-freebsd",
+    "x86_64-genode",
+    "x86_64-solaris",
+    "x86_64-netbsd",
+    "x86_64-none",
+    "x86_64-openbsd",
+    "x86_64-redox",
+    "x86_64-windows",
+    "x86_64-uefi"
+  ]
+}
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 262cb722a090..40d052e2bc43 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -21,7 +21,7 @@ let
     oldestSupportedReleaseIsAtLeast
     ;
 
-  doubles = import ./doubles.nix { inherit lib; };
+  doubles = lib.platforms;
   parse = import ./parse.nix { inherit lib; };
   inspect = import ./inspect.nix { inherit lib; };
   platforms = import ./platforms.nix { inherit lib; };
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
deleted file mode 100644
index 5b3bf2630b6d..000000000000
--- a/lib/systems/doubles.nix
+++ /dev/null
@@ -1,219 +0,0 @@
-{ lib }:
-let
-  inherit (lib)
-    lists
-    splitString
-    ;
-  inherit (lib.systems) parse;
-  inherit (parse)
-    mkSystemFromSkeleton
-    mkSkeletonFromList
-    doubleFromSystem
-    ;
-  inherit (lib.systems.inspect) predicates;
-  inherit (lib.attrsets) matchAttrs;
-
-  all = [
-    # our primary systems. at the top of the list for fastest matching
-    # inside check-meta
-    "x86_64-linux"
-    "aarch64-darwin"
-    "aarch64-linux"
-
-    # Cygwin
-    "i686-cygwin"
-    "x86_64-cygwin"
-
-    # FreeBSD
-    "i686-freebsd"
-    "x86_64-freebsd"
-    "aarch64-freebsd"
-
-    # Genode
-    "aarch64-genode"
-    "i686-genode"
-    "x86_64-genode"
-
-    # illumos
-    "x86_64-solaris"
-
-    # JS
-    "javascript-ghcjs"
-
-    # Linux (excluding the primary two at the top)
-    "arc-linux"
-    "armv5tel-linux"
-    "armv6l-linux"
-    "armv7a-linux"
-    "armv7l-linux"
-    "i686-linux"
-    "loongarch64-linux"
-    "m68k-linux"
-    "sh4-linux"
-    "microblaze-linux"
-    "microblazeel-linux"
-    "mips-linux"
-    "mips64-linux"
-    "mips64el-linux"
-    "mipsel-linux"
-    "powerpc-linux"
-    "powerpc64-linux"
-    "powerpc64le-linux"
-    "riscv32-linux"
-    "riscv64-linux"
-    "s390-linux"
-    "s390x-linux"
-
-    # MMIXware
-    "mmix-mmixware"
-
-    # NetBSD
-    "aarch64-netbsd"
-    "armv6l-netbsd"
-    "armv7a-netbsd"
-    "armv7l-netbsd"
-    "i686-netbsd"
-    "m68k-netbsd"
-    "mipsel-netbsd"
-    "powerpc-netbsd"
-    "riscv32-netbsd"
-    "riscv64-netbsd"
-    "x86_64-netbsd"
-
-    # none
-    "aarch64_be-none"
-    "aarch64-none"
-    "arm-none"
-    "armv6l-none"
-    "avr-none"
-    "i686-none"
-    "microblaze-none"
-    "microblazeel-none"
-    "mips-none"
-    "mips64-none"
-    "msp430-none"
-    "or1k-none"
-    "m68k-none"
-    "powerpc-none"
-    "powerpcle-none"
-    "riscv32-none"
-    "riscv64-none"
-    "rx-none"
-    "s390-none"
-    "s390x-none"
-    "vc4-none"
-    "x86_64-none"
-
-    # OpenBSD
-    "i686-openbsd"
-    "x86_64-openbsd"
-
-    # Redox
-    "x86_64-redox"
-
-    # WASI
-    "wasm64-wasip1"
-    "wasm32-wasip1"
-
-    # Windows
-    "aarch64-windows"
-    "x86_64-windows"
-    "i686-windows"
-
-    # UEFI
-    "aarch64-uefi"
-    "x86_64-uefi"
-  ];
-
-  uncheckedSystemFromString =
-    let
-      systemType = {
-        _type = "system";
-      };
-    in
-    s: mkSystemFromSkeleton (mkSkeletonFromList (splitString "-" s)) // systemType;
-
-  allParsed = map uncheckedSystemFromString all;
-
-  filterDoubles = f: map doubleFromSystem (lists.filter f allParsed);
-
-in
-{
-  inherit all;
-
-  none = [ ];
-
-  arm = filterDoubles predicates.isAarch32;
-  armv7 = filterDoubles predicates.isArmv7;
-  aarch = filterDoubles predicates.isAarch;
-  aarch64 = filterDoubles predicates.isAarch64;
-  x86 = filterDoubles predicates.isx86;
-  i686 = filterDoubles predicates.isi686;
-  x86_64 = filterDoubles predicates.isx86_64;
-  microblaze = filterDoubles predicates.isMicroBlaze;
-  mips = filterDoubles predicates.isMips;
-  mmix = filterDoubles predicates.isMmix;
-  power = filterDoubles predicates.isPower;
-  riscv = filterDoubles predicates.isRiscV;
-  riscv32 = filterDoubles predicates.isRiscV32;
-  riscv64 = filterDoubles predicates.isRiscV64;
-  rx = filterDoubles predicates.isRx;
-  vc4 = filterDoubles predicates.isVc4;
-  or1k = filterDoubles predicates.isOr1k;
-  m68k = filterDoubles predicates.isM68k;
-  arc = filterDoubles predicates.isArc;
-  sh4 = filterDoubles predicates.isSh4;
-  s390 = filterDoubles predicates.isS390;
-  s390x = filterDoubles predicates.isS390x;
-  loongarch64 = filterDoubles predicates.isLoongArch64;
-  js = filterDoubles predicates.isJavaScript;
-
-  bigEndian = filterDoubles predicates.isBigEndian;
-  littleEndian = filterDoubles predicates.isLittleEndian;
-
-  cygwin = filterDoubles predicates.isCygwin;
-  darwin = filterDoubles predicates.isDarwin;
-  freebsd = filterDoubles predicates.isFreeBSD;
-  # Should be better, but MinGW is unclear.
-  gnu =
-    filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnu;
-    })
-    ++ filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnueabi;
-    })
-    ++ filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnueabihf;
-    })
-    ++ filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnuabin32;
-    })
-    ++ filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnuabi64;
-    })
-    ++ filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnuabielfv1;
-    })
-    ++ filterDoubles (matchAttrs {
-      kernel = parse.kernels.linux;
-      abi = parse.abis.gnuabielfv2;
-    });
-  illumos = filterDoubles predicates.isSunOS;
-  linux = filterDoubles predicates.isLinux;
-  netbsd = filterDoubles predicates.isNetBSD;
-  openbsd = filterDoubles predicates.isOpenBSD;
-  unix = filterDoubles predicates.isUnix;
-  wasi = filterDoubles predicates.isWasi;
-  redox = filterDoubles predicates.isRedox;
-  windows = filterDoubles predicates.isWindows;
-  genode = filterDoubles predicates.isGenode;
-  uefi = filterDoubles predicates.isUefi;
-
-  embedded = filterDoubles predicates.isNone;
-}
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index a27861b09253..5ade83b53a00 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -31,204 +31,31 @@ let
 
 in
 lib.runTests (
-  # We assert that the new algorithmic way of generating these lists matches the
-  # way they were hard-coded before.
+  # Computing the lib.platforms lists is surprisingly expensive, since all 70+
+  # system doubles needs to be first parsed into a system attribute, and then
+  # filtered with matchAttrs to see whether they match linux, darwin, gnu, etc.
   #
-  # One might think "if we exhaustively test, what's the point of procedurally
-  # calculating the lists anyway?". The answer is one can mindlessly update these
-  # tests as new platforms become supported, and then just give the diff a quick
-  # sanity check before committing :).
-
-  (with lib.systems.doubles; {
-    testall = mseteq all (
-      linux
-      ++ darwin
-      ++ freebsd
-      ++ openbsd
-      ++ netbsd
-      ++ illumos
-      ++ wasi
-      ++ windows
-      ++ cygwin
-      ++ embedded
-      ++ mmix
-      ++ js
-      ++ genode
-      ++ redox
-      ++ uefi
-    );
-
-    testarm = mseteq arm [
-      "armv5tel-linux"
-      "armv6l-linux"
-      "armv6l-netbsd"
-      "armv6l-none"
-      "armv7a-linux"
-      "armv7a-netbsd"
-      "armv7l-linux"
-      "armv7l-netbsd"
-      "arm-none"
-    ];
-    testarmv7 = mseteq armv7 [
-      "armv7a-linux"
-      "armv7l-linux"
-      "armv7a-netbsd"
-      "armv7l-netbsd"
-    ];
-    testi686 = mseteq i686 [
-      "i686-linux"
-      "i686-freebsd"
-      "i686-genode"
-      "i686-netbsd"
-      "i686-openbsd"
-      "i686-cygwin"
-      "i686-windows"
-      "i686-none"
-    ];
-    testmips = mseteq mips [
-      "mips-none"
-      "mips64-none"
-      "mips-linux"
-      "mips64-linux"
-      "mips64el-linux"
-      "mipsel-linux"
-      "mipsel-netbsd"
-    ];
-    testmmix = mseteq mmix [ "mmix-mmixware" ];
-    testpower = mseteq power [
-      "powerpc-linux"
-      "powerpc-netbsd"
-      "powerpc-none"
-      "powerpc64-linux"
-      "powerpc64le-linux"
-      "powerpcle-none"
-    ];
-    testriscv = mseteq riscv [
-      "riscv32-linux"
-      "riscv64-linux"
-      "riscv32-netbsd"
-      "riscv64-netbsd"
-      "riscv32-none"
-      "riscv64-none"
-    ];
-    testriscv32 = mseteq riscv32 [
-      "riscv32-linux"
-      "riscv32-netbsd"
-      "riscv32-none"
-    ];
-    testriscv64 = mseteq riscv64 [
-      "riscv64-linux"
-      "riscv64-netbsd"
-      "riscv64-none"
-    ];
-    tests390x = mseteq s390x [
-      "s390x-linux"
-      "s390x-none"
-    ];
-    testx86_64 = mseteq x86_64 [
-      "x86_64-linux"
-      "x86_64-freebsd"
-      "x86_64-genode"
-      "x86_64-redox"
-      "x86_64-openbsd"
-      "x86_64-netbsd"
-      "x86_64-cygwin"
-      "x86_64-solaris"
-      "x86_64-windows"
-      "x86_64-none"
-      "x86_64-uefi"
-    ];
-
-    testcygwin = mseteq cygwin [
-      "i686-cygwin"
-      "x86_64-cygwin"
-    ];
-    testdarwin = mseteq darwin [
-      "aarch64-darwin"
-    ];
-    testfreebsd = mseteq freebsd [
-      "aarch64-freebsd"
-      "i686-freebsd"
-      "x86_64-freebsd"
-    ];
-    testgenode = mseteq genode [
-      "aarch64-genode"
-      "i686-genode"
-      "x86_64-genode"
-    ];
-    testredox = mseteq redox [ "x86_64-redox" ];
-    testgnu = mseteq gnu linux; # ++ kfreebsd ++ ...
-    testillumos = mseteq illumos [ "x86_64-solaris" ];
-    testlinux = mseteq linux [
-      "aarch64-linux"
-      "arc-linux"
-      "armv5tel-linux"
-      "armv6l-linux"
-      "armv7a-linux"
-      "armv7l-linux"
-      "i686-linux"
-      "loongarch64-linux"
-      "m68k-linux"
-      "sh4-linux"
-      "microblaze-linux"
-      "microblazeel-linux"
-      "mips-linux"
-      "mips64-linux"
-      "mips64el-linux"
-      "mipsel-linux"
-      "powerpc-linux"
-      "powerpc64-linux"
-      "powerpc64le-linux"
-      "riscv32-linux"
-      "riscv64-linux"
-      "s390-linux"
-      "s390x-linux"
-      "x86_64-linux"
-    ];
-    testnetbsd = mseteq netbsd [
-      "aarch64-netbsd"
-      "armv6l-netbsd"
-      "armv7a-netbsd"
-      "armv7l-netbsd"
-      "i686-netbsd"
-      "m68k-netbsd"
-      "mipsel-netbsd"
-      "powerpc-netbsd"
-      "riscv32-netbsd"
-      "riscv64-netbsd"
-      "x86_64-netbsd"
-    ];
-    testopenbsd = mseteq openbsd [
-      "i686-openbsd"
-      "x86_64-openbsd"
-    ];
-    testwindows = mseteq windows [
-      "aarch64-windows"
-      "i686-windows"
-      "x86_64-windows"
-    ];
-    testunix = mseteq unix (
-      linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox
-    );
-  })
+  # We could just compute the platforms based on the doubles alone (if the
+  # string ends in linux, it's a linux system). But this wouldn't work well for
+  # complicated platforms like bigEndian. Instead, we choose to keep our complex
+  # logic for generating the platforms, but preprocess it into a
+  # `platforms/generated.json` file. Whenever we want to support a new system, we
+  # just add it to the list of all systems in platforms/generate.nix, and then
+  # regenerate the data.
+  #
+  # This test just enforces that generating the doubles fresh gives the same
+  # result as the preprocessed doubles.
+  (
+    let
+      generatedPlatforms = import ../platforms/generate.nix { inherit lib; };
+    in
+    lib.mapAttrs' (name: generatedPlatform: {
+      name = "test" + name;
+      value = mseteq lib.platforms.${name} generatedPlatform;
+    }) generatedPlatforms
+  )
 
   // {
-    test_platforms_pass_typecheck = {
-      # To improve performance, the result of parsing all 70+ systems in
-      # `lib.platforms` into their attrset representations aren't typechecked.
-      # The results are expected to be constant, and avoiding the slow
-      # validation gives a meaningful improvement to evaluation speed. We ensure
-      # that all systems pass validation here
-      expr = builtins.filter (
-        system:
-        let
-          evalResult = builtins.tryEval (lib.systems.parse.mkSystemFromString system);
-        in
-        evalResult.success == false
-      ) lib.platforms.all;
-
-      expected = [ ];
-    };
     test_equals_example_x86_64-linux = {
       expr = lib.systems.equals (lib.systems.elaborate "x86_64-linux") (
         lib.systems.elaborate "x86_64-linux"
