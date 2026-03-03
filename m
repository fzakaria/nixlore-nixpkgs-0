From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] testing
Date: Tue, 03 Mar 2026 14:05:24 +0000
Message-ID: <496226.patch.68218afe6605@nixpkgs.nixlore.dev>
In-Reply-To: <496226@nixpkgs.nixlore.dev>
References: <496226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496226/commits/68218afe6605c8d1929fc7a559967746cdf23a4a
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bash/2.nix        |   16 +-
 .../linux/minimal-bootstrap/bash/default.nix  |    9 +-
 .../minimal-bootstrap/coreutils/default.nix   |    6 +-
 .../minimal-bootstrap/gnumake/default.nix     |    5 +-
 .../minimal-bootstrap/gnupatch/default.nix    |    2 +-
 .../heirloom-devtools/default.nix             |    7 +-
 .../linux/minimal-bootstrap/mes/default.nix   |   53 +-
 .../minimal-bootstrap/mes/gen-sources.sh      |   32 +-
 .../linux/minimal-bootstrap/mes/libc.nix      |   19 +-
 .../linux/minimal-bootstrap/mes/sources.json  | 2348 +----------------
 .../stage0-posix/kaem/default-builder.kaem    |    1 +
 .../stage0-posix/kaem/default.nix             |   17 +-
 .../linux/minimal-bootstrap/utils.nix         |    2 +-
 pkgs/stdenv/linux/stage0.nix                  |   65 +-
 pkgs/top-level/all-packages.nix               |    3 +-
 15 files changed, 170 insertions(+), 2415 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default-builder.kaem

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index 9b51f93799d4..8aee5e7fa2a7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -72,12 +72,7 @@ kaem.runCommand "${pname}-${version}"
   {
     inherit pname version meta;
 
-    nativeBuildInputs = [
-      tinycc.compiler
-      gnumake
-      gnupatch
-      coreutils
-    ];
+    extraPath = "${tinycc.compiler}/bin:${gnumake}/bin:${gnupatch}/bin:${coreutils}/bin";
 
     passthru.runCommand =
       name: env: buildCommand:
@@ -88,6 +83,11 @@ kaem.runCommand "${pname}-${version}"
           args = [
             "-e"
             (builtins.toFile "bash-builder.sh" ''
+              for pathComponent in $pathComponents; do
+                PATH="$PATH:$pathComponent/bin"
+              done
+              export PATH
+
               export CONFIG_SHELL=$SHELL
 
               # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
@@ -106,7 +106,7 @@ kaem.runCommand "${pname}-${version}"
           passAsFile = [ "buildCommand" ];
 
           SHELL = "${bash_2_05}/bin/bash";
-          PATH = lib.makeBinPath (
+          pathComponents =
             (env.nativeBuildInputs or [ ])
             ++ [
               bash_2_05
@@ -114,7 +114,7 @@ kaem.runCommand "${pname}-${version}"
               # provides untar, ungz, and unbz2
               mescc-tools-extra
             ]
-          );
+          ;
         }
         // (removeAttrs env [ "nativeBuildInputs" ])
       );
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index ed4518807879..6787d790f91d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -58,6 +58,11 @@ bootBash.runCommand "${pname}-${version}"
           args = [
             "-e"
             (builtins.toFile "bash-builder.sh" ''
+              for pathComponent in $pathComponents; do
+                PATH="$PATH:$pathComponent/bin"
+              done
+              export PATH
+
               export CONFIG_SHELL=$SHELL
 
               # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
@@ -76,13 +81,13 @@ bootBash.runCommand "${pname}-${version}"
           passAsFile = [ "buildCommand" ];
 
           SHELL = "${bash}/bin/bash";
-          PATH = lib.makeBinPath (
+          pathComponents = 
             (env.nativeBuildInputs or [ ])
             ++ [
               bash
               coreutils
             ]
-          );
+          ;
           passthru = (env.passthru or { }) // {
             isFromMinBootstrap = true;
           };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
index 5f5c58c00a4d..59ea5f4ef548 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
@@ -76,11 +76,7 @@ kaem.runCommand "${pname}-${version}"
   {
     inherit pname version meta;
 
-    nativeBuildInputs = [
-      tinycc.compiler
-      gnumake
-      gnupatch
-    ];
+    extraPath = "${tinycc.compiler}/bin:${gnumake}/bin:${gnupatch}/bin";
   }
   ''
     # Unpack
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
index 5297dacbd253..9041166e2d87 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
@@ -159,10 +159,7 @@ kaem.runCommand "${pname}-${version}"
   {
     inherit pname version meta;
 
-    nativeBuildInputs = [
-      tinycc.compiler
-      gnupatch
-    ];
+    extraPath = "${tinycc.compiler}/bin:${gnupatch}/bin";
   }
   ''
     # Unpack
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
index c5d29cd76e5d..5b53c9c9e6dd 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
@@ -73,7 +73,7 @@ kaem.runCommand "${pname}-${version}"
   {
     inherit pname version;
 
-    nativeBuildInputs = [ tinycc.compiler ];
+    extraPath = "${tinycc.compiler}/bin";
 
     meta = {
       description = "GNU Patch, a program to apply differences to files";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix
index 49ea1e71a730..218aa22d7a47 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix
@@ -37,12 +37,7 @@ kaem.runCommand "${pname}-${version}"
   {
     inherit pname version;
 
-    nativeBuildInputs = [
-      tinycc.compiler
-      gnumake
-      gnupatch
-      coreutils
-    ];
+    extraPath = "${tinycc.compiler}/bin:${gnumake}/bin:${gnupatch}/bin:${coreutils}/bin";
 
     meta = {
       description = "Portable yacc and lex derived from OpenSolaris";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
index 36849236ee6c..61fa0b5719a4 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -1,3 +1,6 @@
+let sourcesJson = (builtins.fromJSON (builtins.readFile ./sources.json));
+in
+
 {
   lib,
   fetchurl,
@@ -57,7 +60,7 @@ let
     }
     .${buildPlatform.system};
 
-  sources = (lib.importJSON ./sources.json).${arch}.linux.mescc;
+  sources = sourcesJson."${arch}.linux.mescc";
 
   inherit (sources)
     libc_mini_SOURCES
@@ -67,7 +70,7 @@ let
     ;
 
   # add symlink() to libc+tcc so we can use it in ln-boot
-  libc_tcc_SOURCES = sources.libc_tcc_SOURCES ++ [ "lib/linux/symlink.c" ];
+  libc_tcc_SOURCES = "${sources.libc_tcc_SOURCES} lib/linux/symlink.c";
   setjmp_x86_64 = ./setjmp_x86_64.c;
 
   meta = {
@@ -254,17 +257,15 @@ let
 
   CC = toString ([ cc ] ++ ccArgs);
 
-  stripExt = source: lib.replaceStrings [ ".c" ] [ "" ] (baseNameOf source);
-
-  compile =
-    source:
-    kaem.runCommand (stripExt source) { } ''
+  crt1 =     kaem.runCommand "${pname}-crt1-${version}"
+      {
+        inherit meta;
+      }
+      ''
       mkdir ''${out}
-      cd ''${out}
-      ${CC} -c ${srcPrefix}/${source}
-    '';
-
-  crt1 = compile "/lib/linux/${arch}-mes-mescc/crt1.c";
+    ${CC} -S -o ''${out}/crt1.s ${srcPost}/mes-${version}/lib/linux/${arch}-mes-mescc/crt1.c
+    ${CC} -c -o ''${out}/crt1.o ''${out}/crt1.s
+'';
 
   getRes = suffix: res: "${res}/${res.name}${suffix}";
 
@@ -273,21 +274,21 @@ let
 
   mkLib =
     libname: sources:
-    let
-      os = map compile sources;
-    in
     kaem.runCommand "${pname}-${libname}-${version}"
       {
         inherit meta;
       }
       ''
+        cd ${srcPost}/mes-${version}
         LIBDIR=''${out}/lib
         mkdir -p ''${LIBDIR}
-        cd ''${LIBDIR}
+        catm ''${LIBDIR}/${libname}.c ${sources}
 
-        ${archive "${libname}.a" os}
-        ${sourceArchive "${libname}.s" os}
+        ${CC} -S -o ''${LIBDIR}/${libname}.s ''${out}/lib/${libname}.c
+        ${CC} -c -o ''${LIBDIR}/${libname}.a ''${LIBDIR}/${libname}.s
       '';
+      #  ${archive "${libname}.a" os}
+      #  ${sourceArchive "${libname}.s" os}
 
   libc-mini = mkLib "libc-mini" libc_mini_SOURCES;
   libmescc = mkLib "libmescc" libmescc_SOURCES;
@@ -338,6 +339,8 @@ let
 
   # Build mes itself
   compiler =
+  let objs = lib.strings.splitString " " mes_SOURCES;
+  in
     kaem.runCommand "${pname}-${version}"
       {
         inherit pname version;
@@ -353,8 +356,20 @@ let
       }
       ''
         mkdir -p ''${out}/bin
+        ${lib.concatMapStringsSep "\n" (obj: ''
+          ${srcPost.bin}/bin/mes-m2 -e main ${srcPost.bin}/bin/mescc.scm -- \
+            -D HAVE_CONFIG_H=1 \
+            -I ${srcPrefix}/include \
+            -I ${srcPrefix}/include/linux/${arch} \
+            -I ${srcPost}/mes-${version}/src \
+            -c \
+            -o ${lib.removePrefix "src/" obj}.o \
+            ${srcPost}/mes-${version}/${obj}
+          '')
+          objs}
 
         ${srcPost.bin}/bin/mes-m2 -e main ${srcPost.bin}/bin/mescc.scm -- \
+          -I ${srcPost}/mes-${version}/src \
           -L ''${srcPrefix}/lib \
           -L ${libs}/lib \
           -lc \
@@ -362,7 +377,7 @@ let
           -nostdlib \
           -o ''${out}/bin/mes \
           ${libs}/lib/${arch}-mes/crt1.o \
-          ${lib.concatMapStringsSep " " (getRes ".o") (map compile mes_SOURCES)}
+          ${lib.concatMapStringsSep " " (obj: "${lib.removePrefix "src/" obj}.o") objs}
       '';
 in
 {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/gen-sources.sh b/pkgs/os-specific/linux/minimal-bootstrap/mes/gen-sources.sh
index fcee9605e42c..a3a0b5c2e05c 100755
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/gen-sources.sh
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/gen-sources.sh
@@ -17,13 +17,15 @@ ARCHS="x86 x86_64"
 KERNELS="linux"
 COMPILERS="mescc gcc"
 
+to_json_joined_string() {
+  printf '%s\n' "$@" | jq --raw-input --null-input '[inputs]|join(" ")'
+}
 
-to_json_array() {
-  if [ $# -eq 0 ]; then
-    echo '[]'
-  else
-    printf '%s\n' "$@" | jq --raw-input --null-input '[inputs]'
-  fi
+to_json_joined_string_1() {
+  printf '%s\n' "$@" | jq --raw-input --null-input '[inputs]|.[0:100]|join(" ")'
+}
+to_json_joined_string_2() {
+  printf '%s\n' "$@" | jq --raw-input --null-input '[inputs]|.[100:]|join(" ")'
 }
 
 gen_sources() {
@@ -38,20 +40,22 @@ gen_sources() {
 
   jq --null-input \
     --arg key "$mes_cpu.$mes_kernel.$compiler" \
-    --argjson libc_mini_SOURCES "$(to_json_array $libc_mini_SOURCES)" \
-    --argjson libmescc_SOURCES "$(to_json_array $libmescc_SOURCES)" \
-    --argjson libtcc1_SOURCES "$(to_json_array $libtcc1_SOURCES)" \
-    --argjson libc_SOURCES "$(to_json_array $libc_SOURCES)" \
-    --argjson libc_tcc_SOURCES "$(to_json_array $libc_tcc_SOURCES)" \
-    --argjson libc_gnu_SOURCES "$(to_json_array $libc_gnu_SOURCES)" \
-    --argjson mes_SOURCES "$(to_json_array $mes_SOURCES)" \
+    --argjson libc_mini_SOURCES "$(to_json_joined_string $libc_mini_SOURCES)" \
+    --argjson libmescc_SOURCES "$(to_json_joined_string $libmescc_SOURCES)" \
+    --argjson libtcc1_SOURCES "$(to_json_joined_string $libtcc1_SOURCES)" \
+    --argjson libc_SOURCES "$(to_json_joined_string $libc_SOURCES)" \
+    --argjson libc_tcc_SOURCES "$(to_json_joined_string $libc_tcc_SOURCES)" \
+    --argjson libc_gnu1_SOURCES "$(to_json_joined_string_1 $libc_gnu_SOURCES)" \
+    --argjson libc_gnu2_SOURCES "$(to_json_joined_string_2 $libc_gnu_SOURCES)" \
+    --argjson mes_SOURCES "$(to_json_joined_string $mes_SOURCES)" \
     '{($key): {
       libc_mini_SOURCES: $libc_mini_SOURCES,
       libmescc_SOURCES: $libmescc_SOURCES,
       libtcc1_SOURCES: $libtcc1_SOURCES,
       libc_SOURCES: $libc_SOURCES,
       libc_tcc_SOURCES: $libc_tcc_SOURCES,
-      libc_gnu_SOURCES: $libc_gnu_SOURCES,
+      libc_gnu1_SOURCES: $libc_gnu1_SOURCES,
+      libc_gnu2_SOURCES: $libc_gnu2_SOURCES,
       mes_SOURCES: $mes_SOURCES
     }}'
 }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
index eb0b2184acc7..bcec49187bac 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
@@ -1,3 +1,6 @@
+let sourcesJson = (builtins.fromJSON (builtins.readFile ./sources.json));
+in
+
 {
   lib,
   kaem,
@@ -18,8 +21,8 @@ let
     }
     .${buildPlatform.system};
 
-  sources = (lib.importJSON ./sources.json).${arch}.linux.gcc;
-  inherit (sources) libtcc1_SOURCES libc_gnu_SOURCES;
+  sources = sourcesJson."${arch}.linux.gcc";
+  inherit (sources) libtcc1_SOURCES libc_gnu1_SOURCES libc_gnu2_SOURCES;
 
   ldexpl = fetchurl {
     url = "https://gitlab.com/janneke/mes/-/raw/c837abed8edb341d4e56913729fbe9803b4de47c/lib/math/ldexpl.c";
@@ -32,14 +35,14 @@ let
   #
   # Passing this many arguments is too much for kaem so we need to split
   # the operation in two
-  firstLibc = (lib.take 100 libc_gnu_SOURCES) ++ [ ldexpl ];
-  lastLibc = lib.drop 100 libc_gnu_SOURCES;
+  firstLibc = libc_gnu1_SOURCES + " ${ldexpl}";
+  lastLibc = libc_gnu2_SOURCES;
 in
 kaem.runCommand "${pname}-${version}"
   {
     inherit pname version;
 
-    nativeBuildInputs = [ ln-boot ];
+    extraPath = "${ln-boot}/bin";
 
     passthru.CFLAGS = "-std=c11";
 
@@ -61,8 +64,8 @@ kaem.runCommand "${pname}-${version}"
     mkdir -p ''${out}/lib/${arch}-mes
 
     # libc.c
-    catm ''${TMPDIR}/first.c ${lib.concatStringsSep " " firstLibc}
-    catm ''${out}/lib/libc.c ''${TMPDIR}/first.c ${lib.concatStringsSep " " lastLibc}
+    catm ''${TMPDIR}/first.c ${firstLibc}
+    catm ''${out}/lib/libc.c ''${TMPDIR}/first.c ${lastLibc}
 
     # crt{1,n,i}.c
     cp lib/linux/${arch}-mes-gcc/crt1.c ''${out}/lib
@@ -70,7 +73,7 @@ kaem.runCommand "${pname}-${version}"
     cp lib/linux/${arch}-mes-gcc/crti.c ''${out}/lib
 
     # libtcc1.c
-    catm ''${out}/lib/libtcc1.c ${lib.concatStringsSep " " libtcc1_SOURCES}
+    catm ''${out}/lib/libtcc1.c ${libtcc1_SOURCES}
 
     # getopt.c
     cp lib/posix/getopt.c ''${out}/lib/libgetopt.c
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/sources.json b/pkgs/os-specific/linux/minimal-bootstrap/mes/sources.json
index cca800e197c5..8ca28a1366f5 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/sources.json
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/sources.json
@@ -1,2314 +1,42 @@
 {
-  "x86": {
-    "linux": {
-      "gcc": {
-        "libc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-gcc/_exit.c",
-          "lib/linux/x86-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86-mes-gcc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c"
-        ],
-        "libc_gnu_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-gcc/_exit.c",
-          "lib/linux/x86-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86-mes-gcc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86-mes-gcc/setjmp.c",
-          "lib/ctype/isalnum.c",
-          "lib/ctype/isalpha.c",
-          "lib/ctype/isascii.c",
-          "lib/ctype/iscntrl.c",
-          "lib/ctype/isgraph.c",
-          "lib/ctype/isprint.c",
-          "lib/ctype/ispunct.c",
-          "lib/math/ceil.c",
-          "lib/math/fabs.c",
-          "lib/math/floor.c",
-          "lib/mes/fdgets.c",
-          "lib/posix/alarm.c",
-          "lib/posix/execl.c",
-          "lib/posix/execlp.c",
-          "lib/posix/mktemp.c",
-          "lib/posix/pathconf.c",
-          "lib/posix/sbrk.c",
-          "lib/posix/sleep.c",
-          "lib/posix/unsetenv.c",
-          "lib/stdio/clearerr.c",
-          "lib/stdio/feof.c",
-          "lib/stdio/fgets.c",
-          "lib/stdio/fileno.c",
-          "lib/stdio/freopen.c",
-          "lib/stdio/fscanf.c",
-          "lib/stdio/perror.c",
-          "lib/stdio/vfscanf.c",
-          "lib/stdlib/__exit.c",
-          "lib/stdlib/abort.c",
-          "lib/stdlib/abs.c",
-          "lib/stdlib/alloca.c",
-          "lib/stdlib/atexit.c",
-          "lib/stdlib/atof.c",
-          "lib/stdlib/atol.c",
-          "lib/stdlib/mbstowcs.c",
-          "lib/string/bcmp.c",
-          "lib/string/bcopy.c",
-          "lib/string/bzero.c",
-          "lib/string/index.c",
-          "lib/string/rindex.c",
-          "lib/string/strcspn.c",
-          "lib/string/strdup.c",
-          "lib/string/strerror.c",
-          "lib/string/strncat.c",
-          "lib/string/strpbrk.c",
-          "lib/string/strspn.c",
-          "lib/stub/__cleanup.c",
-          "lib/stub/atan2.c",
-          "lib/stub/bsearch.c",
-          "lib/stub/chown.c",
-          "lib/stub/cos.c",
-          "lib/stub/ctime.c",
-          "lib/stub/exp.c",
-          "lib/stub/fpurge.c",
-          "lib/stub/freadahead.c",
-          "lib/stub/frexp.c",
-          "lib/stub/getgrgid.c",
-          "lib/stub/getgrnam.c",
-          "lib/stub/getlogin.c",
-          "lib/stub/getpgid.c",
-          "lib/stub/getpgrp.c",
-          "lib/stub/getpwnam.c",
-          "lib/stub/getpwuid.c",
-          "lib/stub/gmtime.c",
-          "lib/stub/log.c",
-          "lib/stub/mktime.c",
-          "lib/stub/modf.c",
-          "lib/stub/pclose.c",
-          "lib/stub/popen.c",
-          "lib/stub/pow.c",
-          "lib/stub/rand.c",
-          "lib/stub/rewind.c",
-          "lib/stub/setbuf.c",
-          "lib/stub/setgrent.c",
-          "lib/stub/setlocale.c",
-          "lib/stub/setvbuf.c",
-          "lib/stub/sigaddset.c",
-          "lib/stub/sigblock.c",
-          "lib/stub/sigdelset.c",
-          "lib/stub/sigsetmask.c",
-          "lib/stub/sin.c",
-          "lib/stub/sqrt.c",
-          "lib/stub/strftime.c",
-          "lib/stub/sys_siglist.c",
-          "lib/stub/system.c",
-          "lib/stub/times.c",
-          "lib/stub/ttyname.c",
-          "lib/stub/utime.c",
-          "lib/linux/getegid.c",
-          "lib/linux/geteuid.c",
-          "lib/linux/getgid.c",
-          "lib/linux/getppid.c",
-          "lib/linux/getrusage.c",
-          "lib/linux/getuid.c",
-          "lib/linux/ioctl.c",
-          "lib/linux/mknod.c",
-          "lib/linux/readlink.c",
-          "lib/linux/setgid.c",
-          "lib/linux/settimer.c",
-          "lib/linux/setuid.c",
-          "lib/linux/signal.c",
-          "lib/linux/sigprogmask.c"
-        ],
-        "libc_mini_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-gcc/_exit.c",
-          "lib/linux/x86-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/mes/write.c"
-        ],
-        "libc_tcc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-gcc/_exit.c",
-          "lib/linux/x86-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86-mes-gcc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86-mes-gcc/setjmp.c"
-        ],
-        "libmescc_SOURCES": [
-          "lib/mes/globals.c",
-          "lib/linux/x86-mes-gcc/syscall-internal.c"
-        ],
-        "libtcc1_SOURCES": [
-          "lib/libtcc1.c"
-        ],
-        "mes_SOURCES": [
-          "src/builtins.c",
-          "src/cc.c",
-          "src/core.c",
-          "src/display.c",
-          "src/eval-apply.c",
-          "src/gc.c",
-          "src/globals.c",
-          "src/hash.c",
-          "src/lib.c",
-          "src/math.c",
-          "src/mes.c",
-          "src/module.c",
-          "src/posix.c",
-          "src/reader.c",
-          "src/stack.c",
-          "src/string.c",
-          "src/struct.c",
-          "src/symbol.c",
-          "src/variable.c",
-          "src/vector.c"
-        ]
-      },
-      "mescc": {
-        "libc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-mescc/_exit.c",
-          "lib/linux/x86-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86-mes-mescc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c"
-        ],
-        "libc_gnu_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-mescc/_exit.c",
-          "lib/linux/x86-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86-mes-mescc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86-mes-mescc/setjmp.c",
-          "lib/ctype/isalnum.c",
-          "lib/ctype/isalpha.c",
-          "lib/ctype/isascii.c",
-          "lib/ctype/iscntrl.c",
-          "lib/ctype/isgraph.c",
-          "lib/ctype/isprint.c",
-          "lib/ctype/ispunct.c",
-          "lib/math/ceil.c",
-          "lib/math/fabs.c",
-          "lib/math/floor.c",
-          "lib/mes/fdgets.c",
-          "lib/posix/alarm.c",
-          "lib/posix/execl.c",
-          "lib/posix/execlp.c",
-          "lib/posix/mktemp.c",
-          "lib/posix/pathconf.c",
-          "lib/posix/sbrk.c",
-          "lib/posix/sleep.c",
-          "lib/posix/unsetenv.c",
-          "lib/stdio/clearerr.c",
-          "lib/stdio/feof.c",
-          "lib/stdio/fgets.c",
-          "lib/stdio/fileno.c",
-          "lib/stdio/freopen.c",
-          "lib/stdio/fscanf.c",
-          "lib/stdio/perror.c",
-          "lib/stdio/vfscanf.c",
-          "lib/stdlib/__exit.c",
-          "lib/stdlib/abort.c",
-          "lib/stdlib/abs.c",
-          "lib/stdlib/alloca.c",
-          "lib/stdlib/atexit.c",
-          "lib/stdlib/atof.c",
-          "lib/stdlib/atol.c",
-          "lib/stdlib/mbstowcs.c",
-          "lib/string/bcmp.c",
-          "lib/string/bcopy.c",
-          "lib/string/bzero.c",
-          "lib/string/index.c",
-          "lib/string/rindex.c",
-          "lib/string/strcspn.c",
-          "lib/string/strdup.c",
-          "lib/string/strerror.c",
-          "lib/string/strncat.c",
-          "lib/string/strpbrk.c",
-          "lib/string/strspn.c",
-          "lib/stub/__cleanup.c",
-          "lib/stub/atan2.c",
-          "lib/stub/bsearch.c",
-          "lib/stub/chown.c",
-          "lib/stub/cos.c",
-          "lib/stub/ctime.c",
-          "lib/stub/exp.c",
-          "lib/stub/fpurge.c",
-          "lib/stub/freadahead.c",
-          "lib/stub/frexp.c",
-          "lib/stub/getgrgid.c",
-          "lib/stub/getgrnam.c",
-          "lib/stub/getlogin.c",
-          "lib/stub/getpgid.c",
-          "lib/stub/getpgrp.c",
-          "lib/stub/getpwnam.c",
-          "lib/stub/getpwuid.c",
-          "lib/stub/gmtime.c",
-          "lib/stub/log.c",
-          "lib/stub/mktime.c",
-          "lib/stub/modf.c",
-          "lib/stub/pclose.c",
-          "lib/stub/popen.c",
-          "lib/stub/pow.c",
-          "lib/stub/rand.c",
-          "lib/stub/rewind.c",
-          "lib/stub/setbuf.c",
-          "lib/stub/setgrent.c",
-          "lib/stub/setlocale.c",
-          "lib/stub/setvbuf.c",
-          "lib/stub/sigaddset.c",
-          "lib/stub/sigblock.c",
-          "lib/stub/sigdelset.c",
-          "lib/stub/sigsetmask.c",
-          "lib/stub/sin.c",
-          "lib/stub/sqrt.c",
-          "lib/stub/strftime.c",
-          "lib/stub/sys_siglist.c",
-          "lib/stub/system.c",
-          "lib/stub/times.c",
-          "lib/stub/ttyname.c",
-          "lib/stub/utime.c",
-          "lib/linux/getegid.c",
-          "lib/linux/geteuid.c",
-          "lib/linux/getgid.c",
-          "lib/linux/getppid.c",
-          "lib/linux/getrusage.c",
-          "lib/linux/getuid.c",
-          "lib/linux/ioctl.c",
-          "lib/linux/mknod.c",
-          "lib/linux/readlink.c",
-          "lib/linux/setgid.c",
-          "lib/linux/settimer.c",
-          "lib/linux/setuid.c",
-          "lib/linux/signal.c",
-          "lib/linux/sigprogmask.c"
-        ],
-        "libc_mini_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-mescc/_exit.c",
-          "lib/linux/x86-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/mes/write.c"
-        ],
-        "libc_tcc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86-mes-mescc/_exit.c",
-          "lib/linux/x86-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86-mes-mescc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86-mes-mescc/setjmp.c"
-        ],
-        "libmescc_SOURCES": [
-          "lib/mes/globals.c",
-          "lib/linux/x86-mes-mescc/syscall-internal.c"
-        ],
-        "libtcc1_SOURCES": [
-          "lib/libtcc1.c"
-        ],
-        "mes_SOURCES": [
-          "src/builtins.c",
-          "src/cc.c",
-          "src/core.c",
-          "src/display.c",
-          "src/eval-apply.c",
-          "src/gc.c",
-          "src/globals.c",
-          "src/hash.c",
-          "src/lib.c",
-          "src/math.c",
-          "src/mes.c",
-          "src/module.c",
-          "src/posix.c",
-          "src/reader.c",
-          "src/stack.c",
-          "src/string.c",
-          "src/struct.c",
-          "src/symbol.c",
-          "src/variable.c",
-          "src/vector.c"
-        ]
-      }
-    }
+  "x86.linux.gcc": {
+    "libc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-gcc/_exit.c lib/linux/x86-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86-mes-gcc/syscall.c lib/linux/getpid.c lib/linux/kill.c",
+    "libc_gnu1_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-gcc/_exit.c lib/linux/x86-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c",
+    "libc_gnu2_SOURCES": "lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86-mes-gcc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86-mes-gcc/setjmp.c lib/ctype/isalnum.c lib/ctype/isalpha.c lib/ctype/isascii.c lib/ctype/iscntrl.c lib/ctype/isgraph.c lib/ctype/isprint.c lib/ctype/ispunct.c lib/math/ceil.c lib/math/fabs.c lib/math/floor.c lib/mes/fdgets.c lib/posix/alarm.c lib/posix/execl.c lib/posix/execlp.c lib/posix/mktemp.c lib/posix/pathconf.c lib/posix/sbrk.c lib/posix/sleep.c lib/posix/unsetenv.c lib/stdio/clearerr.c lib/stdio/feof.c lib/stdio/fgets.c lib/stdio/fileno.c lib/stdio/freopen.c lib/stdio/fscanf.c lib/stdio/perror.c lib/stdio/vfscanf.c lib/stdlib/__exit.c lib/stdlib/abort.c lib/stdlib/abs.c lib/stdlib/alloca.c lib/stdlib/atexit.c lib/stdlib/atof.c lib/stdlib/atol.c lib/stdlib/mbstowcs.c lib/string/bcmp.c lib/string/bcopy.c lib/string/bzero.c lib/string/index.c lib/string/rindex.c lib/string/strcspn.c lib/string/strdup.c lib/string/strerror.c lib/string/strncat.c lib/string/strpbrk.c lib/string/strspn.c lib/stub/__cleanup.c lib/stub/atan2.c lib/stub/bsearch.c lib/stub/chown.c lib/stub/cos.c lib/stub/ctime.c lib/stub/exp.c lib/stub/fpurge.c lib/stub/freadahead.c lib/stub/frexp.c lib/stub/getgrgid.c lib/stub/getgrnam.c lib/stub/getlogin.c lib/stub/getpgid.c lib/stub/getpgrp.c lib/stub/getpwnam.c lib/stub/getpwuid.c lib/stub/gmtime.c lib/stub/log.c lib/stub/mktime.c lib/stub/modf.c lib/stub/pclose.c lib/stub/popen.c lib/stub/pow.c lib/stub/rand.c lib/stub/rewind.c lib/stub/setbuf.c lib/stub/setgrent.c lib/stub/setlocale.c lib/stub/setvbuf.c lib/stub/sigaddset.c lib/stub/sigblock.c lib/stub/sigdelset.c lib/stub/sigsetmask.c lib/stub/sin.c lib/stub/sqrt.c lib/stub/strftime.c lib/stub/sys_siglist.c lib/stub/system.c lib/stub/times.c lib/stub/ttyname.c lib/stub/utime.c lib/linux/getegid.c lib/linux/geteuid.c lib/linux/getgid.c lib/linux/getppid.c lib/linux/getrusage.c lib/linux/getuid.c lib/linux/ioctl.c lib/linux/mknod.c lib/linux/readlink.c lib/linux/setgid.c lib/linux/settimer.c lib/linux/setuid.c lib/linux/signal.c lib/linux/sigprogmask.c",
+    "libc_mini_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-gcc/_exit.c lib/linux/x86-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/mes/write.c",
+    "libc_tcc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-gcc/_exit.c lib/linux/x86-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86-mes-gcc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86-mes-gcc/setjmp.c",
+    "libmescc_SOURCES": "lib/mes/globals.c lib/linux/x86-mes-gcc/syscall-internal.c",
+    "libtcc1_SOURCES": "lib/libtcc1.c",
+    "mes_SOURCES": "src/builtins.c src/cc.c src/core.c src/display.c src/eval-apply.c src/gc.c src/globals.c src/hash.c src/lib.c src/math.c src/mes.c src/module.c src/posix.c src/reader.c src/stack.c src/string.c src/struct.c src/symbol.c src/variable.c src/vector.c"
   },
-  "x86_64": {
-    "linux": {
-      "gcc": {
-        "libc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-gcc/_exit.c",
-          "lib/linux/x86_64-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86_64-mes-gcc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c"
-        ],
-        "libc_gnu_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-gcc/_exit.c",
-          "lib/linux/x86_64-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86_64-mes-gcc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86_64-mes-gcc/setjmp.c",
-          "lib/ctype/isalnum.c",
-          "lib/ctype/isalpha.c",
-          "lib/ctype/isascii.c",
-          "lib/ctype/iscntrl.c",
-          "lib/ctype/isgraph.c",
-          "lib/ctype/isprint.c",
-          "lib/ctype/ispunct.c",
-          "lib/math/ceil.c",
-          "lib/math/fabs.c",
-          "lib/math/floor.c",
-          "lib/mes/fdgets.c",
-          "lib/posix/alarm.c",
-          "lib/posix/execl.c",
-          "lib/posix/execlp.c",
-          "lib/posix/mktemp.c",
-          "lib/posix/pathconf.c",
-          "lib/posix/sbrk.c",
-          "lib/posix/sleep.c",
-          "lib/posix/unsetenv.c",
-          "lib/stdio/clearerr.c",
-          "lib/stdio/feof.c",
-          "lib/stdio/fgets.c",
-          "lib/stdio/fileno.c",
-          "lib/stdio/freopen.c",
-          "lib/stdio/fscanf.c",
-          "lib/stdio/perror.c",
-          "lib/stdio/vfscanf.c",
-          "lib/stdlib/__exit.c",
-          "lib/stdlib/abort.c",
-          "lib/stdlib/abs.c",
-          "lib/stdlib/alloca.c",
-          "lib/stdlib/atexit.c",
-          "lib/stdlib/atof.c",
-          "lib/stdlib/atol.c",
-          "lib/stdlib/mbstowcs.c",
-          "lib/string/bcmp.c",
-          "lib/string/bcopy.c",
-          "lib/string/bzero.c",
-          "lib/string/index.c",
-          "lib/string/rindex.c",
-          "lib/string/strcspn.c",
-          "lib/string/strdup.c",
-          "lib/string/strerror.c",
-          "lib/string/strncat.c",
-          "lib/string/strpbrk.c",
-          "lib/string/strspn.c",
-          "lib/stub/__cleanup.c",
-          "lib/stub/atan2.c",
-          "lib/stub/bsearch.c",
-          "lib/stub/chown.c",
-          "lib/stub/cos.c",
-          "lib/stub/ctime.c",
-          "lib/stub/exp.c",
-          "lib/stub/fpurge.c",
-          "lib/stub/freadahead.c",
-          "lib/stub/frexp.c",
-          "lib/stub/getgrgid.c",
-          "lib/stub/getgrnam.c",
-          "lib/stub/getlogin.c",
-          "lib/stub/getpgid.c",
-          "lib/stub/getpgrp.c",
-          "lib/stub/getpwnam.c",
-          "lib/stub/getpwuid.c",
-          "lib/stub/gmtime.c",
-          "lib/stub/log.c",
-          "lib/stub/mktime.c",
-          "lib/stub/modf.c",
-          "lib/stub/pclose.c",
-          "lib/stub/popen.c",
-          "lib/stub/pow.c",
-          "lib/stub/rand.c",
-          "lib/stub/rewind.c",
-          "lib/stub/setbuf.c",
-          "lib/stub/setgrent.c",
-          "lib/stub/setlocale.c",
-          "lib/stub/setvbuf.c",
-          "lib/stub/sigaddset.c",
-          "lib/stub/sigblock.c",
-          "lib/stub/sigdelset.c",
-          "lib/stub/sigsetmask.c",
-          "lib/stub/sin.c",
-          "lib/stub/sqrt.c",
-          "lib/stub/strftime.c",
-          "lib/stub/sys_siglist.c",
-          "lib/stub/system.c",
-          "lib/stub/times.c",
-          "lib/stub/ttyname.c",
-          "lib/stub/utime.c",
-          "lib/linux/getegid.c",
-          "lib/linux/geteuid.c",
-          "lib/linux/getgid.c",
-          "lib/linux/getppid.c",
-          "lib/linux/getrusage.c",
-          "lib/linux/getuid.c",
-          "lib/linux/ioctl.c",
-          "lib/linux/mknod.c",
-          "lib/linux/readlink.c",
-          "lib/linux/setgid.c",
-          "lib/linux/settimer.c",
-          "lib/linux/setuid.c",
-          "lib/linux/signal.c",
-          "lib/linux/sigprogmask.c"
-        ],
-        "libc_mini_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-gcc/_exit.c",
-          "lib/linux/x86_64-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/mes/write.c"
-        ],
-        "libc_tcc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-gcc/_exit.c",
-          "lib/linux/x86_64-mes-gcc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86_64-mes-gcc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86_64-mes-gcc/setjmp.c"
-        ],
-        "libmescc_SOURCES": [
-          "lib/mes/globals.c",
-          "lib/linux/x86_64-mes-gcc/syscall-internal.c"
-        ],
-        "libtcc1_SOURCES": [
-          "lib/libtcc1.c"
-        ],
-        "mes_SOURCES": [
-          "src/builtins.c",
-          "src/cc.c",
-          "src/core.c",
-          "src/display.c",
-          "src/eval-apply.c",
-          "src/gc.c",
-          "src/globals.c",
-          "src/hash.c",
-          "src/lib.c",
-          "src/math.c",
-          "src/mes.c",
-          "src/module.c",
-          "src/posix.c",
-          "src/reader.c",
-          "src/stack.c",
-          "src/string.c",
-          "src/struct.c",
-          "src/symbol.c",
-          "src/variable.c",
-          "src/vector.c"
-        ]
-      },
-      "mescc": {
-        "libc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-mescc/_exit.c",
-          "lib/linux/x86_64-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86_64-mes-mescc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c"
-        ],
-        "libc_gnu_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-mescc/_exit.c",
-          "lib/linux/x86_64-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86_64-mes-mescc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86_64-mes-mescc/setjmp.c",
-          "lib/ctype/isalnum.c",
-          "lib/ctype/isalpha.c",
-          "lib/ctype/isascii.c",
-          "lib/ctype/iscntrl.c",
-          "lib/ctype/isgraph.c",
-          "lib/ctype/isprint.c",
-          "lib/ctype/ispunct.c",
-          "lib/math/ceil.c",
-          "lib/math/fabs.c",
-          "lib/math/floor.c",
-          "lib/mes/fdgets.c",
-          "lib/posix/alarm.c",
-          "lib/posix/execl.c",
-          "lib/posix/execlp.c",
-          "lib/posix/mktemp.c",
-          "lib/posix/pathconf.c",
-          "lib/posix/sbrk.c",
-          "lib/posix/sleep.c",
-          "lib/posix/unsetenv.c",
-          "lib/stdio/clearerr.c",
-          "lib/stdio/feof.c",
-          "lib/stdio/fgets.c",
-          "lib/stdio/fileno.c",
-          "lib/stdio/freopen.c",
-          "lib/stdio/fscanf.c",
-          "lib/stdio/perror.c",
-          "lib/stdio/vfscanf.c",
-          "lib/stdlib/__exit.c",
-          "lib/stdlib/abort.c",
-          "lib/stdlib/abs.c",
-          "lib/stdlib/alloca.c",
-          "lib/stdlib/atexit.c",
-          "lib/stdlib/atof.c",
-          "lib/stdlib/atol.c",
-          "lib/stdlib/mbstowcs.c",
-          "lib/string/bcmp.c",
-          "lib/string/bcopy.c",
-          "lib/string/bzero.c",
-          "lib/string/index.c",
-          "lib/string/rindex.c",
-          "lib/string/strcspn.c",
-          "lib/string/strdup.c",
-          "lib/string/strerror.c",
-          "lib/string/strncat.c",
-          "lib/string/strpbrk.c",
-          "lib/string/strspn.c",
-          "lib/stub/__cleanup.c",
-          "lib/stub/atan2.c",
-          "lib/stub/bsearch.c",
-          "lib/stub/chown.c",
-          "lib/stub/cos.c",
-          "lib/stub/ctime.c",
-          "lib/stub/exp.c",
-          "lib/stub/fpurge.c",
-          "lib/stub/freadahead.c",
-          "lib/stub/frexp.c",
-          "lib/stub/getgrgid.c",
-          "lib/stub/getgrnam.c",
-          "lib/stub/getlogin.c",
-          "lib/stub/getpgid.c",
-          "lib/stub/getpgrp.c",
-          "lib/stub/getpwnam.c",
-          "lib/stub/getpwuid.c",
-          "lib/stub/gmtime.c",
-          "lib/stub/log.c",
-          "lib/stub/mktime.c",
-          "lib/stub/modf.c",
-          "lib/stub/pclose.c",
-          "lib/stub/popen.c",
-          "lib/stub/pow.c",
-          "lib/stub/rand.c",
-          "lib/stub/rewind.c",
-          "lib/stub/setbuf.c",
-          "lib/stub/setgrent.c",
-          "lib/stub/setlocale.c",
-          "lib/stub/setvbuf.c",
-          "lib/stub/sigaddset.c",
-          "lib/stub/sigblock.c",
-          "lib/stub/sigdelset.c",
-          "lib/stub/sigsetmask.c",
-          "lib/stub/sin.c",
-          "lib/stub/sqrt.c",
-          "lib/stub/strftime.c",
-          "lib/stub/sys_siglist.c",
-          "lib/stub/system.c",
-          "lib/stub/times.c",
-          "lib/stub/ttyname.c",
-          "lib/stub/utime.c",
-          "lib/linux/getegid.c",
-          "lib/linux/geteuid.c",
-          "lib/linux/getgid.c",
-          "lib/linux/getppid.c",
-          "lib/linux/getrusage.c",
-          "lib/linux/getuid.c",
-          "lib/linux/ioctl.c",
-          "lib/linux/mknod.c",
-          "lib/linux/readlink.c",
-          "lib/linux/setgid.c",
-          "lib/linux/settimer.c",
-          "lib/linux/setuid.c",
-          "lib/linux/signal.c",
-          "lib/linux/sigprogmask.c"
-        ],
-        "libc_mini_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-mescc/_exit.c",
-          "lib/linux/x86_64-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/mes/write.c"
-        ],
-        "libc_tcc_SOURCES": [
-          "lib/mes/__init_io.c",
-          "lib/mes/eputs.c",
-          "lib/mes/oputs.c",
-          "lib/mes/globals.c",
-          "lib/stdlib/exit.c",
-          "lib/linux/x86_64-mes-mescc/_exit.c",
-          "lib/linux/x86_64-mes-mescc/_write.c",
-          "lib/stdlib/puts.c",
-          "lib/string/strlen.c",
-          "lib/ctype/isnumber.c",
-          "lib/mes/abtol.c",
-          "lib/mes/cast.c",
-          "lib/mes/eputc.c",
-          "lib/mes/fdgetc.c",
-          "lib/mes/fdputc.c",
-          "lib/mes/fdputs.c",
-          "lib/mes/fdungetc.c",
-          "lib/mes/itoa.c",
-          "lib/mes/ltoa.c",
-          "lib/mes/ltoab.c",
-          "lib/mes/mes_open.c",
-          "lib/mes/ntoab.c",
-          "lib/mes/oputc.c",
-          "lib/mes/ultoa.c",
-          "lib/mes/utoa.c",
-          "lib/stub/__raise.c",
-          "lib/ctype/isdigit.c",
-          "lib/ctype/isspace.c",
-          "lib/ctype/isxdigit.c",
-          "lib/mes/assert_msg.c",
-          "lib/posix/write.c",
-          "lib/stdlib/atoi.c",
-          "lib/linux/lseek.c",
-          "lib/dirent/__getdirentries.c",
-          "lib/dirent/closedir.c",
-          "lib/dirent/opendir.c",
-          "lib/mes/__assert_fail.c",
-          "lib/mes/__buffered_read.c",
-          "lib/mes/__mes_debug.c",
-          "lib/posix/execv.c",
-          "lib/posix/getcwd.c",
-          "lib/posix/getenv.c",
-          "lib/posix/isatty.c",
-          "lib/posix/open.c",
-          "lib/posix/buffered-read.c",
-          "lib/posix/setenv.c",
-          "lib/posix/wait.c",
-          "lib/stdio/fgetc.c",
-          "lib/stdio/fputc.c",
-          "lib/stdio/fputs.c",
-          "lib/stdio/getc.c",
-          "lib/stdio/getchar.c",
-          "lib/stdio/putc.c",
-          "lib/stdio/putchar.c",
-          "lib/stdio/ungetc.c",
-          "lib/stdlib/calloc.c",
-          "lib/stdlib/free.c",
-          "lib/stdlib/realloc.c",
-          "lib/string/memchr.c",
-          "lib/string/memcmp.c",
-          "lib/string/memcpy.c",
-          "lib/string/memmove.c",
-          "lib/string/memset.c",
-          "lib/string/strcmp.c",
-          "lib/string/strcpy.c",
-          "lib/string/strncmp.c",
-          "lib/posix/raise.c",
-          "lib/linux/access.c",
-          "lib/linux/brk.c",
-          "lib/linux/chdir.c",
-          "lib/linux/chmod.c",
-          "lib/linux/clock_gettime.c",
-          "lib/linux/close.c",
-          "lib/linux/dup.c",
-          "lib/linux/dup2.c",
-          "lib/linux/execve.c",
-          "lib/linux/fcntl.c",
-          "lib/linux/fork.c",
-          "lib/linux/fstat.c",
-          "lib/linux/fsync.c",
-          "lib/linux/_getcwd.c",
-          "lib/linux/getdents.c",
-          "lib/linux/gettimeofday.c",
-          "lib/linux/ioctl3.c",
-          "lib/linux/link.c",
-          "lib/linux/lstat.c",
-          "lib/linux/_open3.c",
-          "lib/linux/malloc.c",
-          "lib/linux/mkdir.c",
-          "lib/linux/nanosleep.c",
-          "lib/linux/pipe.c",
-          "lib/linux/_read.c",
-          "lib/linux/readdir.c",
-          "lib/linux/rename.c",
-          "lib/linux/rmdir.c",
-          "lib/linux/stat.c",
-          "lib/linux/symlink.c",
-          "lib/linux/time.c",
-          "lib/linux/umask.c",
-          "lib/linux/uname.c",
-          "lib/linux/unlink.c",
-          "lib/linux/utimensat.c",
-          "lib/linux/wait4.c",
-          "lib/linux/waitpid.c",
-          "lib/linux/x86_64-mes-mescc/syscall.c",
-          "lib/linux/getpid.c",
-          "lib/linux/kill.c",
-          "lib/ctype/islower.c",
-          "lib/ctype/isupper.c",
-          "lib/ctype/tolower.c",
-          "lib/ctype/toupper.c",
-          "lib/mes/abtod.c",
-          "lib/mes/dtoab.c",
-          "lib/mes/search-path.c",
-          "lib/posix/execvp.c",
-          "lib/stdio/fclose.c",
-          "lib/stdio/fdopen.c",
-          "lib/stdio/ferror.c",
-          "lib/stdio/fflush.c",
-          "lib/stdio/fopen.c",
-          "lib/stdio/fprintf.c",
-          "lib/stdio/fread.c",
-          "lib/stdio/fseek.c",
-          "lib/stdio/ftell.c",
-          "lib/stdio/fwrite.c",
-          "lib/stdio/printf.c",
-          "lib/stdio/remove.c",
-          "lib/stdio/snprintf.c",
-          "lib/stdio/sprintf.c",
-          "lib/stdio/sscanf.c",
-          "lib/stdio/vfprintf.c",
-          "lib/stdio/vprintf.c",
-          "lib/stdio/vsnprintf.c",
-          "lib/stdio/vsprintf.c",
-          "lib/stdio/vsscanf.c",
-          "lib/stdlib/qsort.c",
-          "lib/stdlib/strtod.c",
-          "lib/stdlib/strtof.c",
-          "lib/stdlib/strtol.c",
-          "lib/stdlib/strtold.c",
-          "lib/stdlib/strtoll.c",
-          "lib/stdlib/strtoul.c",
-          "lib/stdlib/strtoull.c",
-          "lib/string/memmem.c",
-          "lib/string/strcat.c",
-          "lib/string/strchr.c",
-          "lib/string/strlwr.c",
-          "lib/string/strncpy.c",
-          "lib/string/strrchr.c",
-          "lib/string/strstr.c",
-          "lib/string/strupr.c",
-          "lib/stub/sigaction.c",
-          "lib/stub/ldexp.c",
-          "lib/stub/mprotect.c",
-          "lib/stub/localtime.c",
-          "lib/stub/putenv.c",
-          "lib/stub/realpath.c",
-          "lib/stub/sigemptyset.c",
-          "lib/x86_64-mes-mescc/setjmp.c"
-        ],
-        "libmescc_SOURCES": [
-          "lib/mes/globals.c",
-          "lib/linux/x86_64-mes-mescc/syscall-internal.c"
-        ],
-        "libtcc1_SOURCES": [
-          "lib/libtcc1.c"
-        ],
-        "mes_SOURCES": [
-          "src/builtins.c",
-          "src/cc.c",
-          "src/core.c",
-          "src/display.c",
-          "src/eval-apply.c",
-          "src/gc.c",
-          "src/globals.c",
-          "src/hash.c",
-          "src/lib.c",
-          "src/math.c",
-          "src/mes.c",
-          "src/module.c",
-          "src/posix.c",
-          "src/reader.c",
-          "src/stack.c",
-          "src/string.c",
-          "src/struct.c",
-          "src/symbol.c",
-          "src/variable.c",
-          "src/vector.c"
-        ]
-      }
-    }
+  "x86.linux.mescc": {
+    "libc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-mescc/_exit.c lib/linux/x86-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86-mes-mescc/syscall.c lib/linux/getpid.c lib/linux/kill.c",
+    "libc_gnu1_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-mescc/_exit.c lib/linux/x86-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c",
+    "libc_gnu2_SOURCES": "lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86-mes-mescc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86-mes-mescc/setjmp.c lib/ctype/isalnum.c lib/ctype/isalpha.c lib/ctype/isascii.c lib/ctype/iscntrl.c lib/ctype/isgraph.c lib/ctype/isprint.c lib/ctype/ispunct.c lib/math/ceil.c lib/math/fabs.c lib/math/floor.c lib/mes/fdgets.c lib/posix/alarm.c lib/posix/execl.c lib/posix/execlp.c lib/posix/mktemp.c lib/posix/pathconf.c lib/posix/sbrk.c lib/posix/sleep.c lib/posix/unsetenv.c lib/stdio/clearerr.c lib/stdio/feof.c lib/stdio/fgets.c lib/stdio/fileno.c lib/stdio/freopen.c lib/stdio/fscanf.c lib/stdio/perror.c lib/stdio/vfscanf.c lib/stdlib/__exit.c lib/stdlib/abort.c lib/stdlib/abs.c lib/stdlib/alloca.c lib/stdlib/atexit.c lib/stdlib/atof.c lib/stdlib/atol.c lib/stdlib/mbstowcs.c lib/string/bcmp.c lib/string/bcopy.c lib/string/bzero.c lib/string/index.c lib/string/rindex.c lib/string/strcspn.c lib/string/strdup.c lib/string/strerror.c lib/string/strncat.c lib/string/strpbrk.c lib/string/strspn.c lib/stub/__cleanup.c lib/stub/atan2.c lib/stub/bsearch.c lib/stub/chown.c lib/stub/cos.c lib/stub/ctime.c lib/stub/exp.c lib/stub/fpurge.c lib/stub/freadahead.c lib/stub/frexp.c lib/stub/getgrgid.c lib/stub/getgrnam.c lib/stub/getlogin.c lib/stub/getpgid.c lib/stub/getpgrp.c lib/stub/getpwnam.c lib/stub/getpwuid.c lib/stub/gmtime.c lib/stub/log.c lib/stub/mktime.c lib/stub/modf.c lib/stub/pclose.c lib/stub/popen.c lib/stub/pow.c lib/stub/rand.c lib/stub/rewind.c lib/stub/setbuf.c lib/stub/setgrent.c lib/stub/setlocale.c lib/stub/setvbuf.c lib/stub/sigaddset.c lib/stub/sigblock.c lib/stub/sigdelset.c lib/stub/sigsetmask.c lib/stub/sin.c lib/stub/sqrt.c lib/stub/strftime.c lib/stub/sys_siglist.c lib/stub/system.c lib/stub/times.c lib/stub/ttyname.c lib/stub/utime.c lib/linux/getegid.c lib/linux/geteuid.c lib/linux/getgid.c lib/linux/getppid.c lib/linux/getrusage.c lib/linux/getuid.c lib/linux/ioctl.c lib/linux/mknod.c lib/linux/readlink.c lib/linux/setgid.c lib/linux/settimer.c lib/linux/setuid.c lib/linux/signal.c lib/linux/sigprogmask.c",
+    "libc_mini_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-mescc/_exit.c lib/linux/x86-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/mes/write.c",
+    "libc_tcc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86-mes-mescc/_exit.c lib/linux/x86-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86-mes-mescc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86-mes-mescc/setjmp.c",
+    "libmescc_SOURCES": "lib/mes/globals.c lib/linux/x86-mes-mescc/syscall-internal.c",
+    "libtcc1_SOURCES": "lib/libtcc1.c",
+    "mes_SOURCES": "src/builtins.c src/cc.c src/core.c src/display.c src/eval-apply.c src/gc.c src/globals.c src/hash.c src/lib.c src/math.c src/mes.c src/module.c src/posix.c src/reader.c src/stack.c src/string.c src/struct.c src/symbol.c src/variable.c src/vector.c"
+  },
+  "x86_64.linux.gcc": {
+    "libc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-gcc/_exit.c lib/linux/x86_64-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86_64-mes-gcc/syscall.c lib/linux/getpid.c lib/linux/kill.c",
+    "libc_gnu1_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-gcc/_exit.c lib/linux/x86_64-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c",
+    "libc_gnu2_SOURCES": "lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86_64-mes-gcc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86_64-mes-gcc/setjmp.c lib/ctype/isalnum.c lib/ctype/isalpha.c lib/ctype/isascii.c lib/ctype/iscntrl.c lib/ctype/isgraph.c lib/ctype/isprint.c lib/ctype/ispunct.c lib/math/ceil.c lib/math/fabs.c lib/math/floor.c lib/mes/fdgets.c lib/posix/alarm.c lib/posix/execl.c lib/posix/execlp.c lib/posix/mktemp.c lib/posix/pathconf.c lib/posix/sbrk.c lib/posix/sleep.c lib/posix/unsetenv.c lib/stdio/clearerr.c lib/stdio/feof.c lib/stdio/fgets.c lib/stdio/fileno.c lib/stdio/freopen.c lib/stdio/fscanf.c lib/stdio/perror.c lib/stdio/vfscanf.c lib/stdlib/__exit.c lib/stdlib/abort.c lib/stdlib/abs.c lib/stdlib/alloca.c lib/stdlib/atexit.c lib/stdlib/atof.c lib/stdlib/atol.c lib/stdlib/mbstowcs.c lib/string/bcmp.c lib/string/bcopy.c lib/string/bzero.c lib/string/index.c lib/string/rindex.c lib/string/strcspn.c lib/string/strdup.c lib/string/strerror.c lib/string/strncat.c lib/string/strpbrk.c lib/string/strspn.c lib/stub/__cleanup.c lib/stub/atan2.c lib/stub/bsearch.c lib/stub/chown.c lib/stub/cos.c lib/stub/ctime.c lib/stub/exp.c lib/stub/fpurge.c lib/stub/freadahead.c lib/stub/frexp.c lib/stub/getgrgid.c lib/stub/getgrnam.c lib/stub/getlogin.c lib/stub/getpgid.c lib/stub/getpgrp.c lib/stub/getpwnam.c lib/stub/getpwuid.c lib/stub/gmtime.c lib/stub/log.c lib/stub/mktime.c lib/stub/modf.c lib/stub/pclose.c lib/stub/popen.c lib/stub/pow.c lib/stub/rand.c lib/stub/rewind.c lib/stub/setbuf.c lib/stub/setgrent.c lib/stub/setlocale.c lib/stub/setvbuf.c lib/stub/sigaddset.c lib/stub/sigblock.c lib/stub/sigdelset.c lib/stub/sigsetmask.c lib/stub/sin.c lib/stub/sqrt.c lib/stub/strftime.c lib/stub/sys_siglist.c lib/stub/system.c lib/stub/times.c lib/stub/ttyname.c lib/stub/utime.c lib/linux/getegid.c lib/linux/geteuid.c lib/linux/getgid.c lib/linux/getppid.c lib/linux/getrusage.c lib/linux/getuid.c lib/linux/ioctl.c lib/linux/mknod.c lib/linux/readlink.c lib/linux/setgid.c lib/linux/settimer.c lib/linux/setuid.c lib/linux/signal.c lib/linux/sigprogmask.c",
+    "libc_mini_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-gcc/_exit.c lib/linux/x86_64-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/mes/write.c",
+    "libc_tcc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-gcc/_exit.c lib/linux/x86_64-mes-gcc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86_64-mes-gcc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86_64-mes-gcc/setjmp.c",
+    "libmescc_SOURCES": "lib/mes/globals.c lib/linux/x86_64-mes-gcc/syscall-internal.c",
+    "libtcc1_SOURCES": "lib/libtcc1.c",
+    "mes_SOURCES": "src/builtins.c src/cc.c src/core.c src/display.c src/eval-apply.c src/gc.c src/globals.c src/hash.c src/lib.c src/math.c src/mes.c src/module.c src/posix.c src/reader.c src/stack.c src/string.c src/struct.c src/symbol.c src/variable.c src/vector.c"
+  },
+  "x86_64.linux.mescc": {
+    "libc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-mescc/_exit.c lib/linux/x86_64-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86_64-mes-mescc/syscall.c lib/linux/getpid.c lib/linux/kill.c",
+    "libc_gnu1_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-mescc/_exit.c lib/linux/x86_64-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c",
+    "libc_gnu2_SOURCES": "lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86_64-mes-mescc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86_64-mes-mescc/setjmp.c lib/ctype/isalnum.c lib/ctype/isalpha.c lib/ctype/isascii.c lib/ctype/iscntrl.c lib/ctype/isgraph.c lib/ctype/isprint.c lib/ctype/ispunct.c lib/math/ceil.c lib/math/fabs.c lib/math/floor.c lib/mes/fdgets.c lib/posix/alarm.c lib/posix/execl.c lib/posix/execlp.c lib/posix/mktemp.c lib/posix/pathconf.c lib/posix/sbrk.c lib/posix/sleep.c lib/posix/unsetenv.c lib/stdio/clearerr.c lib/stdio/feof.c lib/stdio/fgets.c lib/stdio/fileno.c lib/stdio/freopen.c lib/stdio/fscanf.c lib/stdio/perror.c lib/stdio/vfscanf.c lib/stdlib/__exit.c lib/stdlib/abort.c lib/stdlib/abs.c lib/stdlib/alloca.c lib/stdlib/atexit.c lib/stdlib/atof.c lib/stdlib/atol.c lib/stdlib/mbstowcs.c lib/string/bcmp.c lib/string/bcopy.c lib/string/bzero.c lib/string/index.c lib/string/rindex.c lib/string/strcspn.c lib/string/strdup.c lib/string/strerror.c lib/string/strncat.c lib/string/strpbrk.c lib/string/strspn.c lib/stub/__cleanup.c lib/stub/atan2.c lib/stub/bsearch.c lib/stub/chown.c lib/stub/cos.c lib/stub/ctime.c lib/stub/exp.c lib/stub/fpurge.c lib/stub/freadahead.c lib/stub/frexp.c lib/stub/getgrgid.c lib/stub/getgrnam.c lib/stub/getlogin.c lib/stub/getpgid.c lib/stub/getpgrp.c lib/stub/getpwnam.c lib/stub/getpwuid.c lib/stub/gmtime.c lib/stub/log.c lib/stub/mktime.c lib/stub/modf.c lib/stub/pclose.c lib/stub/popen.c lib/stub/pow.c lib/stub/rand.c lib/stub/rewind.c lib/stub/setbuf.c lib/stub/setgrent.c lib/stub/setlocale.c lib/stub/setvbuf.c lib/stub/sigaddset.c lib/stub/sigblock.c lib/stub/sigdelset.c lib/stub/sigsetmask.c lib/stub/sin.c lib/stub/sqrt.c lib/stub/strftime.c lib/stub/sys_siglist.c lib/stub/system.c lib/stub/times.c lib/stub/ttyname.c lib/stub/utime.c lib/linux/getegid.c lib/linux/geteuid.c lib/linux/getgid.c lib/linux/getppid.c lib/linux/getrusage.c lib/linux/getuid.c lib/linux/ioctl.c lib/linux/mknod.c lib/linux/readlink.c lib/linux/setgid.c lib/linux/settimer.c lib/linux/setuid.c lib/linux/signal.c lib/linux/sigprogmask.c",
+    "libc_mini_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-mescc/_exit.c lib/linux/x86_64-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/mes/write.c",
+    "libc_tcc_SOURCES": "lib/mes/__init_io.c lib/mes/eputs.c lib/mes/oputs.c lib/mes/globals.c lib/stdlib/exit.c lib/linux/x86_64-mes-mescc/_exit.c lib/linux/x86_64-mes-mescc/_write.c lib/stdlib/puts.c lib/string/strlen.c lib/ctype/isnumber.c lib/mes/abtol.c lib/mes/cast.c lib/mes/eputc.c lib/mes/fdgetc.c lib/mes/fdputc.c lib/mes/fdputs.c lib/mes/fdungetc.c lib/mes/itoa.c lib/mes/ltoa.c lib/mes/ltoab.c lib/mes/mes_open.c lib/mes/ntoab.c lib/mes/oputc.c lib/mes/ultoa.c lib/mes/utoa.c lib/stub/__raise.c lib/ctype/isdigit.c lib/ctype/isspace.c lib/ctype/isxdigit.c lib/mes/assert_msg.c lib/posix/write.c lib/stdlib/atoi.c lib/linux/lseek.c lib/dirent/__getdirentries.c lib/dirent/closedir.c lib/dirent/opendir.c lib/mes/__assert_fail.c lib/mes/__buffered_read.c lib/mes/__mes_debug.c lib/posix/execv.c lib/posix/getcwd.c lib/posix/getenv.c lib/posix/isatty.c lib/posix/open.c lib/posix/buffered-read.c lib/posix/setenv.c lib/posix/wait.c lib/stdio/fgetc.c lib/stdio/fputc.c lib/stdio/fputs.c lib/stdio/getc.c lib/stdio/getchar.c lib/stdio/putc.c lib/stdio/putchar.c lib/stdio/ungetc.c lib/stdlib/calloc.c lib/stdlib/free.c lib/stdlib/realloc.c lib/string/memchr.c lib/string/memcmp.c lib/string/memcpy.c lib/string/memmove.c lib/string/memset.c lib/string/strcmp.c lib/string/strcpy.c lib/string/strncmp.c lib/posix/raise.c lib/linux/access.c lib/linux/brk.c lib/linux/chdir.c lib/linux/chmod.c lib/linux/clock_gettime.c lib/linux/close.c lib/linux/dup.c lib/linux/dup2.c lib/linux/execve.c lib/linux/fcntl.c lib/linux/fork.c lib/linux/fstat.c lib/linux/fsync.c lib/linux/_getcwd.c lib/linux/getdents.c lib/linux/gettimeofday.c lib/linux/ioctl3.c lib/linux/link.c lib/linux/lstat.c lib/linux/_open3.c lib/linux/malloc.c lib/linux/mkdir.c lib/linux/nanosleep.c lib/linux/pipe.c lib/linux/_read.c lib/linux/readdir.c lib/linux/rename.c lib/linux/rmdir.c lib/linux/stat.c lib/linux/symlink.c lib/linux/time.c lib/linux/umask.c lib/linux/uname.c lib/linux/unlink.c lib/linux/utimensat.c lib/linux/wait4.c lib/linux/waitpid.c lib/linux/x86_64-mes-mescc/syscall.c lib/linux/getpid.c lib/linux/kill.c lib/ctype/islower.c lib/ctype/isupper.c lib/ctype/tolower.c lib/ctype/toupper.c lib/mes/abtod.c lib/mes/dtoab.c lib/mes/search-path.c lib/posix/execvp.c lib/stdio/fclose.c lib/stdio/fdopen.c lib/stdio/ferror.c lib/stdio/fflush.c lib/stdio/fopen.c lib/stdio/fprintf.c lib/stdio/fread.c lib/stdio/fseek.c lib/stdio/ftell.c lib/stdio/fwrite.c lib/stdio/printf.c lib/stdio/remove.c lib/stdio/snprintf.c lib/stdio/sprintf.c lib/stdio/sscanf.c lib/stdio/vfprintf.c lib/stdio/vprintf.c lib/stdio/vsnprintf.c lib/stdio/vsprintf.c lib/stdio/vsscanf.c lib/stdlib/qsort.c lib/stdlib/strtod.c lib/stdlib/strtof.c lib/stdlib/strtol.c lib/stdlib/strtold.c lib/stdlib/strtoll.c lib/stdlib/strtoul.c lib/stdlib/strtoull.c lib/string/memmem.c lib/string/strcat.c lib/string/strchr.c lib/string/strlwr.c lib/string/strncpy.c lib/string/strrchr.c lib/string/strstr.c lib/string/strupr.c lib/stub/sigaction.c lib/stub/ldexp.c lib/stub/mprotect.c lib/stub/localtime.c lib/stub/putenv.c lib/stub/realpath.c lib/stub/sigemptyset.c lib/x86_64-mes-mescc/setjmp.c",
+    "libmescc_SOURCES": "lib/mes/globals.c lib/linux/x86_64-mes-mescc/syscall-internal.c",
+    "libtcc1_SOURCES": "lib/libtcc1.c",
+    "mes_SOURCES": "src/builtins.c src/cc.c src/core.c src/display.c src/eval-apply.c src/gc.c src/globals.c src/hash.c src/lib.c src/math.c src/mes.c src/module.c src/posix.c src/reader.c src/stack.c src/string.c src/struct.c src/symbol.c src/variable.c src/vector.c"
   }
 }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default-builder.kaem b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default-builder.kaem
new file mode 100644
index 000000000000..6f09cbf29422
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default-builder.kaem
@@ -0,0 +1 @@
+kaem --verbose --strict --file ${cmdPath}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
index 77647dd418ad..4b2c7d7dfa62 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
@@ -12,6 +12,8 @@
 
 # Once mescc-tools-extra is available we can install kaem at /bin/kaem
 # to make it findable in environments
+let commonBuildInputs = "${kaem}/bin:${mescc-tools}/bin:${mescc-tools-extra}/bin";
+          in
 derivationWithMeta {
   inherit version kaem-unwrapped;
   pname = "kaem";
@@ -26,7 +28,7 @@ derivationWithMeta {
       chmod 555 ''${out}/bin/kaem
     '')
   ];
-  PATH = lib.makeBinPath [ mescc-tools-extra ];
+  PATH = "${mescc-tools-extra}/bin";
 
   passthru.runCommand =
     name: env: buildCommand:
@@ -39,17 +41,12 @@ derivationWithMeta {
           "--verbose"
           "--strict"
           "--file"
-          (writeText "${name}-builder" buildCommand)
+          ./default-builder.kaem
         ];
+        cmd = buildCommand;
+        passAsFile = [ "cmd" ];
 
-        PATH = lib.makeBinPath (
-          (env.nativeBuildInputs or [ ])
-          ++ [
-            kaem
-            mescc-tools
-            mescc-tools-extra
-          ]
-        );
+        PATH = if env ? extraPath then "${env.extraPath}:${commonBuildInputs}" else commonBuildInputs;
       }
       // (removeAttrs env [ "nativeBuildInputs" ])
     );
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index b974c08af984..96dffc9b7564 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -12,7 +12,7 @@ rec {
     let
       passthru = attrs.passthru or { };
       validity = checkMeta.assertValidity { inherit meta attrs; };
-      meta = checkMeta.commonMeta { inherit validity attrs; };
+      meta = checkMeta.commonMeta { inherit validity attrs; } // { platforms = ["i686-linux" "x86_64-linux"]; };
       baseDrv = derivation (
         {
           inherit (buildPlatform) system;
diff --git a/pkgs/stdenv/linux/stage0.nix b/pkgs/stdenv/linux/stage0.nix
index 53e5605d65ef..7b48312ad43d 100644
--- a/pkgs/stdenv/linux/stage0.nix
+++ b/pkgs/stdenv/linux/stage0.nix
@@ -14,18 +14,19 @@ in
 if minbootSupported then
   let
     callPackage = lib.callPackageWith { inherit lib config; };
-    minimal-bootstrap = lib.recurseIntoAttrs (
+    checkMeta = callPackage ../generic/check-meta.nix { hostPlatform = localSystem; };
+    minboot =
       import ../../os-specific/linux/minimal-bootstrap {
         buildPlatform = localSystem;
         hostPlatform = localSystem;
-        inherit lib config;
-        fetchurl = import ../../build-support/fetchurl/boot.nix {
-          system = localSystem;
-          inherit (config) rewriteURL;
-        };
-        checkMeta = callPackage ../generic/check-meta.nix { hostPlatform = localSystem; };
+        inherit lib config checkMeta fetchurl;
       }
-    );
+    ;
+    fetchurl = import ../../build-support/fetchurl/boot.nix {
+      system = localSystem;
+      inherit (config) rewriteURL;
+    };
+    minimal-bootstrap = lib.recurseIntoAttrs minboot;
     compilerPackage =
       if localSystem.libc == "glibc" then
         minimal-bootstrap.gcc-glibc
@@ -40,6 +41,35 @@ if minbootSupported then
         minimal-bootstrap.musl-static
       else
         throw "Can't bootstrap on ${localSystem.config}";
+
+    initialPath = with minimal-bootstrap; [
+      bash-static
+      binutils-static
+      bzip2-static
+      compilerPackage
+      coreutils-static
+      diffutils-static
+      findutils-static
+      gawk-static
+      gnugrep-static
+      gnumake-static
+      gnupatch-static
+      gnused-static
+      gnutar-static
+      gzip-static
+      patchelf-static
+      xz-static
+    ];
+    initialPathLinkFarm = minimal-bootstrap.bash.runCommand "stage0-path" {
+      inherit initialPath;
+    } ''
+      mkdir -p "$out"
+      for pathComponent in $initialPath; do
+        for bin in $pathComponent/bin/*; do
+          ln -s "$bin" "$out/bin/
+        done
+      done
+    '';
   in
   assert minimal-bootstrap.bash-static.passthru.isFromMinBootstrap or false; # sanity check
   {
@@ -93,24 +123,7 @@ if minbootSupported then
       };
     };
     bash = minimal-bootstrap.bash-static;
-    initialPath = with minimal-bootstrap; [
-      bash-static
-      binutils-static
-      bzip2-static
-      compilerPackage
-      coreutils-static
-      diffutils-static
-      findutils-static
-      gawk-static
-      gnugrep-static
-      gnumake-static
-      gnupatch-static
-      gnused-static
-      gnutar-static
-      gzip-static
-      patchelf-static
-      xz-static
-    ];
+    initialPath = [ initialPathLinkFarm ];
     disallowedInFinalStdenv = lib.attrsets.catAttrs "out" (
       builtins.filter (drv: lib.attrsets.isDerivation drv) (builtins.attrValues minimal-bootstrap)
     );
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8b248ec2a95..bc0f9a25e364 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8755,7 +8755,8 @@ with pkgs;
   mdadm = mdadm4;
   minimal-bootstrap = recurseIntoAttrs (
     import ../os-specific/linux/minimal-bootstrap {
-      inherit (stdenv) buildPlatform hostPlatform;
+      buildPlatform = lib.systems.elaborate "x86_64-linux";
+      hostPlatform = lib.systems.elaborate "x86_64-linux";
       inherit lib config;
       fetchurl = import ../build-support/fetchurl/boot.nix {
         inherit (stdenv.buildPlatform) system;
