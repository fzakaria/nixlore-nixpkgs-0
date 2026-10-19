From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bpftool: rename from bpftools
Date: Mon, 19 Oct 2026 18:32:42 +0000
Message-ID: <576066.patch.83cb46314b82@nixpkgs.nixlore.dev>
In-Reply-To: <576066@nixpkgs.nixlore.dev>
References: <576066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576066/commits/83cb46314b8220ca484da45a10f4a28209166276
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream calls the package bpftool.
---
 pkgs/by-name/an/ananicy-cpp/package.nix       |  4 +-
 .../include-asm-types-for-powerpc64.patch     | 12 +++
 pkgs/by-name/bp/bpftool/package.nix           | 93 +++++++++++++++++++
 .../include-asm-types-for-powerpc64.patch     | 12 ---
 pkgs/by-name/bp/bpftools/package.nix          | 93 -------------------
 pkgs/by-name/bp/bpftune/package.nix           |  4 +-
 pkgs/by-name/ec/ecapture/package.nix          |  4 +-
 pkgs/by-name/ne/networkmanager/package.nix    |  4 +-
 pkgs/by-name/xd/xdp-tools/package.nix         |  4 +-
 .../os-specific/linux/kernel/ebpf-headers.nix |  4 +-
 pkgs/os-specific/linux/scx/scx_cscheds.nix    |  4 +-
 pkgs/os-specific/linux/sysdig/default.nix     |  4 +-
 pkgs/os-specific/linux/systemd/default.nix    |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 14 files changed, 124 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch
 create mode 100644 pkgs/by-name/bp/bpftool/package.nix
 delete mode 100644 pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch
 delete mode 100644 pkgs/by-name/bp/bpftools/package.nix

diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
index 4d0d9b9aa8eb..b4b4eb38ca3c 100644
--- a/pkgs/by-name/an/ananicy-cpp/package.nix
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -10,7 +10,7 @@
   systemd,
   libbpf,
   elfutils,
-  bpftools,
+  bpftool,
   pcre2,
   zlib,
   withBpf ? true,
@@ -44,7 +44,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals withBpf [
-    bpftools
+    bpftool
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch b/pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch
new file mode 100644
index 000000000000..9d0a1930dcf0
--- /dev/null
+++ b/pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch
@@ -0,0 +1,12 @@
+diff '--color=auto' -ruN a/tools/include/uapi/linux/types.h b/tools/include/uapi/linux/types.h
+--- a/tools/include/uapi/linux/types.h	2025-05-18 06:26:10.000000000 +0000
++++ b/tools/include/uapi/linux/types.h	2025-07-04 08:00:39.772748792 +0000
+@@ -2,7 +2,7 @@
+ #ifndef _UAPI_LINUX_TYPES_H
+ #define _UAPI_LINUX_TYPES_H
+ 
+-#include <asm-generic/int-ll64.h>
++#include <asm/types.h>
+ 
+ /* copied from linux:include/uapi/linux/types.h */
+ #define __bitwise
diff --git a/pkgs/by-name/bp/bpftool/package.nix b/pkgs/by-name/bp/bpftool/package.nix
new file mode 100644
index 000000000000..af57e790310b
--- /dev/null
+++ b/pkgs/by-name/bp/bpftool/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  linuxHeaders,
+  buildPackages,
+  libopcodes,
+  libopcodes_2_38,
+  libbfd,
+  libbfd_2_38,
+  elfutils,
+  openssl,
+  readline,
+  zlib,
+  python3,
+  bison,
+  flex,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bpftool";
+
+  inherit (linuxHeaders) version src;
+
+  separateDebugInfo = true;
+
+  patches = [
+    # fix unknown type name '__vector128' on powerpc64*
+    # https://www.spinics.net/lists/bpf/msg28613.html
+    ./include-asm-types-for-powerpc64.patch
+  ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    python3
+    bison
+    flex
+  ];
+  buildInputs =
+    (
+      if (lib.versionAtLeast finalAttrs.version "5.20") then
+        [
+          libopcodes
+          libbfd
+        ]
+      else
+        [
+          libopcodes_2_38
+          libbfd_2_38
+        ]
+    )
+    ++ [
+      elfutils
+      zlib
+      openssl
+      readline
+    ];
+
+  preConfigure = ''
+    patchShebangs scripts/bpf_doc.py
+
+    cd tools/bpf
+    substituteInPlace ./bpftool/Makefile \
+      --replace '/usr/local' "$out" \
+      --replace '/usr'       "$out" \
+      --replace '/sbin'      '/bin'
+  '';
+
+  buildFlags = [
+    "bpftool"
+    "bpf_asm"
+    "bpf_dbg"
+  ];
+
+  # needed for cross to riscv64
+  makeFlags = [ "ARCH=${stdenv.hostPlatform.linuxArch}" ];
+
+  installPhase = ''
+    make -C bpftool install
+    install -Dm755 -t $out/bin bpf_asm
+    install -Dm755 -t $out/bin bpf_dbg
+  '';
+
+  meta = {
+    homepage = "https://github.com/libbpf/bpftool";
+    description = "Debugging/program analysis tools for the eBPF subsystem";
+    license = [
+      lib.licenses.gpl2Only
+      lib.licenses.bsd2
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ thoughtpolice ];
+  };
+})
diff --git a/pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch b/pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch
deleted file mode 100644
index 9d0a1930dcf0..000000000000
--- a/pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff '--color=auto' -ruN a/tools/include/uapi/linux/types.h b/tools/include/uapi/linux/types.h
---- a/tools/include/uapi/linux/types.h	2025-05-18 06:26:10.000000000 +0000
-+++ b/tools/include/uapi/linux/types.h	2025-07-04 08:00:39.772748792 +0000
-@@ -2,7 +2,7 @@
- #ifndef _UAPI_LINUX_TYPES_H
- #define _UAPI_LINUX_TYPES_H
- 
--#include <asm-generic/int-ll64.h>
-+#include <asm/types.h>
- 
- /* copied from linux:include/uapi/linux/types.h */
- #define __bitwise
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
deleted file mode 100644
index a4a84f56055e..000000000000
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  linuxHeaders,
-  buildPackages,
-  libopcodes,
-  libopcodes_2_38,
-  libbfd,
-  libbfd_2_38,
-  elfutils,
-  openssl,
-  readline,
-  zlib,
-  python3,
-  bison,
-  flex,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bpftools";
-
-  inherit (linuxHeaders) version src;
-
-  separateDebugInfo = true;
-
-  patches = [
-    # fix unknown type name '__vector128' on powerpc64*
-    # https://www.spinics.net/lists/bpf/msg28613.html
-    ./include-asm-types-for-powerpc64.patch
-  ];
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    python3
-    bison
-    flex
-  ];
-  buildInputs =
-    (
-      if (lib.versionAtLeast finalAttrs.version "5.20") then
-        [
-          libopcodes
-          libbfd
-        ]
-      else
-        [
-          libopcodes_2_38
-          libbfd_2_38
-        ]
-    )
-    ++ [
-      elfutils
-      zlib
-      openssl
-      readline
-    ];
-
-  preConfigure = ''
-    patchShebangs scripts/bpf_doc.py
-
-    cd tools/bpf
-    substituteInPlace ./bpftool/Makefile \
-      --replace '/usr/local' "$out" \
-      --replace '/usr'       "$out" \
-      --replace '/sbin'      '/bin'
-  '';
-
-  buildFlags = [
-    "bpftool"
-    "bpf_asm"
-    "bpf_dbg"
-  ];
-
-  # needed for cross to riscv64
-  makeFlags = [ "ARCH=${stdenv.hostPlatform.linuxArch}" ];
-
-  installPhase = ''
-    make -C bpftool install
-    install -Dm755 -t $out/bin bpf_asm
-    install -Dm755 -t $out/bin bpf_dbg
-  '';
-
-  meta = {
-    homepage = "https://github.com/libbpf/bpftool";
-    description = "Debugging/program analysis tools for the eBPF subsystem";
-    license = [
-      lib.licenses.gpl2Only
-      lib.licenses.bsd2
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
-  };
-})
diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
index f1ffcc8f6c74..0b27551951fa 100644
--- a/pkgs/by-name/bp/bpftune/package.nix
+++ b/pkgs/by-name/bp/bpftune/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   clang,
-  bpftools,
+  bpftool,
   docutils,
   libbpf,
   libcap,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     clang
-    bpftools
+    bpftool
     docutils # rst2man
   ];
 
diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 5deea8e1531c..96fe54647df4 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -1,7 +1,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  bpftools,
+  bpftool,
   lib,
   nspr,
   libpcap,
@@ -38,7 +38,7 @@ buildGoModule rec {
     llvmPackages.libllvm
     clang
     fd
-    bpftools
+    bpftool
     go-bindata
   ];
 
diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index fab591ddad65..cc4f40e96967 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -8,7 +8,7 @@
   stdenv,
 
   # build
-  bpftools,
+  bpftool,
   clang,
   elfutils,
   gettext,
@@ -178,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    bpftools
+    bpftool
     clang
     elfutils # used to find jansson soname
     gettext
diff --git a/pkgs/by-name/xd/xdp-tools/package.nix b/pkgs/by-name/xd/xdp-tools/package.nix
index 2f5039187884..83c44a7ec044 100644
--- a/pkgs/by-name/xd/xdp-tools/package.nix
+++ b/pkgs/by-name/xd/xdp-tools/package.nix
@@ -8,7 +8,7 @@
   elfutils,
   zlib,
   libpcap,
-  bpftools,
+  bpftool,
   llvmPackages,
   pkg-config,
   m4,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     emacs-nox # to generate man pages from .org
   ];
   nativeBuildInputs = [
-    bpftools
+    bpftool
     llvmPackages.llvm
     pkg-config
     m4
diff --git a/pkgs/os-specific/linux/kernel/ebpf-headers.nix b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
index 559f237d62d2..a80a1feffa9e 100644
--- a/pkgs/os-specific/linux/kernel/ebpf-headers.nix
+++ b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  bpftools,
+  bpftool,
   kernel,
   runCommand,
 }:
@@ -9,7 +9,7 @@
 # machine even when the kernel targets another architecture.
 runCommand "linux-${kernel.version}-ebpf-headers"
   {
-    nativeBuildInputs = [ bpftools ];
+    nativeBuildInputs = [ bpftool ];
 
     passthru = {
       inherit kernel;
diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index 8697f669b89d..2784153d44d2 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -4,7 +4,7 @@
   llvmPackages,
   libbpf,
   pkg-config,
-  bpftools,
+  bpftool,
   elfutils,
   zlib,
   zstd,
@@ -31,7 +31,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     zstd
-    bpftools
+    bpftool
     libbpf
   ];
 
diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index bbf03f18e69c..79eabd53bdd5 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -25,7 +25,7 @@
   uthash,
   clang,
   libbpf,
-  bpftools,
+  bpftool,
 }:
 
 let
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     uthash
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    bpftools
+    bpftool
     elfutils
     libbpf
     clang
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 31541a0eca4b..5273aaadeaea 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -76,7 +76,7 @@
   # `buildPackages.targetPackages.stdenv.cc == stdenv.cc` relative to
   # us. Working around this is important, because systemd is in the dependency
   # closure of GHC via emscripten and jdk.
-  bpftools,
+  bpftool,
   libbpf,
 
   # vmlinux.h (kernel BTF) for the systemd BPF programs.
@@ -318,7 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ]
   ++ lib.optionals withLibBPF [
-    bpftools
+    bpftool
     buildPackages.llvmPackages.clang
     buildPackages.llvmPackages.libllvm
   ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6c02614a53c3..5b9c6d67b6d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -456,6 +456,7 @@ mapAliases {
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   boxfs = throw "'boxfs' has been removed, as it depends on unsupported fuse2 and unmaintained upstream"; # Added 2026-05-30
+  bpftools = bpftool; # Added 2026-10-19
   brasero-original = throw "'brasero-original' has been renamed to/replaced by 'brasero-unwrapped'"; # Converted to throw 2025-10-27
   breads-ad = throw "'breads-ad' has been removed because its source is no longer available"; # Added 2025-12-20
   break-time = throw "'break-time' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
