From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] minimal-bootstrap.tinycc-{bootstrappable,mes}: Support aarch64-linux
Date: Thu, 05 Feb 2026 19:39:53 +0000
Message-ID: <487398.patch.0fb52a4db0ed@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/0fb52a4db0edced7ad66b23654f83659f3d267ec
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tinycc-bootstrappable: unstable-2024-07-07 -> unstable-2026-02-04
tinycc-mes: unstable-2025-12-03 -> unstable-2026-02-04
---
 .../tinycc/bootstrappable.nix                 | 56 +++++++----------
 .../linux/minimal-bootstrap/tinycc/common.nix | 13 ++--
 .../linux/minimal-bootstrap/tinycc/mes.nix    | 62 ++++++++++++-------
 3 files changed, 69 insertions(+), 62 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
index ceda1c11b9c6..f44e270168c2 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
@@ -19,11 +19,12 @@
 let
   inherit (callPackage ./common.nix { }) buildTinyccMes recompileLibc;
 
-  version = "unstable-2024-07-07";
-  rev = "ea3900f6d5e71776c5cfabcabee317652e3a19ee";
+  version = "unstable-2026-02-04";
+  rev = "014116c4350085132005871e43363c29bbb1777a";
 
   arch =
     {
+      aarch64-linux = "aarch64";
       i686-linux = "x86";
       x86_64-linux = "x86_64";
     }
@@ -31,14 +32,15 @@ let
 
   tccTarget =
     {
+      aarch64-linux = "ARM64";
       i686-linux = "I386";
       x86_64-linux = "X86_64";
     }
     .${buildPlatform.system};
 
   tarball = fetchurl {
-    url = "https://gitlab.com/janneke/tinycc/-/archive/${rev}/tinycc-${rev}.tar.gz";
-    sha256 = "sha256-16JBGJATAWP+lPylOi3+lojpdv0SR5pqyxOV2PiVx0A=";
+    url = "https://codeberg.org/aleksi/tinycc-bootstrappable/archive/${rev}.tar.gz";
+    hash = "sha256-Z0S9KtEN0L5+bINscb6llmPVaD12fgPLBKK/W6WUQbg=";
   };
   src =
     (kaem.runCommand "tinycc-bootstrappable-${version}-source" { } ''
@@ -48,42 +50,14 @@ let
       untar --file ''${NIX_BUILD_TOP}/tinycc.tar
 
       # Patch
-      cd tinycc-${rev}
+      cd tinycc-bootstrappable
 
       cp ${mes-libc}/lib/libtcc1.c lib/libtcc1.c
 
       # Static link by default
       replace --file libtcc.c --output libtcc.c --match-on "s->ms_extensions = 1;" --replace-with "s->ms_extensions = 1; s->static_link = 1;"
-
-      # TODO: may not need following patches for mes 0.28.
-      # Or maybe we don't need tinycc-bootstrappable for mes 0.28?
-
-      # mes-libc depends on max_align_t in stddef.h, which is not provided by tinycc-boot
-      replace --file include/stddef.h --output include/stddef.h --match-on "void *alloca" --replace-with "
-        typedef union { long double ld; long long ll; } max_align_t;
-        void *alloca
-      "
-      # VLA is broken in mescc 0.27.1. alloca is not available either. Let's just use malloc and leak on x86_64.
-      replace --file x86_64-gen.c --output x86_64-gen.c --match-on "char _onstack[nb_args], *onstack = _onstack;" --replace-with "char *onstack = tcc_malloc(nb_args);"
-
-      # Abort is not provided by mescc
-      replace --file x86_64-gen.c --output x86_64-gen.c --match-on "abort();" --replace-with "/* abort(); */"
-
-      # Work around bug in mescc.
-      replace --file x86_64-gen.c --output x86_64-gen.c --match-on "g(vtop->c.i & (ll ? 63 : 31));" --replace-with "if (ll) g(vtop->c.i & 63); else g(vtop->c.i & 31);"
-
-      # Normally tinycc only performs relocations on the PLT when creating a dynamically-linked executable.
-      # This is fine for most targets because a PLT is not generated. But on x86_64 we do generate a PLT and hence
-      # we must assure plt->got references are appropriately relocated.
-      # This patch is applied even if we aren't targeting x86_64. Because there's no PLT outside x86_64, it's basically a no-op.
-      replace --file tccelf.c --output tccelf.c --match-on "fill_got(s1);" --replace-with "
-      {
-        fill_got(s1);
-        relocate_plt(s1);
-      }
-      "
     '')
-    + "/tinycc-${rev}";
+    + "/tinycc-bootstrappable";
 
   meta = {
     description = "Tiny C Compiler's bootstrappable fork";
@@ -91,6 +65,7 @@ let
     license = lib.licenses.lgpl21Only;
     teams = [ lib.teams.minimal-bootstrap ];
     platforms = [
+      "aarch64-linux"
       "i686-linux"
       "x86_64-linux"
     ];
@@ -144,10 +119,23 @@ let
             tcc.s
         '';
 
+    extraSources = lib.optional buildPlatform.isAarch64 "${src}/lib/lib-arm64.c";
+    extraObjects = lib.optional buildPlatform.isAarch64 "lib-arm64.o";
+
     libs = recompileLibc {
       inherit pname version src;
       tcc = compiler;
       libtccOptions = mes-libc.CFLAGS + " -DTCC_TARGET_${tccTarget}=1";
+      libtccSources = [
+        "${src}/lib/libtcc1.c"
+        "${src}/lib/va_list.c"
+      ]
+      ++ extraSources;
+      libtccObjects = [
+        "libtcc1.o"
+        "va_list.o"
+      ]
+      ++ extraObjects;
     };
   };
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
index fc3895280bce..3233e09451f2 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
@@ -18,11 +18,13 @@ rec {
       libtccSources ? [
         "${src}/lib/libtcc1.c"
         "${src}/lib/va_list.c"
-      ],
+      ]
+      ++ (lib.optional buildPlatform.isAarch64 "${src}/lib/lib-arm64.c"),
       libtccObjects ? [
         "libtcc1.o"
         "va_list.o"
-      ],
+      ]
+      ++ (lib.optional buildPlatform.isAarch64 "lib-arm64.o"),
     }:
     let
 
@@ -67,17 +69,20 @@ rec {
       libtccSources ? [
         "${src}/lib/libtcc1.c"
         "${src}/lib/va_list.c"
-      ],
+      ]
+      ++ buildPlatform.isAarch64 "${src}/lib/lib-arm64.c"),
       libtccObjects ? [
         "libtcc1.o"
         "va_list.o"
-      ],
+      ]
+      ++ buildPlatform.isAarch64 "lib-arm64.o"),
       libtccBuildOptions,
       meta,
     }:
     let
       tccTarget =
         {
+          aarch64-linux = "ARM64";
           i686-linux = "I386";
           x86_64-linux = "X86_64";
         }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
index 6cfe73252671..da046ccb08e9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
@@ -6,6 +6,7 @@
 
 {
   lib,
+  buildPlatform,
   fetchurl,
   callPackage,
   kaem,
@@ -14,12 +15,17 @@
 let
   inherit (callPackage ./common.nix { }) buildTinyccMes;
 
-  version = "unstable-2025-12-03";
-  rev = "cb41cbfe717e4c00d7bb70035cda5ee5f0ff9341";
+  version = "unstable-2026-02-04";
+  rev = "2125026688ba461af889ae20ff59f74abaaa767c";
+
+  #tarball = fetchurl {
+  #  url = "https://repo.or.cz/tinycc.git/snapshot/${rev}.tar.gz";
+  #  hash = "sha256-MRuqq3TKcfIahtUWdhAcYhqDiGPkAjS8UTMsDE+/jGU=";
+  #};
 
   tarball = fetchurl {
-    url = "https://repo.or.cz/tinycc.git/snapshot/${rev}.tar.gz";
-    hash = "sha256-MRuqq3TKcfIahtUWdhAcYhqDiGPkAjS8UTMsDE+/jGU=";
+    url = "https://codeberg.org/aleksi/tinycc/archive/${rev}.tar.gz";
+    hash = "sha256-XcF0Bct24gj4kQuxjKDivvTel3m89YclO+q6Bg4o7uc=";
   };
   src =
     (kaem.runCommand "tinycc-${version}-source" { } ''
@@ -29,7 +35,7 @@ let
       untar --file ''${NIX_BUILD_TOP}/tinycc.tar
 
       # Patch
-      cd tinycc-${builtins.substring 0 7 rev}
+      cd tinycc
       # Static link by default
       replace --file libtcc.c --output libtcc.c --match-on "s->ms_extensions = 1;" --replace-with "s->ms_extensions = 1; s->static_link = 1;"
       replace --file i386-asm.c --output i386-asm.c --match-on "switch(size)" --replace-with "if (reg >= 8) { cstr_printf(add_str, \"%%r%d%c\", reg, (size == 1) ? 'b' : ((size == 2) ? 'w' : ((size == 4) ? 'd' : ' '))); return; } switch(size)"
@@ -37,7 +43,7 @@ let
       # If performing ptr + (-1) for example, the offset should be ptrdiff_t and not size_t
       replace --file tccgen.c --output tccgen.c --match-on "vpush_type_size(pointed_type(&vtop[-1].type), &align);" --replace-with "vpush_type_size(pointed_type(&vtop[-1].type), &align); if (!(vtop[-1].type.t & VT_UNSIGNED)) gen_cast_s(VT_PTRDIFF_T);"
     '')
-    + "/tinycc-${builtins.substring 0 7 rev}";
+    + "/tinycc";
 
   meta = {
     description = "Small, fast, and embeddable C compiler and interpreter";
@@ -45,6 +51,7 @@ let
     license = lib.licenses.lgpl21Only;
     teams = [ lib.teams.minimal-bootstrap ];
     platforms = [
+      "aarch64-linux"
       "i686-linux"
       "x86_64-linux"
     ];
@@ -64,9 +71,26 @@ let
     catm ''${out}/tccdefs_.h tccdefs_.h ${config_h}
   '';
 
+  libtccSources = [
+    "${src}/lib/libtcc1.c"
+    "${src}/lib/alloca.S"
+  ]
+  ++ (lib.optional buildPlatform.isAarch64 "${src}/lib/lib-arm64.c");
+  libtccObjects = [
+    "libtcc1.o"
+    "alloca.o"
+  ]
+  ++ (lib.optional buildPlatform.isAarch64 "lib-arm64.o");
+
   tinycc-mes-boot = buildTinyccMes {
     pname = "tinycc-mes-boot";
-    inherit src version meta;
+    inherit
+      src
+      version
+      meta
+      libtccSources
+      libtccObjects
+      ;
     prev = tinycc-bootstrappable;
     buildOptions = [
       "-D HAVE_BITFIELD=1"
@@ -77,14 +101,6 @@ let
       "-I ${tccdefs}"
       "-D CONFIG_TCC_SEMLOCK=0"
     ];
-    libtccSources = [
-      "${src}/lib/libtcc1.c"
-      "${src}/lib/alloca.S"
-    ];
-    libtccObjects = [
-      "libtcc1.o"
-      "alloca.o"
-    ];
     libtccBuildOptions = [
       "-D HAVE_FLOAT=1"
       "-D HAVE_LONG_LONG=1"
@@ -96,7 +112,13 @@ let
 in
 buildTinyccMes {
   pname = "tinycc-mes";
-  inherit src version meta;
+  inherit
+    src
+    version
+    meta
+    libtccSources
+    libtccObjects
+    ;
   prev = tinycc-mes-boot;
   buildOptions = [
     "-std=c99"
@@ -108,14 +130,6 @@ buildTinyccMes {
     "-I ${tccdefs}"
     "-D CONFIG_TCC_SEMLOCK=0"
   ];
-  libtccSources = [
-    "${src}/lib/libtcc1.c"
-    "${src}/lib/alloca.S"
-  ];
-  libtccObjects = [
-    "libtcc1.o"
-    "alloca.o"
-  ];
   libtccBuildOptions = [
     "-D HAVE_FLOAT=1"
     "-D HAVE_LONG_LONG=1"
