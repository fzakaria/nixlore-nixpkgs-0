From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gdb: migrate to by-name
Date: Fri, 12 Dec 2025 13:56:22 +0000
Message-ID: <470156.patch.1ccd7953fbb0@nixpkgs.nixlore.dev>
In-Reply-To: <470156@nixpkgs.nixlore.dev>
References: <470156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470156/commits/1ccd7953fbb0759180b0f9063c8328b0de1feafa
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdb/darwin-target-match.patch |  11 +
 pkgs/by-name/gd/gdb/debug-info-from-env.patch |  17 ++
 pkgs/by-name/gd/gdb/package.nix               | 218 +++++++++++++++++
 .../tools/misc/gdb/darwin-target-match.patch  |  11 -
 .../tools/misc/gdb/debug-info-from-env.patch  |  17 --
 pkgs/development/tools/misc/gdb/default.nix   | 220 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 246 insertions(+), 252 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdb/darwin-target-match.patch
 create mode 100644 pkgs/by-name/gd/gdb/debug-info-from-env.patch
 create mode 100644 pkgs/by-name/gd/gdb/package.nix
 delete mode 100644 pkgs/development/tools/misc/gdb/darwin-target-match.patch
 delete mode 100644 pkgs/development/tools/misc/gdb/debug-info-from-env.patch
 delete mode 100644 pkgs/development/tools/misc/gdb/default.nix

diff --git a/pkgs/by-name/gd/gdb/darwin-target-match.patch b/pkgs/by-name/gd/gdb/darwin-target-match.patch
new file mode 100644
index 000000000000..978a67950569
--- /dev/null
+++ b/pkgs/by-name/gd/gdb/darwin-target-match.patch
@@ -0,0 +1,11 @@
+--- a/configure	2017-06-05 00:51:26.000000000 +0900
++++ b/configure	2018-03-06 23:12:58.000000000 +0900
+@@ -3644,7 +3644,7 @@
+     noconfigdirs="$noconfigdirs ld gprof"
+     noconfigdirs="$noconfigdirs sim target-rda"
+     ;;
+-  x86_64-*-darwin[912]*)
++  x86_64-*-darwin*)
+     noconfigdirs="$noconfigdirs ld gas gprof"
+     noconfigdirs="$noconfigdirs sim target-rda"
+     ;;
diff --git a/pkgs/by-name/gd/gdb/debug-info-from-env.patch b/pkgs/by-name/gd/gdb/debug-info-from-env.patch
new file mode 100644
index 000000000000..7a3d78da077e
--- /dev/null
+++ b/pkgs/by-name/gd/gdb/debug-info-from-env.patch
@@ -0,0 +1,17 @@
+--- a/gdb/main.c
++++ b/gdb/main.c
+@@ -708,8 +708,12 @@ captured_main_1 (struct captured_main_args *context)
+   if (gdb_sysroot.empty ())
+     gdb_sysroot = TARGET_SYSROOT_PREFIX;
+ 
+-  debug_file_directory
+-    = relocate_gdb_directory (DEBUGDIR, DEBUGDIR_RELOCATABLE);
++  const char * nix_debug = getenv ("NIX_DEBUG_INFO_DIRS");
++  if (nix_debug != NULL)
++      debug_file_directory = nix_debug;
++  else
++    debug_file_directory
++      = relocate_gdb_directory (DEBUGDIR, DEBUGDIR_RELOCATABLE);
+ 
+   gdb_datadir = relocate_gdb_directory (GDB_DATADIR,
+ 					GDB_DATADIR_RELOCATABLE);
diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
new file mode 100644
index 000000000000..531f908db504
--- /dev/null
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -0,0 +1,218 @@
+{
+  lib,
+  stdenv,
+  targetPackages,
+
+  # Build time
+  fetchurl,
+  pkg-config,
+  perl,
+  texinfo,
+  setupDebugInfoDirs,
+  buildPackages,
+
+  # Run time
+  ncurses,
+  readline,
+  gmp,
+  mpfr,
+  expat,
+  libipt,
+  zlib,
+  zstd,
+  xz,
+  dejagnu,
+  sourceHighlight,
+  libiconv,
+
+  pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin,
+  python3,
+  enableDebuginfod ? lib.meta.availableOn stdenv.hostPlatform elfutils,
+  elfutils,
+  hostCpuOnly ? false,
+  enableSim ? false,
+  safePaths ? [
+    # $debugdir:$datadir/auto-load are whitelisted by default by GDB
+    "$debugdir"
+    "$datadir/auto-load"
+    # targetPackages so we get the right libc when cross-compiling and using buildPackages.gdb
+    (lib.getLib targetPackages.stdenv.cc.cc)
+  ],
+  writeScript,
+}:
+
+let
+  basename = "gdb";
+  targetPrefix = lib.optionalString (
+    stdenv.targetPlatform != stdenv.hostPlatform
+  ) "${stdenv.targetPlatform.config}-";
+in
+
+stdenv.mkDerivation rec {
+  pname = targetPrefix + basename + lib.optionalString hostCpuOnly "-host-cpu-only";
+  version = "17.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/gdb/${basename}-${version}.tar.xz";
+    hash = "sha256-FJlvX3TJ9o9aVD/cRbyngAIH+R+SrupsLnkYIsfG2HY=";
+  };
+
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace gdb/darwin-nat.c \
+        --replace '#include "bfd/mach-o.h"' '#include "mach-o.h"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isMusl ''
+      substituteInPlace sim/erc32/erc32.c  --replace sys/fcntl.h fcntl.h
+      substituteInPlace sim/erc32/interf.c  --replace sys/fcntl.h fcntl.h
+      substituteInPlace sim/erc32/sis.c  --replace sys/fcntl.h fcntl.h
+      substituteInPlace sim/ppc/emul_unix.c --replace sys/termios.h termios.h
+    '';
+
+  patches = [
+    ./debug-info-from-env.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./darwin-target-match.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    texinfo
+    perl
+    setupDebugInfoDirs
+  ];
+
+  buildInputs = [
+    ncurses
+    readline
+    gmp
+    mpfr
+    expat
+    libipt
+    zlib
+    zstd
+    xz
+    sourceHighlight
+  ]
+  ++ lib.optional pythonSupport python3
+  ++ lib.optional doCheck dejagnu
+  ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; })
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
+
+  propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  enableParallelBuilding = true;
+
+  # darwin build fails with format hardening since v7.12
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "format" ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
+
+  # Workaround for Apple Silicon, configurePlatforms must be disabled
+  configurePlatforms =
+    lib.optionals (!(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64))
+      [
+        "build"
+        "host"
+        "target"
+      ];
+
+  preConfigure = ''
+    # remove precompiled docs, required for man gdbinit to mention /etc/gdb/gdbinit
+    rm gdb/doc/*.info*
+    rm gdb/doc/*.5
+    rm gdb/doc/*.1
+    # fix doc build https://sourceware.org/bugzilla/show_bug.cgi?id=27808
+    rm gdb/doc/GDBvn.texi
+
+    # GDB have to be built out of tree.
+    mkdir _build
+    cd _build
+  '';
+  configureScript = "../configure";
+
+  configureFlags = [
+    # Set the program prefix to the current targetPrefix.
+    # This ensures that the prefix always conforms to
+    # nixpkgs' expectations instead of relying on the build
+    # system which only receives `config` which is merely a
+    # subset of the platform description.
+    "--program-prefix=${targetPrefix}"
+
+    "--disable-werror"
+  ]
+  ++ lib.optional (!hostCpuOnly) "--enable-targets=all"
+  ++ [
+    "--enable-64-bit-bfd"
+    "--disable-install-libbfd"
+    "--disable-shared"
+    "--enable-static"
+    "--with-system-zlib"
+    "--with-system-readline"
+
+    "--with-system-gdbinit=/etc/gdb/gdbinit"
+    "--with-system-gdbinit-dir=/etc/gdb/gdbinit.d"
+
+    "--with-gmp=${gmp.dev}"
+    "--with-mpfr=${mpfr.dev}"
+    "--with-expat"
+    "--with-libexpat-prefix=${expat.dev}"
+    "--with-auto-load-safe-path=${builtins.concatStringsSep ":" safePaths}"
+  ]
+  ++ lib.optional (!pythonSupport) "--without-python"
+  ++ lib.optional stdenv.hostPlatform.isMusl "--disable-nls"
+  ++ lib.optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"
+  ++ lib.optional enableDebuginfod "--with-debuginfod=yes"
+  ++ lib.optional (!enableSim) "--disable-sim"
+  # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
+  ++ lib.optional (
+    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
+  ) "--target=x86_64-apple-darwin";
+
+  postInstall = ''
+    # Remove Info files already provided by Binutils and other packages.
+    rm -v $out/share/info/bfd.info
+  '';
+
+  # TODO: Investigate & fix the test failures.
+  doCheck = false;
+
+  passthru = {
+    updateScript = writeScript "update-gdb" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+      set -eu -o pipefail
+
+      # Expect the text in format of '<h3>GDB version 12.1</h3>'
+      new_version="$(curl -s https://www.sourceware.org/gdb/ |
+          pcregrep -o1 '<h3>GDB version ([0-9.]+)</h3>')"
+      update-source-version ${pname} "$new_version"
+    '';
+  };
+
+  meta = {
+    mainProgram = "gdb";
+
+    description = "GNU Project debugger";
+
+    longDescription = ''
+      GDB, the GNU Project debugger, allows you to see what is going
+      on `inside' another program while it executes -- or what another
+      program was doing at the moment it crashed.
+    '';
+
+    homepage = "https://www.gnu.org/software/gdb/";
+
+    license = lib.licenses.gpl3Plus;
+
+    platforms = with lib.platforms; linux ++ cygwin ++ freebsd ++ darwin;
+    maintainers = with lib.maintainers; [
+      pierron
+      globin
+    ];
+  };
+}
diff --git a/pkgs/development/tools/misc/gdb/darwin-target-match.patch b/pkgs/development/tools/misc/gdb/darwin-target-match.patch
deleted file mode 100644
index 978a67950569..000000000000
--- a/pkgs/development/tools/misc/gdb/darwin-target-match.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/configure	2017-06-05 00:51:26.000000000 +0900
-+++ b/configure	2018-03-06 23:12:58.000000000 +0900
-@@ -3644,7 +3644,7 @@
-     noconfigdirs="$noconfigdirs ld gprof"
-     noconfigdirs="$noconfigdirs sim target-rda"
-     ;;
--  x86_64-*-darwin[912]*)
-+  x86_64-*-darwin*)
-     noconfigdirs="$noconfigdirs ld gas gprof"
-     noconfigdirs="$noconfigdirs sim target-rda"
-     ;;
diff --git a/pkgs/development/tools/misc/gdb/debug-info-from-env.patch b/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
deleted file mode 100644
index 7a3d78da077e..000000000000
--- a/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/gdb/main.c
-+++ b/gdb/main.c
-@@ -708,8 +708,12 @@ captured_main_1 (struct captured_main_args *context)
-   if (gdb_sysroot.empty ())
-     gdb_sysroot = TARGET_SYSROOT_PREFIX;
- 
--  debug_file_directory
--    = relocate_gdb_directory (DEBUGDIR, DEBUGDIR_RELOCATABLE);
-+  const char * nix_debug = getenv ("NIX_DEBUG_INFO_DIRS");
-+  if (nix_debug != NULL)
-+      debug_file_directory = nix_debug;
-+  else
-+    debug_file_directory
-+      = relocate_gdb_directory (DEBUGDIR, DEBUGDIR_RELOCATABLE);
- 
-   gdb_datadir = relocate_gdb_directory (GDB_DATADIR,
- 					GDB_DATADIR_RELOCATABLE);
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
deleted file mode 100644
index 82d33bfbc4ce..000000000000
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ /dev/null
@@ -1,220 +0,0 @@
-{
-  lib,
-  stdenv,
-  targetPackages,
-
-  # Build time
-  fetchurl,
-  pkg-config,
-  perl,
-  texinfo,
-  setupDebugInfoDirs,
-  buildPackages,
-
-  # Run time
-  ncurses,
-  readline,
-  gmp,
-  mpfr,
-  expat,
-  libipt,
-  zlib,
-  zstd,
-  xz,
-  dejagnu,
-  sourceHighlight,
-  libiconv,
-
-  pythonSupport ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isCygwin,
-  python3,
-  enableDebuginfod ? lib.meta.availableOn stdenv.hostPlatform elfutils,
-  elfutils,
-  guile ? null,
-  hostCpuOnly ? false,
-  enableSim ? false,
-  safePaths ? [
-    # $debugdir:$datadir/auto-load are whitelisted by default by GDB
-    "$debugdir"
-    "$datadir/auto-load"
-    # targetPackages so we get the right libc when cross-compiling and using buildPackages.gdb
-    (lib.getLib targetPackages.stdenv.cc.cc)
-  ],
-  writeScript,
-}:
-
-let
-  basename = "gdb";
-  targetPrefix = lib.optionalString (
-    stdenv.targetPlatform != stdenv.hostPlatform
-  ) "${stdenv.targetPlatform.config}-";
-in
-
-stdenv.mkDerivation rec {
-  pname = targetPrefix + basename + lib.optionalString hostCpuOnly "-host-cpu-only";
-  version = "17.1";
-
-  src = fetchurl {
-    url = "mirror://gnu/gdb/${basename}-${version}.tar.xz";
-    hash = "sha256-FJlvX3TJ9o9aVD/cRbyngAIH+R+SrupsLnkYIsfG2HY=";
-  };
-
-  postPatch =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace gdb/darwin-nat.c \
-        --replace '#include "bfd/mach-o.h"' '#include "mach-o.h"'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isMusl ''
-      substituteInPlace sim/erc32/erc32.c  --replace sys/fcntl.h fcntl.h
-      substituteInPlace sim/erc32/interf.c  --replace sys/fcntl.h fcntl.h
-      substituteInPlace sim/erc32/sis.c  --replace sys/fcntl.h fcntl.h
-      substituteInPlace sim/ppc/emul_unix.c --replace sys/termios.h termios.h
-    '';
-
-  patches = [
-    ./debug-info-from-env.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./darwin-target-match.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    texinfo
-    perl
-    setupDebugInfoDirs
-  ];
-
-  buildInputs = [
-    ncurses
-    readline
-    gmp
-    mpfr
-    expat
-    libipt
-    zlib
-    zstd
-    xz
-    guile
-    sourceHighlight
-  ]
-  ++ lib.optional pythonSupport python3
-  ++ lib.optional doCheck dejagnu
-  ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; })
-  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
-
-  propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  enableParallelBuilding = true;
-
-  # darwin build fails with format hardening since v7.12
-  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "format" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
-
-  # Workaround for Apple Silicon, configurePlatforms must be disabled
-  configurePlatforms =
-    lib.optionals (!(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64))
-      [
-        "build"
-        "host"
-        "target"
-      ];
-
-  preConfigure = ''
-    # remove precompiled docs, required for man gdbinit to mention /etc/gdb/gdbinit
-    rm gdb/doc/*.info*
-    rm gdb/doc/*.5
-    rm gdb/doc/*.1
-    # fix doc build https://sourceware.org/bugzilla/show_bug.cgi?id=27808
-    rm gdb/doc/GDBvn.texi
-
-    # GDB have to be built out of tree.
-    mkdir _build
-    cd _build
-  '';
-  configureScript = "../configure";
-
-  configureFlags = [
-    # Set the program prefix to the current targetPrefix.
-    # This ensures that the prefix always conforms to
-    # nixpkgs' expectations instead of relying on the build
-    # system which only receives `config` which is merely a
-    # subset of the platform description.
-    "--program-prefix=${targetPrefix}"
-
-    "--disable-werror"
-  ]
-  ++ lib.optional (!hostCpuOnly) "--enable-targets=all"
-  ++ [
-    "--enable-64-bit-bfd"
-    "--disable-install-libbfd"
-    "--disable-shared"
-    "--enable-static"
-    "--with-system-zlib"
-    "--with-system-readline"
-
-    "--with-system-gdbinit=/etc/gdb/gdbinit"
-    "--with-system-gdbinit-dir=/etc/gdb/gdbinit.d"
-
-    "--with-gmp=${gmp.dev}"
-    "--with-mpfr=${mpfr.dev}"
-    "--with-expat"
-    "--with-libexpat-prefix=${expat.dev}"
-    "--with-auto-load-safe-path=${builtins.concatStringsSep ":" safePaths}"
-  ]
-  ++ lib.optional (!pythonSupport) "--without-python"
-  ++ lib.optional stdenv.hostPlatform.isMusl "--disable-nls"
-  ++ lib.optional stdenv.hostPlatform.isStatic "--disable-inprocess-agent"
-  ++ lib.optional enableDebuginfod "--with-debuginfod=yes"
-  ++ lib.optional (!enableSim) "--disable-sim"
-  # Workaround for Apple Silicon, "--target" must be "faked", see eg: https://github.com/Homebrew/homebrew-core/pull/209753
-  ++ lib.optional (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
-  ) "--target=x86_64-apple-darwin";
-
-  postInstall = ''
-    # Remove Info files already provided by Binutils and other packages.
-    rm -v $out/share/info/bfd.info
-  '';
-
-  # TODO: Investigate & fix the test failures.
-  doCheck = false;
-
-  passthru = {
-    updateScript = writeScript "update-gdb" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-      set -eu -o pipefail
-
-      # Expect the text in format of '<h3>GDB version 12.1</h3>'
-      new_version="$(curl -s https://www.sourceware.org/gdb/ |
-          pcregrep -o1 '<h3>GDB version ([0-9.]+)</h3>')"
-      update-source-version ${pname} "$new_version"
-    '';
-  };
-
-  meta = {
-    mainProgram = "gdb";
-
-    description = "GNU Project debugger";
-
-    longDescription = ''
-      GDB, the GNU Project debugger, allows you to see what is going
-      on `inside' another program while it executes -- or what another
-      program was doing at the moment it crashed.
-    '';
-
-    homepage = "https://www.gnu.org/software/gdb/";
-
-    license = lib.licenses.gpl3Plus;
-
-    platforms = with lib.platforms; linux ++ cygwin ++ freebsd ++ darwin;
-    maintainers = with lib.maintainers; [
-      pierron
-      globin
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b4a03b9e304..6bcae123e1a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6539,10 +6539,6 @@ with pkgs;
     enablePythonApi = false;
   };
 
-  gdb = callPackage ../development/tools/misc/gdb {
-    guile = null;
-  };
-
   gdbHostCpuOnly = gdb.override { hostCpuOnly = true; };
 
   valgrind-light = (valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
