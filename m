From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] minimal-bootstrap.tinycc-{bootstrappable,mes}: Support x86_64-linux
Date: Tue, 09 Dec 2025 13:53:16 +0000
Message-ID: <469294.patch.42d26b098407@nixpkgs.nixlore.dev>
In-Reply-To: <469294@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294/commits/42d26b098407663afaa820f52d8221281668cddb
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because common.nix is shared across these packages, they are upgraded together.
This patch applies various x86_64-specific bugfixes to tinycc-bootstrappable
and upgrades tinycc-mes to the latest "mob" version.

The build scripts are updated to support 64-bit targets. The runtime library
"libtcc1.c" is changed to include va_list.c for tinycc-bootstrappable, which is
required to support variadic args on x86_64. On the other hand, we add alloca
support to libtcc1.c on tinycc-mes.
---
 .../tinycc/bootstrappable.nix                 | 76 ++++++++++++++++---
 .../linux/minimal-bootstrap/tinycc/common.nix | 50 +++++++++---
 .../linux/minimal-bootstrap/tinycc/mes.nix    | 37 +++++++--
 3 files changed, 136 insertions(+), 27 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
index 64236471a6c5..ceda1c11b9c6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
@@ -9,6 +9,7 @@
 
 {
   lib,
+  buildPlatform,
   callPackage,
   fetchurl,
   kaem,
@@ -21,6 +22,20 @@ let
   version = "unstable-2024-07-07";
   rev = "ea3900f6d5e71776c5cfabcabee317652e3a19ee";
 
+  arch =
+    {
+      i686-linux = "x86";
+      x86_64-linux = "x86_64";
+    }
+    .${buildPlatform.system};
+
+  tccTarget =
+    {
+      i686-linux = "I386";
+      x86_64-linux = "X86_64";
+    }
+    .${buildPlatform.system};
+
   tarball = fetchurl {
     url = "https://gitlab.com/janneke/tinycc/-/archive/${rev}/tinycc-${rev}.tar.gz";
     sha256 = "sha256-16JBGJATAWP+lPylOi3+lojpdv0SR5pqyxOV2PiVx0A=";
@@ -34,8 +49,39 @@ let
 
       # Patch
       cd tinycc-${rev}
+
+      cp ${mes-libc}/lib/libtcc1.c lib/libtcc1.c
+
       # Static link by default
       replace --file libtcc.c --output libtcc.c --match-on "s->ms_extensions = 1;" --replace-with "s->ms_extensions = 1; s->static_link = 1;"
+
+      # TODO: may not need following patches for mes 0.28.
+      # Or maybe we don't need tinycc-bootstrappable for mes 0.28?
+
+      # mes-libc depends on max_align_t in stddef.h, which is not provided by tinycc-boot
+      replace --file include/stddef.h --output include/stddef.h --match-on "void *alloca" --replace-with "
+        typedef union { long double ld; long long ll; } max_align_t;
+        void *alloca
+      "
+      # VLA is broken in mescc 0.27.1. alloca is not available either. Let's just use malloc and leak on x86_64.
+      replace --file x86_64-gen.c --output x86_64-gen.c --match-on "char _onstack[nb_args], *onstack = _onstack;" --replace-with "char *onstack = tcc_malloc(nb_args);"
+
+      # Abort is not provided by mescc
+      replace --file x86_64-gen.c --output x86_64-gen.c --match-on "abort();" --replace-with "/* abort(); */"
+
+      # Work around bug in mescc.
+      replace --file x86_64-gen.c --output x86_64-gen.c --match-on "g(vtop->c.i & (ll ? 63 : 31));" --replace-with "if (ll) g(vtop->c.i & 63); else g(vtop->c.i & 31);"
+
+      # Normally tinycc only performs relocations on the PLT when creating a dynamically-linked executable.
+      # This is fine for most targets because a PLT is not generated. But on x86_64 we do generate a PLT and hence
+      # we must assure plt->got references are appropriately relocated.
+      # This patch is applied even if we aren't targeting x86_64. Because there's no PLT outside x86_64, it's basically a no-op.
+      replace --file tccelf.c --output tccelf.c --match-on "fill_got(s1);" --replace-with "
+      {
+        fill_got(s1);
+        relocate_plt(s1);
+      }
+      "
     '')
     + "/tinycc-${rev}";
 
@@ -44,7 +90,10 @@ let
     homepage = "https://gitlab.com/janneke/tinycc";
     license = lib.licenses.lgpl21Only;
     teams = [ lib.teams.minimal-bootstrap ];
-    platforms = [ "i686-linux" ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
   };
 
   pname = "tinycc-boot-mes";
@@ -67,23 +116,24 @@ let
             -o tcc.s \
             -I . \
             -D BOOTSTRAP=1 \
-            -D HAVE_LONG_LONG=0 \
+            -D HAVE_LONG_LONG=${if buildPlatform.is64bit then "1" else "0"} \
             -I ${src} \
-            -D TCC_TARGET_I386=1 \
+            -D TCC_TARGET_${tccTarget}=1 \
             -D inline= \
             -D CONFIG_TCCDIR=\"\" \
             -D CONFIG_SYSROOT=\"\" \
             -D CONFIG_TCC_CRTPREFIX=\"{B}\" \
             -D CONFIG_TCC_ELFINTERP=\"/mes/loader\" \
             -D CONFIG_TCC_LIBPATHS=\"{B}\" \
-            -D CONFIG_TCC_SYSINCLUDEPATHS=\"${mes-libc}/include\" \
-            -D TCC_LIBGCC=\"${mes-libc}/lib/x86-mes/libc.a\" \
+            -D CONFIG_TCC_SYSINCLUDEPATHS=\"${src}/include:${mes-libc}/include\" \
+            -D TCC_LIBGCC=\"libc.a\" \
+            -D TCC_LIBTCC1=\"libtcc1.a\" \
             -D CONFIG_TCC_LIBTCC1_MES=0 \
             -D CONFIG_TCCBOOT=1 \
             -D CONFIG_TCC_STATIC=1 \
             -D CONFIG_USE_LIBGCC=1 \
             -D TCC_MES_LIBC=1 \
-            -D TCC_VERSION=\"${version}\" \
+            -D TCC_VERSION=\"0.9.28-${version}\" \
             -D ONE_SOURCE=1 \
             ${src}/tcc.c
           mkdir -p ''${out}/bin
@@ -95,10 +145,9 @@ let
         '';
 
     libs = recompileLibc {
-      inherit pname version;
+      inherit pname version src;
       tcc = compiler;
-      src = mes-libc;
-      libtccOptions = mes-libc.CFLAGS;
+      libtccOptions = mes-libc.CFLAGS + " -DTCC_TARGET_${tccTarget}=1";
     };
   };
 
@@ -110,11 +159,12 @@ let
     inherit src version meta;
     prev = tinycc-boot-mes;
     buildOptions = [
-      "-D HAVE_LONG_LONG_STUB=1"
+      "-D HAVE_LONG_LONG=1"
       "-D HAVE_SETJMP=1"
     ];
     libtccBuildOptions = [
-      "-D HAVE_LONG_LONG_STUB=1"
+      "-D HAVE_LONG_LONG=1"
+      "-DTCC_TARGET_${tccTarget}=1"
     ];
   };
 
@@ -129,6 +179,7 @@ let
     ];
     libtccBuildOptions = [
       "-D HAVE_LONG_LONG=1"
+      "-DTCC_TARGET_${tccTarget}=1"
     ];
   };
 
@@ -145,6 +196,7 @@ let
     libtccBuildOptions = [
       "-D HAVE_FLOAT_STUB=1"
       "-D HAVE_LONG_LONG=1"
+      "-DTCC_TARGET_${tccTarget}=1"
     ];
   };
 
@@ -161,6 +213,7 @@ let
     libtccBuildOptions = [
       "-D HAVE_FLOAT=1"
       "-D HAVE_LONG_LONG=1"
+      "-DTCC_TARGET_${tccTarget}=1"
     ];
   };
 in
@@ -177,5 +230,6 @@ buildTinyccMes {
   libtccBuildOptions = [
     "-D HAVE_FLOAT=1"
     "-D HAVE_LONG_LONG=1"
+    "-DTCC_TARGET_${tccTarget}=1"
   ];
 }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
index 4b77c2a40f8b..fc3895280bce 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
@@ -2,6 +2,7 @@
   lib,
   kaem,
   mes-libc,
+  buildPlatform,
 }:
 
 rec {
@@ -14,6 +15,14 @@ rec {
       version,
       src,
       libtccOptions,
+      libtccSources ? [
+        "${src}/lib/libtcc1.c"
+        "${src}/lib/va_list.c"
+      ],
+      libtccObjects ? [
+        "libtcc1.o"
+        "va_list.o"
+      ],
     }:
     let
 
@@ -25,15 +34,18 @@ rec {
       '';
 
       library =
-        lib: options: source:
-        kaem.runCommand "${lib}.a" { } ''
-          ${tcc}/bin/tcc ${options} -c -o ${lib}.o ${source}
-          ${tcc}/bin/tcc -ar cr ''${out} ${lib}.o
+        let
+          compileCmd = options: source: "${tcc}/bin/tcc ${options} -c ${source}";
+        in
+        libName: options: sources: objs:
+        kaem.runCommand "${libName}.a" { } ''
+          ${lib.strings.concatMapStringsSep "\n" (compileCmd options) sources}
+          ${tcc}/bin/tcc -ar cr ''${out} ${lib.strings.concatStringsSep " " objs}
         '';
 
-      libtcc1 = library "libtcc1" libtccOptions "${src}/lib/libtcc1.c";
-      libc = library "libc" mes-libc.CFLAGS "${mes-libc}/lib/libc.c";
-      libgetopt = library "libgetopt" mes-libc.CFLAGS "${mes-libc}/lib/libgetopt.c";
+      libtcc1 = library "libtcc1" libtccOptions libtccSources libtccObjects;
+      libc = library "libc" mes-libc.CFLAGS [ "${mes-libc}/lib/libc.c" ] [ "libc.o" ];
+      libgetopt = library "libgetopt" mes-libc.CFLAGS [ "${mes-libc}/lib/libgetopt.c" ] [ "libgetopt.o" ];
     in
     kaem.runCommand "${pname}-libs-${version}" { } ''
       mkdir -p ''${out}/lib
@@ -52,16 +64,30 @@ rec {
       src,
       prev,
       buildOptions,
+      libtccSources ? [
+        "${src}/lib/libtcc1.c"
+        "${src}/lib/va_list.c"
+      ],
+      libtccObjects ? [
+        "libtcc1.o"
+        "va_list.o"
+      ],
       libtccBuildOptions,
       meta,
     }:
     let
+      tccTarget =
+        {
+          i686-linux = "I386";
+          x86_64-linux = "X86_64";
+        }
+        .${buildPlatform.system};
       options = lib.strings.concatStringsSep " " buildOptions;
       libtccOptions = lib.strings.concatStringsSep " " (
         [
           "-c"
           "-D"
-          "TCC_TARGET_I386=1"
+          "TCC_TARGET_${tccTarget}=1"
         ]
         ++ libtccBuildOptions
       );
@@ -97,20 +123,20 @@ rec {
               ${options} \
               -I . \
               -I ${src} \
-              -D TCC_TARGET_I386=1 \
+              -D TCC_TARGET_${tccTarget}=1 \
               -D CONFIG_TCCDIR=\"\" \
               -D CONFIG_SYSROOT=\"\" \
               -D CONFIG_TCC_CRTPREFIX=\"{B}\" \
               -D CONFIG_TCC_ELFINTERP=\"\" \
               -D CONFIG_TCC_LIBPATHS=\"{B}\" \
-              -D CONFIG_TCC_SYSINCLUDEPATHS=\"${mes-libc}/include\" \
+              -D CONFIG_TCC_SYSINCLUDEPATHS=\"${src}/include:${mes-libc}/include\" \
               -D TCC_LIBGCC=\"libc.a\" \
               -D TCC_LIBTCC1=\"libtcc1.a\" \
               -D CONFIG_TCCBOOT=1 \
               -D CONFIG_TCC_STATIC=1 \
               -D CONFIG_USE_LIBGCC=1 \
               -D TCC_MES_LIBC=1 \
-              -D TCC_VERSION=\"${version}\" \
+              -D TCC_VERSION=\"0.9.28-${version}\" \
               -D ONE_SOURCE=1 \
               ${src}/tcc.c
           '';
@@ -120,6 +146,8 @@ rec {
           version
           src
           libtccOptions
+          libtccSources
+          libtccObjects
           ;
         tcc = compiler;
       };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
index 3cd2e35de7ef..6cfe73252671 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
@@ -14,12 +14,12 @@
 let
   inherit (callPackage ./common.nix { }) buildTinyccMes;
 
-  version = "unstable-2023-04-20";
-  rev = "86f3d8e33105435946383aee52487b5ddf918140";
+  version = "unstable-2025-12-03";
+  rev = "cb41cbfe717e4c00d7bb70035cda5ee5f0ff9341";
 
   tarball = fetchurl {
     url = "https://repo.or.cz/tinycc.git/snapshot/${rev}.tar.gz";
-    sha256 = "11idrvbwfgj1d03crv994mpbbbyg63j1k64lw1gjy7mkiifw2xap";
+    hash = "sha256-MRuqq3TKcfIahtUWdhAcYhqDiGPkAjS8UTMsDE+/jGU=";
   };
   src =
     (kaem.runCommand "tinycc-${version}-source" { } ''
@@ -32,6 +32,10 @@ let
       cd tinycc-${builtins.substring 0 7 rev}
       # Static link by default
       replace --file libtcc.c --output libtcc.c --match-on "s->ms_extensions = 1;" --replace-with "s->ms_extensions = 1; s->static_link = 1;"
+      replace --file i386-asm.c --output i386-asm.c --match-on "switch(size)" --replace-with "if (reg >= 8) { cstr_printf(add_str, \"%%r%d%c\", reg, (size == 1) ? 'b' : ((size == 2) ? 'w' : ((size == 4) ? 'd' : ' '))); return; } switch(size)"
+
+      # If performing ptr + (-1) for example, the offset should be ptrdiff_t and not size_t
+      replace --file tccgen.c --output tccgen.c --match-on "vpush_type_size(pointed_type(&vtop[-1].type), &align);" --replace-with "vpush_type_size(pointed_type(&vtop[-1].type), &align); if (!(vtop[-1].type.t & VT_UNSIGNED)) gen_cast_s(VT_PTRDIFF_T);"
     '')
     + "/tinycc-${builtins.substring 0 7 rev}";
 
@@ -40,9 +44,15 @@ let
     homepage = "https://repo.or.cz/w/tinycc.git";
     license = lib.licenses.lgpl21Only;
     teams = [ lib.teams.minimal-bootstrap ];
-    platforms = [ "i686-linux" ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
   };
 
+  config_h = builtins.toFile "config_tccdefs.h" ''
+    "#include <mes/config.h>\n"
+  '';
   tccdefs = kaem.runCommand "tccdefs-${version}" { } ''
     mkdir ''${out}
     ${tinycc-bootstrappable.compiler}/bin/tcc \
@@ -50,7 +60,8 @@ let
       -DC2STR \
       -o c2str \
       ${src}/conftest.c
-    ./c2str ${src}/include/tccdefs.h ''${out}/tccdefs_.h
+    ./c2str ${src}/include/tccdefs.h tccdefs_.h
+    catm ''${out}/tccdefs_.h tccdefs_.h ${config_h}
   '';
 
   tinycc-mes-boot = buildTinyccMes {
@@ -66,6 +77,14 @@ let
       "-I ${tccdefs}"
       "-D CONFIG_TCC_SEMLOCK=0"
     ];
+    libtccSources = [
+      "${src}/lib/libtcc1.c"
+      "${src}/lib/alloca.S"
+    ];
+    libtccObjects = [
+      "libtcc1.o"
+      "alloca.o"
+    ];
     libtccBuildOptions = [
       "-D HAVE_FLOAT=1"
       "-D HAVE_LONG_LONG=1"
@@ -89,6 +108,14 @@ buildTinyccMes {
     "-I ${tccdefs}"
     "-D CONFIG_TCC_SEMLOCK=0"
   ];
+  libtccSources = [
+    "${src}/lib/libtcc1.c"
+    "${src}/lib/alloca.S"
+  ];
+  libtccObjects = [
+    "libtcc1.o"
+    "alloca.o"
+  ];
   libtccBuildOptions = [
     "-D HAVE_FLOAT=1"
     "-D HAVE_LONG_LONG=1"
