From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: fix unknown type name `__u128` on aarch64
Date: Thu, 29 Oct 2026 21:08:54 +0000
Message-ID: <580678.patch.55a4109ecdc8@nixpkgs.nixlore.dev>
In-Reply-To: <580678@nixpkgs.nixlore.dev>
References: <580678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580678/commits/55a4109ecdc89c0e836d26d6646be3e828f7666b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analogous to [1].

This is only needed for bpf_dbg because unlike
`tools/bpf/bpftool/Makefile`, `tools/bpf/Makefile` passes
`-I$(srctree)/tools/include/uapi` before `-I$(srctree)/tools/include`,
causing `tools/include/uapi/linux/types.h` (doesn't define `__u128`) to
shadow `tools/include/linux/types.h` (does define `__u128`) [2].

Eventually we should pursue something like [3] as recommended by
upstream [4].

[1] https://github.com/libbpf/libbpf/commit/f90a9c487d7542d91fa584b83b6a624a4fbeb341
[2] https://github.com/torvalds/linux/blob/v7.3/tools/bpf/Makefile#L12-L13
[3] https://github.com/NixOS/nixpkgs/pull/576066
[4] https://github.com/libbpf/bpftool/blob/19bb41ccbd7ae7286981035a252a05126e0bab10/README.md
---
 .../add-128-bit-integer-types-for-aarch64.patch | 17 +++++++++++++++++
 pkgs/by-name/bp/bpftools/package.nix            |  5 +++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/bp/bpftools/add-128-bit-integer-types-for-aarch64.patch

diff --git a/pkgs/by-name/bp/bpftools/add-128-bit-integer-types-for-aarch64.patch b/pkgs/by-name/bp/bpftools/add-128-bit-integer-types-for-aarch64.patch
new file mode 100644
index 000000000000..2500679bc13f
--- /dev/null
+++ b/pkgs/by-name/bp/bpftools/add-128-bit-integer-types-for-aarch64.patch
@@ -0,0 +1,17 @@
+diff --git a/tools/include/uapi/linux/types.h b/tools/include/uapi/linux/types.h
+index 85aa327..adc3543 100644
+--- a/tools/include/uapi/linux/types.h
++++ b/tools/include/uapi/linux/types.h
+@@ -7,6 +7,12 @@
+ #ifndef __ASSEMBLER__
+ 
+ /* copied from linux:include/uapi/linux/types.h */
++
++#ifdef __SIZEOF_INT128__
++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++#endif
++
+ #define __bitwise
+ typedef __u16 __bitwise __le16;
+ typedef __u16 __bitwise __be16;
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index a4a84f56055e..ea8d3e8ea331 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     # fix unknown type name '__vector128' on powerpc64*
     # https://www.spinics.net/lists/bpf/msg28613.html
     ./include-asm-types-for-powerpc64.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Fix unknown type name `__u128` on aarch64, analogous to
+    # https://github.com/libbpf/libbpf/commit/f90a9c487d7542d91fa584b83b6a624a4fbeb341
+    ./add-128-bit-integer-types-for-aarch64.patch
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
