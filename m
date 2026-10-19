From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bpftool: use standalone build preferred by upstream
Date: Mon, 19 Oct 2026 18:32:43 +0000
Message-ID: <576066.patch.63fb0c4f28a8@nixpkgs.nixlore.dev>
In-Reply-To: <576066@nixpkgs.nixlore.dev>
References: <576066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576066/commits/63fb0c4f28a89f7005b0762b7e3331f616236135
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build bpftool using their preferred upstream sources instead of an
in-kernel build.
---
 .../include-asm-types-for-powerpc64.patch     |  12 --
 pkgs/by-name/bp/bpftool/package.nix           | 140 ++++++++++--------
 pkgs/by-name/fa/falco/package.nix             |   4 +-
 pkgs/by-name/li/libreqos/package.nix          |   4 +-
 4 files changed, 84 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch

diff --git a/pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch b/pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch
deleted file mode 100644
index 9d0a1930dcf0..000000000000
--- a/pkgs/by-name/bp/bpftool/include-asm-types-for-powerpc64.patch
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
diff --git a/pkgs/by-name/bp/bpftool/package.nix b/pkgs/by-name/bp/bpftool/package.nix
index af57e790310b..01972ea09e5e 100644
--- a/pkgs/by-name/bp/bpftool/package.nix
+++ b/pkgs/by-name/bp/bpftool/package.nix
@@ -1,92 +1,112 @@
 {
   lib,
   stdenv,
-  linuxHeaders,
-  buildPackages,
-  libopcodes,
-  libopcodes_2_38,
-  libbfd,
-  libbfd_2_38,
+  fetchFromGitHub,
+  gitUpdater,
+
+  libbpf,
+
+  libcap,
   elfutils,
   openssl,
-  readline,
+  zstd,
+
+  withBfd ? false,
+  libbfd,
+  libopcodes,
   zlib,
-  python3,
-  bison,
-  flex,
+
+  withLLVM ? true,
+  llvmPackages,
+
+  withDocumentation ? true,
+  docutils,
 }:
 
+assert lib.assertMsg (withLLVM || withBfd) "bpftool: needs either withBfd or withLLVM";
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "bpftool";
+  version = "7.8.0";
 
-  inherit (linuxHeaders) version src;
+  src = fetchFromGitHub {
+    owner = "libbpf";
+    repo = "bpftool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YPS8JBOfEmbapp0jI+rY66dmEGlviEb6wfdiJV60G2g=";
+  };
 
+  __structuredAttrs = true;
+  strictDeps = true;
   separateDebugInfo = true;
+  enableParallelBuilding = true;
 
-  patches = [
-    # fix unknown type name '__vector128' on powerpc64*
-    # https://www.spinics.net/lists/bpf/msg28613.html
-    ./include-asm-types-for-powerpc64.patch
-  ];
+  nativeBuildInputs =
+    lib.optionals withLLVM [
+      (lib.getDev llvmPackages.libllvm)
+      llvmPackages.clang-unwrapped
+    ]
+    ++ lib.optionals withDocumentation [
+      docutils
+    ];
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    python3
-    bison
-    flex
+  buildInputs = [
+    libcap
+    elfutils
+    openssl
+    zlib
+    zstd
+  ]
+  ++ lib.optionals withLLVM [
+    (lib.getLib llvmPackages.llvm)
+  ]
+  ++ lib.optionals withBfd [
+    libbfd
+    libopcodes
   ];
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
 
-  preConfigure = ''
-    patchShebangs scripts/bpf_doc.py
+  postPatch = ''
+    substituteInPlace ./src/Makefile \
+      --replace-fail '/usr/local' "$out" \
+      --replace-fail '/usr'       "$out" \
+      --replace-fail '/sbin'      '/bin'
 
-    cd tools/bpf
-    substituteInPlace ./bpftool/Makefile \
-      --replace '/usr/local' "$out" \
-      --replace '/usr'       "$out" \
-      --replace '/sbin'      '/bin'
+    rmdir libbpf
+    ln -sf ${libbpf.src} libbpf
+  '';
+
+  preConfigure = ''
+    cd src
   '';
 
   buildFlags = [
     "bpftool"
-    "bpf_asm"
-    "bpf_dbg"
+    "doc"
   ];
 
-  # needed for cross to riscv64
-  makeFlags = [ "ARCH=${stdenv.hostPlatform.linuxArch}" ];
+  # set version explicitly, otherwise bpftool will use libbpf's version
+  env.BPFTOOL_VERSION = finalAttrs.version;
 
-  installPhase = ''
-    make -C bpftool install
-    install -Dm755 -t $out/bin bpf_asm
-    install -Dm755 -t $out/bin bpf_dbg
-  '';
+  installFlags = [
+    "prefix=${placeholder "out"}"
+    "bash_compdir=${placeholder "out"}/share/bash-completion/completions"
+    "install"
+    "doc-install"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
 
   meta = {
     homepage = "https://github.com/libbpf/bpftool";
     description = "Debugging/program analysis tools for the eBPF subsystem";
-    license = [
-      lib.licenses.gpl2Only
-      lib.licenses.bsd2
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Only
+        bsd2
+      ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
diff --git a/pkgs/by-name/fa/falco/package.nix b/pkgs/by-name/fa/falco/package.nix
index 39d6d11d3535..90af52997a66 100644
--- a/pkgs/by-name/fa/falco/package.nix
+++ b/pkgs/by-name/fa/falco/package.nix
@@ -8,7 +8,7 @@
   perl,
   falco-plugin-container,
   clang,
-  bpftools,
+  bpftool,
   libbpf,
   elfutils,
   zlib,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     # modern eBPF probe: compiled with clang, skeleton generated by bpftool
     clang
-    bpftools
+    bpftool
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index 212751243d31..975e4a67cfb3 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -8,7 +8,7 @@
   nixosTests,
   # bpf
   llvmPackages,
-  bpftools,
+  bpftool,
   libbpf,
   elfutils,
   zlib,
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
 
   nativeBuildInputs = [
-    bpftools
+    bpftool
     esbuild
     llvmPackages.clang-unwrapped
     llvmPackages.llvm
