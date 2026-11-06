From: "Sean Whitton" <spwhitton@spwhitton.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Fri, 06 Nov 2026 17:34:55 +0000
Message-ID: <584104.patch.8e11ca7cca10@nixpkgs.nixlore.dev>
In-Reply-To: <584104@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104/commits/8e11ca7cca109a16a295d7e55c7049696c0b7fbd
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of the box the embedded driver fails with "ld: cannot find crti.o" /
"error invoking gcc driver".  Clients have had to work around this
individually by passing a list of -B options through
gcc_jit_context_add_driver_option; see the native-comp-driver-options patch
that make-emacs.nix applies to Emacs's comp.el.

Bake the locations into libgccjit instead, using GCC's own configure options:

* --with-as / --with-ld point at the bintools wrapper.  The driver consults
  DEFAULT_ASSEMBLER / DEFAULT_LINKER before searching any prefix
  (find_a_program in gcc/gcc.cc), and collect2 does the same for
  DEFAULT_LINKER.  The cross branch of configure-flags.nix already uses
  --with-as this way.

* --with-specs=-B... adds -B options to the driver's built-in self specs,
  which is how it finds libc's crt*.o and libc.so.  -B options a client passes
  itself are processed first and take precedence.

The self specs also have to name libgccjit's own lib/gcc, lib and libexec/gcc
directories, which the driver would normally find by itself.  It locates its
installation by relocating the configured prefix relative to argv[0], and the
embedded copy runs with argv[0] set to GCC_DRIVER_NAME, a bare program name
that is not on PATH.  libiberty's make_relative_prefix turns that into
"../lib/gcc/", relative to the process's working directory:

  $ gcc -print-search-dirs | head -1
  install: /nix/store/...-libgccjit-16.2.0/lib/gcc/x86_64-unknown-linux-gnu/16.2.0/
  $ (exec -a x86_64-unknown-linux-gnu-gcc-16.2.0 gcc -print-search-dirs) | head -1
  install: ../lib/gcc/x86_64-unknown-linux-gnu/16.2.0/

On an FHS system the /lib and /usr/lib fallbacks hide this.  It is why the
Emacs workaround also lists -B<libgccjit>/lib/gcc and -B<libgccjit>/lib.

libgcc.nix used to delete libgcc_s from non-langC builds as unused; keep it
for langJit, since it is now what -lgcc_s resolves to and it matches the
compiler that generated the code.

The bintools are passed in explicitly as a new argument, jitBintools, rather
than taken from the gcc derivation's own `binutils` or
`targetPackages.stdenv.cc.bintools`.  libgccjit is gcc.cc.override, and the
arguments gcc.cc was called with belong to the bootstrap stage that built it:
evaluating them gives binutils-patchelfed-ld-wrapper and xgcc, which must not
end up in the closure of every libgccjit user.  stdenv.cc.libc, by contrast,
is the final libc, because the dynamic linker path gcc bakes in comes from it.

This adds the bintools wrapper and binutils to libgccjit's runtime closure.
Emacs already carried them for the same reason.

Darwin additionally needs the SDK's libSystem and has not been tested.

Assisted-by: Anthropic Claude Opus 5.5
---
 .../compilers/gcc/common/configure-flags.nix  | 36 +++++++++++++++++++
 .../compilers/gcc/common/libgcc.nix           |  9 +++--
 pkgs/development/compilers/gcc/default.nix    |  6 ++++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 49 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 4123b9b7e6d3..e9aa8c4a95f7 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -33,6 +33,7 @@
   langObjC,
   langObjCpp,
   langJit,
+  jitBintools ? null,
   langRust ? false,
   hostIsTarget,
   disableBootstrap ? (!hostIsTarget),
@@ -128,6 +129,40 @@ let
         ++ lib.optional (targetPlatform.libc == "avrlibc") "--with-avrlibc"
     );
 
+  # Do the equivalent for libgccjit of what cc-wrapper does for gcc and what
+  # bintools-wrapper does for ld.  Invoking libgccjit doesn't mean starting an
+  # executable so we can't do it with a shell script.  Without this, every
+  # user of libgccjit would just have to pass in identical -B options
+  # themselves through gcc_jit_context_add_driver_option (cf. the
+  # native-comp-driver-options patch in pkgs/applications/editors/emacs).
+  #
+  # The driver also fails to find this derivation's own directories.
+  # It locates its installation by relocating the configured prefix relative
+  # to argv[0], and the embedded copy is run with argv[0] set to
+  # GCC_DRIVER_NAME, a bare program name that is not on PATH; libiberty's
+  # make_relative_prefix then yields "../lib/gcc/", relative to whatever the
+  # process's working directory is (compare -print-search-dirs between `gcc`
+  # and `exec -a x86_64-unknown-linux-gnu-gcc-N.N.N gcc`).  On an FHS system
+  # the /lib and /usr/lib fallbacks hide this; here they are gone.
+  # So list lib/gcc (crt*.o, libgcc.a), lib (libgcc_s; see libgcc.nix for
+  # why it is kept for langJit) and libexec/gcc (collect2) as well.
+  embedJitDriverPaths =
+    langJit && jitBintools != null && hostIsTarget && !withoutTargetLibc && !targetPlatform.isDarwin;
+  jitDriverFlags = [
+    "--with-as=${jitBintools}/bin/${targetPrefix}as"
+    "--with-ld=${jitBintools}/bin/${targetPrefix}ld"
+    # Added to the driver's self specs, so processed like -B options given
+    # on every command line.
+    "--with-specs=${
+      lib.concatMapStringsSep " " (dir: "-B${dir}") [
+        "${placeholder "out"}/lib/gcc"
+        "${placeholder "out"}/lib"
+        "${placeholder "out"}/libexec/gcc"
+        "${lib.getLib stdenv.cc.libc}/lib"
+      ]
+    }"
+  ];
+
   configureFlags =
     # Basic dependencies
     [
@@ -283,6 +318,7 @@ let
     ++ lib.optionals langJit [
       "--enable-host-shared"
     ]
+    ++ lib.optionals embedJitDriverPaths jitDriverFlags
     ++ lib.optionals targetPlatform.isAlpha [
       # Workaround build failures like:
       #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index d937775d54f0..576c00e91f2b 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -84,11 +84,14 @@ lib.pipe drv
               # in bash instead of nix (we should fix that).
               preFixupPhases =
                 (previousAttrs.preFixupPhases or [ ])
-                ++ lib.optionals ((!langC) || enableLibGccOutput) [ "preFixupLibGccPhase" ];
+                ++ lib.optionals ((!langC && !langJit) || enableLibGccOutput) [ "preFixupLibGccPhase" ];
               preFixupLibGccPhase =
                 # delete extra/unused builds of libgcc_s in non-langC builds
-                # (i.e. libgccjit, gnat, etc) to avoid potential confusion
-                lib.optionalString (!langC) ''
+                # (gnat, etc) to avoid potential confusion.  libgccjit is the
+                # exception: its embedded driver links the code it compiles
+                # against the libgcc_s in its own lib directory (see
+                # jitDriverFlags in configure-flags.nix), so keep it.
+                lib.optionalString (!langC && !langJit) ''
                   rm -f $out/lib/libgcc_s.so*
                 ''
 
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 60eea4f51325..6a365605ce6e 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -15,6 +15,11 @@
   reproducibleBuild ? true,
   profiledCompiler ? false,
   langJit ? false,
+  # The bintools libgccjit's embedded driver runs at run time.  Must be
+  # passed explicitly: the stdenv that builds gcc, and hence this
+  # function's other arguments, belong to the bootstrap stage before the
+  # final one.  See jitDriverFlags in common/configure-flags.nix.
+  jitBintools ? null,
   langRust ? false,
   cargo,
   staticCompiler ? false,
@@ -158,6 +163,7 @@ let
       langFortran
       langGo
       langJit
+      jitBintools
       langObjC
       langObjCpp
       langRust
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81066d455914..465fd0d51af2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3185,6 +3185,7 @@ with pkgs;
     profiledCompiler = false;
     langJit = true;
     enableLTO = false;
+    jitBintools = binutils;
   };
 
   gnat = pkgs."gnat${toString default-gcc-version}"; # When changing this, update also gnatPackages
