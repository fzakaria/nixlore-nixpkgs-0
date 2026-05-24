From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpc: update to 3.2.4-rc2 with aarch64-darwin support
Date: Sun, 24 May 2026 02:04:37 +0000
Message-ID: <523511.patch.1213f492fff2@nixpkgs.nixlore.dev>
In-Reply-To: <523511@nixpkgs.nixlore.dev>
References: <523511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523511/commits/1213f492fff2f5b690572385fe29a258a28b644b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Track the latest 3.2.4 release candidate while retaining the compiler library directory expected by generated binaries. Pass the Nix dynamic linker to generated tools and record Nix linker and library paths in the installed configuration.

Assisted-by: Codex (gpt-6-luna)
---
 doc/release-notes/rl-2611.section.md          |   2 +
 ...rwin-aarch64-no-fpcr-exception-traps.patch |  12 ++
 pkgs/development/compilers/fpc/default.nix    |  85 +++++++-------
 .../compilers/fpc/mark-paths.patch            | 109 ------------------
 4 files changed, 55 insertions(+), 153 deletions(-)
 create mode 100644 pkgs/development/compilers/fpc/darwin-aarch64-no-fpcr-exception-traps.patch
 delete mode 100644 pkgs/development/compilers/fpc/mark-paths.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index d1121f9f0783..b6ce4d2ac505 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -4,6 +4,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The default `fpc` package now tracks Free Pascal 3.2.4-rc2, an upstream release candidate, replacing stable version 3.2.2.
+
 - The {file}`nixexprs.tar.xz` tarball will be discontinued together with Nixpkgs
   27.05 after 2027-12-31. Migrate to the {file}`nixexprs.tar.zst` tarball
   instead.
diff --git a/pkgs/development/compilers/fpc/darwin-aarch64-no-fpcr-exception-traps.patch b/pkgs/development/compilers/fpc/darwin-aarch64-no-fpcr-exception-traps.patch
new file mode 100644
index 000000000000..cb1c91a271e3
--- /dev/null
+++ b/pkgs/development/compilers/fpc/darwin-aarch64-no-fpcr-exception-traps.patch
@@ -0,0 +1,12 @@
+--- a/rtl/aarch64/aarch64.inc
++++ b/rtl/aarch64/aarch64.inc
+@@ -131,6 +131,9 @@
+     setfpsr(getfpsr and not(fpu_exception_mask shr fpu_exception_mask_to_status_mask_shift));
+     { enable invalid operations and division by zero exceptions. }
+     setfpcr(((getfpcr and not(fpu_exception_mask)) or fpu_dze or fpu_ofe or fpu_ioe));
++{$IFDEF DARWIN}
++    setfpcr(getfpcr and not(fpu_dze or fpu_ofe or fpu_ioe));
++{$ENDIF}
+     softfloat_exception_mask:=[float_flag_underflow,float_flag_inexact,float_flag_denormal];
+     softfloat_exception_flags:=[];
+   end;
diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
index 4d7b8870b576..03ad0de7d5e0 100644
--- a/pkgs/development/compilers/fpc/default.nix
+++ b/pkgs/development/compilers/fpc/default.nix
@@ -1,35 +1,28 @@
 {
   lib,
   stdenv,
-  fetchurl,
   gawk,
-  fetchpatch,
-  undmg,
-  cpio,
-  xar,
+  fetchFromGitLab,
   libiconv,
+  callPackage,
 }:
 
 let
-  startFPC = import ./binary.nix {
-    inherit
-      stdenv
-      fetchurl
-      undmg
-      cpio
-      xar
-      lib
-      ;
-  };
+  startFPC = callPackage ./binary.nix { };
 in
 
 stdenv.mkDerivation rec {
-  version = "3.2.2";
+  version = "3.2.4-rc2";
+  # The compiler's internal library directory intentionally omits the release
+  # candidate suffix.
+  compilerVersion = "3.2.4";
   pname = "fpc";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/freepascal/fpcbuild-${version}.tar.gz";
-    sha256 = "85ef993043bb83f999e2212f1bca766eb71f6f973d362e2290475dbaaf50161f";
+  src = fetchFromGitLab {
+    owner = "freepascal.org/fpc";
+    repo = "source";
+    tag = "release_3_2_4_rc2";
+    hash = "sha256-iNTJeDTFW1iC6qR1L44CKEMRY3xa3+jg8Ij5QiKVNL4=";
   };
 
   buildInputs = [
@@ -37,48 +30,42 @@ stdenv.mkDerivation rec {
     gawk
   ];
 
-  glibc = stdenv.cc.libc.out;
-
-  # Patch paths for linux systems. Other platforms will need their own patches.
-  patches = [
-    ./mark-paths.patch # mark paths for later substitution in postPatch
-  ]
-  ++ lib.optional stdenv.hostPlatform.isAarch64 (fetchpatch {
-    # backport upstream patch for aarch64 glibc 2.34
-    url = "https://gitlab.com/freepascal.org/fpc/source/-/commit/a20a7e3497bccf3415bf47ccc55f133eb9d6d6a0.patch";
-    hash = "sha256-xKTBwuOxOwX9KCazQbBNLhMXCqkuJgIFvlXewHY63GM=";
-    stripLen = 1;
-    extraPrefix = "fpcsrc/";
-  });
+  # Darwin/AArch64: SysInitFPU enables FPCR exception traps, but AppKit
+  # executes FP ops that trap during NSWindow init. CLEAR the trap-enable
+  # bits after setting them. is equivalent to calling Math.SetExceptionMask.
+  patches = lib.optional (
+    stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin
+  ) ./darwin-aarch64-no-fpcr-exception-traps.patch;
 
   postPatch = ''
-    # substitute the markers set by the mark-paths patch
-    substituteInPlace fpcsrc/compiler/systems/t_linux.pas --subst-var-by dynlinker-prefix "${glibc}"
-    substituteInPlace fpcsrc/compiler/systems/t_linux.pas --subst-var-by syslibpath "${glibc}/lib"
-
-    substituteInPlace fpcsrc/compiler/systems/t_darwin.pas \
+    substituteInPlace compiler/systems/t_darwin.pas \
       --replace-fail "LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib',true)" "LibrarySearchPath.AddLibraryPath(sysrootpath,'$SDKROOT/usr/lib',true)"
 
     # Replace the `codesign --remove-signature` command with a custom script, since `codesign` is not available
     # in nixpkgs
     # Remove the -no_uuid strip flag which does not work on llvm-strip, only
     # Apple strip.
-    substituteInPlace fpcsrc/compiler/Makefile \
-      --replace \
+    substituteInPlace compiler/Makefile \
+      --replace-fail \
         "\$(CODESIGN) --remove-signature" \
         "${./remove-signature.sh}" \
-      --replace "ifneq (\$(CODESIGN),)" "ifeq (\$(OS_TARGET), darwin)" \
-      --replace "-no_uuid" ""
+      --replace-fail "ifneq (\$(CODESIGN),)" "ifeq (\$(OS_TARGET), darwin)" \
+      --replace-fail "-no_uuid" ""
+
   '';
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # SYSROOTPATH prevents the Makefile from hardcoding /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk
+    export SYSROOTPATH="$SDKROOT"
+
     NIX_LDFLAGS="-syslibroot $SDKROOT -L${lib.getLib libiconv}/lib"
   '';
 
   makeFlags = [
     "NOGDB=1"
     "FPC=${startFPC}/bin/fpc"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux "OPT=-FL${stdenv.cc.bintools.dynamicLinker}";
 
   installFlags = [ "INSTALL_PREFIX=\${out}" ];
 
@@ -87,12 +74,22 @@ stdenv.mkDerivation rec {
       ln -fs $i $out/bin/$(basename $i)
     done
     mkdir -p $out/lib/fpc/etc/
-    $out/lib/fpc/*/samplecfg $out/lib/fpc/${version} $out/lib/fpc/etc/
+    $out/lib/fpc/*/samplecfg $out/lib/fpc/${compilerVersion} $out/lib/fpc/etc/
 
     # Generate config files in /etc since on darwin, ppc* does not follow symlinks
     # to resolve the location of /etc
     mkdir -p $out/etc
-    $out/lib/fpc/*/samplecfg $out/lib/fpc/${version} $out/etc
+    $out/lib/fpc/*/samplecfg $out/lib/fpc/${compilerVersion} $out/etc
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Point the installed compiler to glibc in the Nix store via fpc.cfg.
+    for cfg in "$out/lib/fpc/etc/fpc.cfg" "$out/etc/fpc.cfg"; do
+      printf "%s\n" \
+        "-Fl${stdenv.cc.libc.out}/lib" \
+        "-FL${stdenv.cc.bintools.dynamicLinker}" \
+        "-FD${stdenv.cc.bintools}/bin" \
+        >> "$cfg"
+    done
   '';
 
   passthru = {
diff --git a/pkgs/development/compilers/fpc/mark-paths.patch b/pkgs/development/compilers/fpc/mark-paths.patch
deleted file mode 100644
index 145339fe41ce..000000000000
--- a/pkgs/development/compilers/fpc/mark-paths.patch
+++ /dev/null
@@ -1,109 +0,0 @@
-diff --git a/fpcsrc/compiler/systems/t_linux.pas b/fpcsrc/compiler/systems/t_linux.pas
-index a7398fb9..8e46fec0 100644
---- a/fpcsrc/compiler/systems/t_linux.pas
-+++ b/fpcsrc/compiler/systems/t_linux.pas
-@@ -135,13 +135,13 @@ begin
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib64',true);
-       { /lib64 should be the really first, so add it before everything else }
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib',true);
--      LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib64',true);
-+      LibrarySearchPath.AddLibraryPath(sysrootpath,'=@syslibpath@',true);
- {$else}
- {$ifdef powerpc64}
-       if target_info.abi<>abi_powerpc_elfv2 then
--        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib64;=/usr/lib64;=/usr/X11R6/lib64',true)
-+        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/@syslibpath@;=/usr/lib64;=/usr/X11R6/lib64',true)
-       else
--        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib64;=/usr/lib/powerpc64le-linux-gnu;=/usr/X11R6/powerpc64le-linux-gnu',true);
-+        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/@syslibpath@;=/usr/lib/powerpc64le-linux-gnu;=/usr/X11R6/powerpc64le-linux-gnu',true);
- {$else powerpc64}
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib;=/usr/lib;=/usr/X11R6/lib',true);
- {$endif powerpc64}
-@@ -165,7 +165,7 @@ begin
- {$endif i386}
- {$ifdef aarch64}
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib64',true);
--      LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib/aarch64-linux-gnu',true);
-+      LibrarySearchPath.AddLibraryPath(sysrootpath,'=@syslibpath@',true);
- {$endif aarch64}
- {$ifdef powerpc}
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib/powerpc-linux-gnu',true);
-@@ -186,53 +186,53 @@ begin
- end;
- 
- {$ifdef m68k}
--  const defdynlinker='/lib/ld.so.1';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
- {$endif m68k}
- 
- {$ifdef i386}
--  const defdynlinker='/lib/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
- {$endif}
- 
- {$ifdef x86_64}
--  const defdynlinker='/lib64/ld-linux-x86-64.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib64/ld-linux-x86-64.so.2';
- {$endif x86_64}
- 
- {$ifdef sparc}
--  const defdynlinker='/lib/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
- {$endif sparc}
- 
- {$ifdef powerpc}
--  const defdynlinker='/lib/ld.so.1';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
- {$endif powerpc}
- 
- {$ifdef powerpc64}
--  const defdynlinkerv1='/lib64/ld64.so.1';
--  const defdynlinkerv2='/lib64/ld64.so.2';
-+  const defdynlinkerv1='@dynlinker-prefix@/lib64/ld64.so.1';
-+  const defdynlinkerv2='@dynlinker-prefix@/lib64/ld64.so.2';
-   var defdynlinker: string;
- {$endif powerpc64}
- 
- {$ifdef arm}
- {$ifdef FPC_ARMHF}
--  const defdynlinker='/lib/ld-linux-armhf.so.3';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux-armhf.so.3';
- {$else FPC_ARMHF}
- {$ifdef FPC_ARMEL}
--  const defdynlinker='/lib/ld-linux.so.3';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.3';
- {$else FPC_ARMEL}
--  const defdynlinker='/lib/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
- {$endif FPC_ARMEL}
- {$endif FPC_ARMHF}
- {$endif arm}
- 
- {$ifdef aarch64}
--const defdynlinker='/lib/ld-linux-aarch64.so.1';
-+const defdynlinker='@dynlinker-prefix@/lib/ld-linux-aarch64.so.1';
- {$endif aarch64}
- 
- {$ifdef mips}
--  const defdynlinker='/lib/ld.so.1';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
- {$endif mips}
- 
- {$ifdef sparc64}
--  const defdynlinker='/lib64/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib64/ld-linux.so.2';
- {$endif sparc64}
- 
- 
-@@ -267,9 +267,9 @@ begin
-       libctype:=uclibc;
-     end
- {$ifdef i386}
--  else if FileExists(sysrootpath+'/lib/ld-linux.so.1',false) then
-+  else if FileExists(sysrootpath+'@dynlinker-prefix@/lib/ld-linux.so.1',false) then
-     begin
--      DynamicLinker:='/lib/ld-linux.so.1';
-+      DynamicLinker:='@dynlinker-prefix@/lib/ld-linux.so.1';
-       libctype:=glibc2;
-     end
- {$endif i386}
