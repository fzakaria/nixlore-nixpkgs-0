From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gccNGPackages: apply the monolithic set's patches
Date: Fri, 28 Aug 2026 05:33:19 +0000
Message-ID: <557254.patch.3597baf22b21@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254/commits/3597baf22b210dbecfe11dd58ded45510a5b071a
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of `gcc/patches/default.nix` was applied here. Take them, with the same
conditions the monolithic set uses:

- `no-sys-dirs`, with its RISC-V companion, keeping `/usr/local/include`,
  `/lib` and `/usr/lib` off the search paths. GCC drops those itself for a
  cross compiler with no sysroot, which is most of what this set builds, so
  the gap only shows up natively -- but it does: a `gcc` built without this
  reports `/lib/` and `/usr/lib/` in `-print-search-dirs`.
- `mangle-NIX_STORE-in-__FILE__`, keeping store hashes out of `__FILE__` and
  so `-dev` outputs out of runtime closures. `cc-wrapper` sets
  `useMacroPrefixMap = !isGNU` and this set's compiler is `isGNU`, so the
  wrapper deliberately leaves this to the compiler and nothing was doing it.
- `ppc-musl`, unconditional there and here. `no-sys-dirs` does not subsume
  it: `rs6000/sysv4.h` builds its own `INCLUDE_DEFAULTS` for musl and tests
  `LOCAL_INCLUDE_DIR` before the `#undef` in `cppdefault.cc` is reached.
- `gfortran-driving`, on `langFortran`. Keeps `-l` and its argument together
  in the `Driving:` line, which is what libtool parses out of `gfortran -v`.
- `c++tools-dont-check-enable-default-pie`, below 16. `--enable-default-pie`
  is a target option but `c++tools` is built for the host and should follow
  `--enable-host-pie`; we pass the former and do build `c++tools`. 16 dropped
  the check upstream.
- the two Cygwin patches, on `isCygwin`. Cygwin's `abort` arrives through
  `windows.h` and collides with the `tsystem.h` macro on the `inhibit_libc`
  path, which this set's bootstrap goes through by design; and `unix` should
  be defined with `builtin_define_std`.

Three go to `libgcc` rather than `gcc`: `cfi_startproc-reorder-label`, which
moves a directive in the aarch64 LSE helpers that clang 18 and later refuse
to assemble; and the two small Darwin ones, where `darwin-detection` is
paired by version -- 14's variant for 16, 15's for 15 -- so it goes through
`getVersionFile` rather than being picked once.

Iain Sandoe's branch is the one that could not simply be copied: it spans the
monorepo, so each package takes the files it builds, the way
`system-libbacktrace.patch` is already split here. `gcc` gets `gcc/`,
`fixincludes/` and the top-level `configure`; `libgcc` gets `libgcc/`;
`libsanitizer` gets its one `configure.tgt` case. That is 69 of the 72 files;
the rest are `libitm` and `libgcobol`, which this set does not package. From
Homebrew rather than GitHub's compare API, as the monolithic set does. The 16
diff is against 16.1.0 and applies to 16.2.0 unchanged.

Two of our own patches are held back on Darwin, because his branch already
carries the same change and they no longer apply on top of it:

- `cfi_startproc-reorder-label`, which the monolithic set also excludes.
  `STARTFN` is replaced by an `ENTRY` macro that already writes the label
  ahead of `.cfi_startproc`, so there is nothing left to reorder.
- `fix-collect2-paths`, which is not excluded there because the monolithic
  set does not have it. His `collect2.cc` has `is_cross_compiler`, the extra
  `post_ld_pass` argument and the unguarded `target_machine` already; all
  ours would add is deleting the loop his version leaves behind.

Copied rather than shared with `../patches`, so that this set does not reach
into the monolithic one's directory.

Not taken: `libssp-noshared-musl32`, which assumes the libc ships
`libssp_nonshared.a` while this set builds its own `libssp`.

No Darwin builds tested yet, as I don't have one.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../gcc/ng/15/libgcc/darwin-detection.patch   | 12 +++
 .../gcc/ng/16/libgcc/darwin-detection.patch   | 12 +++
 pkgs/development/compilers/gcc/ng/README.md   | 41 +++++---
 ...+tools-dont-check-enable-default-pie.patch | 80 +++++++++++++++
 .../compilers/gcc/ng/common/gcc/default.nix   | 89 ++++++++++++++++-
 .../gcc/ng/common/gcc/gfortran-driving.patch  | 20 ++++
 .../gcc/mangle-NIX_STORE-in-__FILE__.patch    | 97 +++++++++++++++++++
 .../gcc/ng/common/gcc/no-sys-dirs-riscv.patch | 13 +++
 .../gcc/ng/common/gcc/no-sys-dirs.patch       | 26 +++++
 .../gcc/ng/common/gcc/ppc-musl.patch          | 18 ++++
 .../libgcc/cfi_startproc-reorder-label.diff   | 16 +++
 .../common/libgcc/darwin-fix-reexport.patch   | 11 +++
 .../gcc/ng/common/libgcc/default.nix          | 37 ++++++-
 .../gcc/ng/common/libsanitizer/default.nix    | 25 +++++
 .../compilers/gcc/ng/common/patches.nix       | 13 +++
 15 files changed, 494 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/ng/15/libgcc/darwin-detection.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/16/libgcc/darwin-detection.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/gcc/c++tools-dont-check-enable-default-pie.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/gcc/gfortran-driving.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/gcc/mangle-NIX_STORE-in-__FILE__.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs-riscv.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/gcc/ppc-musl.patch
 create mode 100644 pkgs/development/compilers/gcc/ng/common/libgcc/cfi_startproc-reorder-label.diff
 create mode 100644 pkgs/development/compilers/gcc/ng/common/libgcc/darwin-fix-reexport.patch

diff --git a/pkgs/development/compilers/gcc/ng/15/libgcc/darwin-detection.patch b/pkgs/development/compilers/gcc/ng/15/libgcc/darwin-detection.patch
new file mode 100644
index 000000000000..20965f54be2b
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/15/libgcc/darwin-detection.patch
@@ -0,0 +1,12 @@
+--- a/libgcc/config.host
++++ b/libgcc/config.host
+@@ -236,7 +236,7 @@
+   esac
+   tmake_file="$tmake_file t-slibgcc-darwin"
+   case ${host} in
+-    *-*-darwin2*)
+-      tmake_file="t-darwin-min-11 $tmake_file"
++    *-*-darwin2* | *-*-darwin)
++      tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
+       ;;
+     *-*-darwin1[89]*)
diff --git a/pkgs/development/compilers/gcc/ng/16/libgcc/darwin-detection.patch b/pkgs/development/compilers/gcc/ng/16/libgcc/darwin-detection.patch
new file mode 100644
index 000000000000..772654cfd971
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/16/libgcc/darwin-detection.patch
@@ -0,0 +1,12 @@
+--- a/libgcc/config.host
++++ b/libgcc/config.host
+@@ -239,7 +239,7 @@ case ${host} in
+     x86_64-*-darwin2[0-2]*)
+       tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
+       ;;
+-    *-*-darwin2*)
+-      tmake_file="t-darwin-min-11 $tmake_file"
++    *-*-darwin2* | *-*-darwin)
++      tmake_file="t-darwin-min-11 t-darwin-libgccs1 $tmake_file"
+       ;;
+     *-*-darwin1[89]*)
diff --git a/pkgs/development/compilers/gcc/ng/README.md b/pkgs/development/compilers/gcc/ng/README.md
index d707a98bc582..88d66b8acecb 100644
--- a/pkgs/development/compilers/gcc/ng/README.md
+++ b/pkgs/development/compilers/gcc/ng/README.md
@@ -1,5 +1,7 @@
 # GCC Next-Generation
 
+> This read-me assisted by: Claude Code (Claude Opus 5)
+
 Experimental split GCC package set, based on the LLVM package set design.
 
 The monolithic `gcc` derivation builds the compiler and every runtime library in one go, so a change to the target libc rebuilds the compiler too.
@@ -65,22 +67,37 @@ Nothing selects GGN NG yet by default.
 The plan is for very exotic package sets to switch to this first.
 The main tier-1 native Linux package sets cached on `cache.nixos.org` will come later.
 
+### Patches
+
+Several of these are conditional on the target platform, following the monolithic set.
+General Nixpkgs policy is to apply patches unconditionally where possible, and we probably should too.
+But out of an abundance of caution we're matching the monolithic GCC for now.
+
+TODO: apply them whatever the target.
+The ones that are gated touch files no other target compiles -- `gcc/config/i386/cygwin.h`, `libgcc/config.host` -- so it should just work.
+
+`libssp-noshared-musl32.patch` is the exception either way: it rewrites `LINK_SSP_SPEC` in `gcc/gcc.cc`, which every target compiles, so it cannot become unconditional without changing what every other target links.
+
 ### Patches the monolithic set has and this one does not
 
-None of `../patches/default.nix` is applied here.
-Some of it this set does not need, some of it is a real gap; the ones that have been looked at:
+Most of `../patches/default.nix` is not applied here.
+Some of it this set does not need; three were real gaps and have since been copied in.
+The ones that have been looked at:
 
-| patch | verdict | why |
+| patch | status | why |
 |---|---|---|
-| `gcc-12-no-sys-dirs.patch`, `13/no-sys-dirs-riscv.patch` | needed | Needed for a native build, not a cross one. `cppdefault.cc` drops `LOCAL_INCLUDE_DIR` and `NATIVE_SYSTEM_HEADER_DIR` by itself when `CROSS_DIRECTORY_STRUCTURE` is defined and no sysroot is, and `/lib/` and `/usr/lib/` reach `startfile_prefixes` only under `*cross_compile == '0' \|\| target_system_root`. We pass no sysroot, so a cross compiler is already clean and a native one searches all four. |
-| `13/mangle-NIX_STORE-in-__FILE__.patch` | needed | `cc-wrapper` sets `useMacroPrefixMap = !isGNU`, and this set's `gcc` is `isGNU`, so nothing else keeps store paths out of `__FILE__`. |
-| `cfi_startproc-reorder-label-14-1.diff` | needed, in `libgcc` | Needed on aarch64, and belongs to `libgcc` rather than `gcc`: it patches `libgcc/config/aarch64/lse.S`, whose output clang 18 and later refuse to assemble. |
+| `gcc-12-no-sys-dirs.patch`, `13/no-sys-dirs-riscv.patch` | applied | Needed for a native build, not a cross one. `cppdefault.cc` drops `LOCAL_INCLUDE_DIR` and `NATIVE_SYSTEM_HEADER_DIR` by itself when `CROSS_DIRECTORY_STRUCTURE` is defined and no sysroot is, and `/lib/` and `/usr/lib/` reach `startfile_prefixes` only under `*cross_compile == '0' \|\| target_system_root`. We pass no sysroot, so a cross compiler is already clean and a native one searches all four. |
+| `13/mangle-NIX_STORE-in-__FILE__.patch` | applied | `cc-wrapper` sets `useMacroPrefixMap = !isGNU`, and this set's `gcc` is `isGNU`, so nothing else keeps store paths out of `__FILE__`. |
+| `cfi_startproc-reorder-label-14-1.diff` | applied, in `libgcc`, off Darwin | Needed on aarch64, and belongs to `libgcc` rather than `gcc`: it patches `libgcc/config/aarch64/lse.S`, whose output clang 18 and later refuse to assemble. Held back on Darwin, where the `iains` branch replaces `STARTFN` with an `ENTRY` macro that already writes the label ahead of `.cfi_startproc`. |
 | `libstdc-fix-compilation-in-freestanding-win32.patch` | believed unnecessary | Only takes effect under `!_GLIBCXX_HOSTED`, and `libstdcxx` is built against a real libc here. The monolithic set needs it because its `withoutTargetLibc` stage builds a freestanding libstdc++. |
-| the Darwin set (`iains` and Homebrew) | needed | Darwin is in scope; it is just not tested yet. Two of the three are `libgcc` patches rather than `gcc` ones, as `cfi_startproc` was: `libgcc-darwin-fix-reexport` (`libgcc/config/t-slibgcc-darwin`) and `libgcc-darwin-detection` (`libgcc/config.host`). Only the large `gcc-16-darwin-aarch64-support` diff belongs to `gcc`. |
-| `c++tools-dont-check-enable-default-pie.patch` | needed | `--enable-default-pie` is about the target, but `c++tools` is built for the host, so it should follow `--enable-host-pie` instead. We pass `--enable-default-pie` and we do build `c++tools` -- there is a `g++-mapper-server` in the output -- so the mis-scoped flag applies here too. Upstream only in 14 and 15, and 15 is the default here, so this does not go away soon. |
-| `ppc-musl.patch` | needed | Needed on powerpc+musl, and `no-sys-dirs` does not subsume it: that one `#undef`s `LOCAL_INCLUDE_DIR` in `cppdefault.cc`, but `rs6000/sysv4.h` tests the macro earlier, where it builds `INCLUDE_DEFAULTS_MUSL_LOCAL`, so `/usr/local/include` survives there. |
-| `gcc-12-gfortran-driving.patch` | needed | Needed wherever libtool parses `gfortran -v`, which `libgfortran` does. Gate it on `langFortran` as the monolithic set does. |
-| the two Cygwin patches | needed, but elsewhere | Neither is upstream in 15 or 16. They belong with whatever enables Cygwin here rather than with this set's own bootstrap. |
+| the Darwin set (`iains` and Homebrew) | applied | Darwin is in scope; it is just not tested yet. Two of the three are `libgcc` patches rather than `gcc` ones, as `cfi_startproc` was: `libgcc-darwin-fix-reexport` (`libgcc/config/t-slibgcc-darwin`) and `libgcc-darwin-detection` (`libgcc/config.host`). The third, `gcc-16-darwin-aarch64-support`, spans the monorepo, so each package takes the files it builds -- `gcc`, `libgcc` and `libsanitizer` -- as `system-libbacktrace.patch` already is. `libitm` and `libgcobol` are not packaged here, so their three files are dropped. It also supersedes two of our own patches, which are held back on Darwin: `cfi_startproc-reorder-label` and `fix-collect2-paths`. |
+| `c++tools-dont-check-enable-default-pie.patch` | applied, below 16 | `--enable-default-pie` is about the target, but `c++tools` is built for the host, so it should follow `--enable-host-pie` instead. We pass `--enable-default-pie` and we do build `c++tools` -- there is a `g++-mapper-server` in the output -- so the mis-scoped flag applies here too. Upstream only in 14 and 15, and 15 is the default here, so this does not go away soon. |
+| `ppc-musl.patch` | applied | Needed on powerpc+musl, and `no-sys-dirs` does not subsume it: that one `#undef`s `LOCAL_INCLUDE_DIR` in `cppdefault.cc`, but `rs6000/sysv4.h` tests the macro earlier, where it builds `INCLUDE_DEFAULTS_MUSL_LOCAL`, so `/usr/local/include` survives there. |
+| `gcc-12-gfortran-driving.patch` | applied, on `langFortran` | Needed wherever libtool parses `gfortran -v`, which `libgfortran` does. Gate it on `langFortran` as the monolithic set does. |
+| the two Cygwin patches | applied, on `isCygwin` | Neither is upstream in 15 or 16. They belong with whatever enables Cygwin here rather than with this set's own bootstrap. |
 | `libssp-noshared-musl32.patch` | undecided | Makes `LINK_SSP_SPEC` link `-lssp_nonshared` unconditionally, which is an Alpine assumption about what the libc ships, and this set builds its own `libssp`. Worth settling against a real musl x86_32 target rather than on paper. |
 
-All four apply cleanly to 15.3.0 and 16.2.0; none is applied here yet.
+Everything the monolithic set has is now applied here, bar `libssp-noshared-musl32.patch`, which is undecided for the reason above.
+
+None of the Darwin ones is tested: there is no Darwin machine here.
+What is checked is that each component's list applies in order, with `patch(1)`, on a pristine tree, and that nothing off Darwin changes.
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/c++tools-dont-check-enable-default-pie.patch b/pkgs/development/compilers/gcc/ng/common/gcc/c++tools-dont-check-enable-default-pie.patch
new file mode 100644
index 000000000000..572829c45c6a
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/c++tools-dont-check-enable-default-pie.patch
@@ -0,0 +1,80 @@
+From 3f1f99ef82a65d66e3aaa429bf4fb746b93da0db Mon Sep 17 00:00:00 2001
+From: Kito Cheng <kito.cheng@sifive.com>
+Date: Tue, 27 May 2025 10:10:15 +0800
+Subject: [PATCH] c++tools: Don't check --enable-default-pie.
+
+`--enable-default-pie` is an option to specify whether to enable
+position-independent executables by default for `target`.
+
+However c++tools is build for `host`, so it should just follow
+`--enable-host-pie` option to determine whether to build with
+position-independent executables or not.
+
+NOTE:
+
+I checked PR 98324 and build with same configure option
+(`--enable-default-pie` and lto bootstrap) on x86-64 linux to make sure
+it won't cause same problem.
+
+c++tools/ChangeLog:
+
+	* configure.ac: Don't check `--enable-default-pie`.
+	* configure: Regen.
+---
+ c++tools/configure    | 11 -----------
+ c++tools/configure.ac |  6 ------
+ 2 files changed, 17 deletions(-)
+
+diff --git a/c++tools/configure b/c++tools/configure
+index 1353479becaf4..6df4a2f0dfaed 100755
+--- a/c++tools/configure
++++ b/c++tools/configure
+@@ -700,7 +700,6 @@ enable_option_checking
+ enable_c___tools
+ enable_maintainer_mode
+ enable_checking
+-enable_default_pie
+ enable_host_pie
+ enable_host_bind_now
+ with_gcc_major_version_only
+@@ -1335,7 +1334,6 @@ Optional Features:
+                           enable expensive run-time checks. With LIST, enable
+                           only specific categories of checks. Categories are:
+                           yes,no,all,none,release.
+-  --enable-default-pie    enable Position Independent Executable as default
+   --enable-host-pie       build host code as PIE
+   --enable-host-bind-now  link host code as BIND_NOW
+ 
+@@ -2946,15 +2944,6 @@ $as_echo "#define ENABLE_ASSERT_CHECKING 1" >>confdefs.h
+ 
+ fi
+ 
+-# Check whether --enable-default-pie was given.
+-# Check whether --enable-default-pie was given.
+-if test "${enable_default_pie+set}" = set; then :
+-  enableval=$enable_default_pie; PICFLAG=-fPIE
+-else
+-  PICFLAG=
+-fi
+-
+-
+ # Enable --enable-host-pie
+ # Check whether --enable-host-pie was given.
+ if test "${enable_host_pie+set}" = set; then :
+diff --git a/c++tools/configure.ac b/c++tools/configure.ac
+index db34ee678e033..8c4b72a8023a8 100644
+--- a/c++tools/configure.ac
++++ b/c++tools/configure.ac
+@@ -97,12 +97,6 @@ if test x$ac_assert_checking != x ; then
+ [Define if you want assertions enabled.  This is a cheap check.])
+ fi
+ 
+-# Check whether --enable-default-pie was given.
+-AC_ARG_ENABLE(default-pie,
+-[AS_HELP_STRING([--enable-default-pie],
+-		  [enable Position Independent Executable as default])],
+-[PICFLAG=-fPIE], [PICFLAG=])
+-
+ # Enable --enable-host-pie
+ AC_ARG_ENABLE(host-pie,
+ [AS_HELP_STRING([--enable-host-pie],
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index f655a0a585bd..ebb734c5e3fe 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -60,8 +60,84 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches =
+    # Kept out of the version-dependent blocks below because they are about
+    # nixpkgs rather than about any GCC version, and applied first so that the
+    # driver series, which rewrites much of `gcc.cc`, does not move their
+    # context out from under them.
+    [
+      # Do not look for headers and libraries in `/usr/local/include`, `/lib`
+      # and `/usr/lib`. GCC drops these itself for a cross compiler with no
+      # sysroot, which is what most of this set is, but not for a native one.
+      ./no-sys-dirs.patch
+      ./no-sys-dirs-riscv.patch
+
+      # Keep store hashes out of `__FILE__`, which would otherwise put `-dev`
+      # outputs in runtime closures. `cc-wrapper` leaves this to the compiler
+      # for GNU: it sets `useMacroPrefixMap = !isGNU`, so nothing else covers
+      # it. See <https://gcc.gnu.org/PR111527>.
+      ./mangle-NIX_STORE-in-__FILE__.patch
+
+      # `rs6000/sysv4.h` builds its own `INCLUDE_DEFAULTS` for musl, testing
+      # `LOCAL_INCLUDE_DIR` before the `#undef` above is reached, so
+      # `/usr/local/include` survives there without this.
+      ./ppc-musl.patch
+
+    ]
+    # Keep `-l` and its argument together in the `Driving:` line, which is
+    # what libtool parses out of `gfortran -v`.
+    ++ lib.optionals langFortran [
+      ./gfortran-driving.patch
+    ]
+    # `--enable-default-pie` is a target option, but `c++tools` is built for
+    # the host and should follow `--enable-host-pie`. We pass the former and
+    # do build `c++tools`. Fixed upstream in 16.
+    ++ lib.optionals (lib.versionOlder release_version "16") [
+      ./c++tools-dont-check-enable-default-pie.patch
+    ]
+    # Cygwin's `abort` comes in through `windows.h` and collides with the
+    # `tsystem.h` macro on the `inhibit_libc` path, which this set's bootstrap
+    # goes through by design; and `unix` should be defined the conforming way.
+    # Neither is upstream in 15 or 16.
+    #
+    # Iain Sandoe's Darwin branch, as the monolithic set takes it: from
+    # Homebrew, because GitHub's compare API gives unstable diffs. It spans
+    # the monorepo, so each package takes the files it builds -- `libgcc` and
+    # `libsanitizer` take theirs the same way.
+    ++ lib.optionals stdenv.targetPlatform.isDarwin [
+      (fetchpatch {
+        name = "darwin-aarch64-support.patch";
+        url =
+          if lib.versionAtLeast release_version "16" then
+            "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-16.1.0.diff"
+          else
+            "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-15.3.0.diff";
+        includes = [
+          "gcc/*"
+          "fixincludes/*"
+          "configure"
+          "configure.ac"
+        ];
+        hash =
+          if lib.versionAtLeast release_version "16" then
+            "sha256-iaWuT6zNxmGH/8hwlzZZTGO4EiozNFGRr8o80dmKY3U="
+          else
+            "sha256-W4O+cRcuKpRKG3JW5CZf20pXbKeugVQYVFgPnDzQO+E=";
+      })
+    ]
+    ++ lib.optionals stdenv.targetPlatform.isCygwin [
+      (fetchpatch {
+        name = "cygwin-fix-compilation-with-inhibit_libc.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20250926170154.2222977-1-corngood@gmail.com/raw";
+        hash = "sha256-mgzMRvgPdhj+Q2VRsFhpE2WQzg0CvWsc5/FRAsSU1Es=";
+      })
+      (fetchpatch {
+        name = "cygwin-use-builtin_define_std-for-unix.patch";
+        url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-3-corngood@gmail.com/raw";
+        hash = "sha256-8I2G4430gkYoWgUued4unqhk8ZCajHf1dcivAeuLZ0E=";
+      })
+    ]
     # Backports of commits that are in the GCC 16 release branch already.
-    lib.optionals (lib.versionOlder release_version "16") [
+    ++ lib.optionals (lib.versionOlder release_version "16") [
       (fetchpatch {
         name = "for_each_path-functional-programming.patch";
         url = "https://github.com/gcc-mirror/gcc/commit/f23bac62f46fc296a4d0526ef54824d406c3756c.diff";
@@ -146,9 +222,16 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://inbox.sourceware.org/gcc-patches/20260810065714.2215299-3-git@JohnEricson.me/raw";
         hash = "sha256-Q5CJpJKD11kadIKselQdHgNe26GqojpyAAmlAyHnsB0=";
       })
-
+    ]
+    # Held back on Darwin, like `cfi_startproc-reorder-label` in `libgcc`:
+    # Iain's branch below carries the same change -- `is_cross_compiler`, the
+    # extra `post_ld_pass` argument, dropping the `CROSS_DIRECTORY_STRUCTURE`
+    # guard on `target_machine` -- so all this would add there is deleting the
+    # loop his version leaves behind, and it does not apply on top of it.
+    ++ lib.optionals (!stdenv.targetPlatform.isDarwin) [
       (getVersionFile "gcc/fix-collect2-paths.diff")
-
+    ]
+    ++ [
       # From the posting to gcc-patches, which covers every component that links
       # libbacktrace. Take only this component's non-generated files: the
       # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/gfortran-driving.patch b/pkgs/development/compilers/gcc/ng/common/gcc/gfortran-driving.patch
new file mode 100644
index 000000000000..0ad1f256063f
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/gfortran-driving.patch
@@ -0,0 +1,20 @@
+This patch fixes interaction with Libtool.
+See <http://thread.gmane.org/gmane.comp.gcc.patches/258777>, for details.
+
+--- a/gcc/fortran/gfortranspec.cc
++++ b/gcc/fortran/gfortranspec.cc
+@@ -461,8 +461,15 @@ For more information about these matters, see the file named COPYING\n\n"));
+     {
+       fprintf (stderr, _("Driving:"));
+       for (i = 0; i < g77_newargc; i++)
++	{
++	  if (g77_new_decoded_options[i].opt_index == OPT_l)
++	    /* Make sure no white space is inserted after `-l'.  */
++	    fprintf (stderr, " -l%s",
++		     g77_new_decoded_options[i].canonical_option[1]);
++	  else
+ 	fprintf (stderr, " %s",
+ 		 g77_new_decoded_options[i].orig_option_with_args_text);
++	}
+       fprintf (stderr, "\n");
+     }
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/mangle-NIX_STORE-in-__FILE__.patch b/pkgs/development/compilers/gcc/ng/common/gcc/mangle-NIX_STORE-in-__FILE__.patch
new file mode 100644
index 000000000000..87613c28eb08
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/mangle-NIX_STORE-in-__FILE__.patch
@@ -0,0 +1,97 @@
+From e160a8cd4a704f4b7724df02b62394f677cc4198 Mon Sep 17 00:00:00 2001
+From: Sergei Trofimovich <siarheit@google.com>
+Date: Fri, 22 Sep 2023 22:41:49 +0100
+Subject: [PATCH] gcc/file-prefix-map.cc: always mangle __FILE__ into invalid
+ store path
+
+Without the change `__FILE__` used in static inline functions in headers
+embed paths to header files into executable images. For local headers
+it's not a problem, but for headers in `/nix/store` this causes `-dev`
+inputs to be retained in runtime closure.
+
+Typical examples are `nix` -> `nlohmann_json` and `pipewire` ->
+`lttng-ust.dev`.
+
+For this reason we want to remove the occurrences of hashes in the
+expansion of `__FILE__`. `nuke-references` does it by replacing hashes
+by `eeeeee...`. It is handy to be able to invert the transformation to
+go back to the original store path. The chosen solution is to make the
+hash uppercase:
+- it does not trigger runtime references (except for all digit hashes,
+  which are unlikely enough)
+- it visually looks like a bogus store path
+- it is easy to find the original store path if required
+
+Ideally we would like to use `-fmacro-prefix-map=` feature of `gcc` as:
+
+  -fmacro-prefix-map=/nix/store/$hash1-nlohmann-json-ver=/nix/store/$HASH1-nlohmann-json-ver
+  -fmacro-prefix-map=/nix/...
+
+In practice it quickly exhausts argument length limit due to `gcc`
+deficiency: https://gcc.gnu.org/PR111527
+
+Until it's fixed let's hardcode header mangling if $NIX_STORE variable
+is present in the environment.
+
+Tested as:
+
+    $ printf "# 0 \"/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-pppppp-vvvvvvv\" \nconst char * f(void) { return __FILE__; }" | NIX_STORE=/nix/store ./gcc/xgcc -Bgcc -x c - -S -o -
+    ...
+    .string "/nix/store/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA-pppppp-vvvvvvv"
+    ...
+
+Mangled successfully.
+
+To reverse the effect of the mangle use new `NIX_GCC_DONT_MANGLE_PREFIX_MAP`
+environment variable. It should not normally be needed.
+--- a/gcc/file-prefix-map.cc
++++ b/gcc/file-prefix-map.cc
+@@ -74,7 +74,7 @@ add_prefix_map (file_prefix_map *&maps, const char *arg, const char *opt)
+    remapping was performed.  */
+ 
+ static const char *
+-remap_filename (file_prefix_map *maps, const char *filename)
++remap_filename (file_prefix_map *maps, const char *filename, bool mangle_nix_store = false)
+ {
+   file_prefix_map *map;
+   char *s;
+@@ -102,6 +102,30 @@ remap_filename (file_prefix_map *maps, const char *filename)
+       break;
+   if (!map)
+     {
++      if (mangle_nix_store && getenv("NIX_GCC_DONT_MANGLE_PREFIX_MAP") == NULL)
++	{
++	  /* Remap all fo $NIX_STORE/.{32} paths to uppercase
++	   *
++	   * That way we avoid argument parameters explosion
++	   * and still avoid embedding headers into runtime closure:
++	   *   https://gcc.gnu.org/PR111527
++	   */
++	   char * nix_store = getenv("NIX_STORE");
++	   size_t nix_store_len = nix_store ? strlen(nix_store) : 0;
++	   const char * name = realname ? realname : filename;
++	   size_t name_len = strlen(name);
++	   if (nix_store && name_len >= nix_store_len + 1 + 32 && memcmp(name, nix_store, nix_store_len) == 0)
++	     {
++		s = (char *) ggc_alloc_atomic (name_len + 1);
++		memcpy(s, name, name_len + 1);
++		for (size_t i = nix_store_len + 1; i < nix_store_len + 1 + 32; i++) {
++		  s[i] = TOUPPER(s[i]);
++		}
++		if (realname != filename)
++		  free (const_cast <char *> (realname));
++		return s;
++	     }
++	}
+       if (realname != filename)
+ 	free (const_cast <char *> (realname));
+       return filename;
+@@ -163,7 +187,7 @@ add_profile_prefix_map (const char *arg)
+ const char *
+ remap_macro_filename (const char *filename)
+ {
+-  return remap_filename (macro_prefix_maps, filename);
++  return remap_filename (macro_prefix_maps, filename, true);
+ }
+ 
+ /* Remap using -fdebug-prefix-map.  Return the GC-allocated new name
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs-riscv.patch b/pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs-riscv.patch
new file mode 100644
index 000000000000..add4d59b41ae
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs-riscv.patch
@@ -0,0 +1,13 @@
+--- a/gcc/config/riscv/linux.h
++++ b/gcc/config/riscv/linux.h
+@@ -69,9 +69,5 @@
+ 
+ #define TARGET_ASM_FILE_END file_end_indicate_exec_stack
+ 
+-#define STARTFILE_PREFIX_SPEC 			\
+-   "/lib" XLEN_SPEC "/" ABI_SPEC "/ "		\
+-   "/usr/lib" XLEN_SPEC "/" ABI_SPEC "/ "	\
+-   "/lib/ "					\
+-   "/usr/lib/ "
++#define STARTFILE_PREFIX_SPEC ""
+ 
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs.patch b/pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs.patch
new file mode 100644
index 000000000000..67a94298440f
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/no-sys-dirs.patch
@@ -0,0 +1,26 @@
+--- a/gcc/cppdefault.cc	2013-01-10 21:38:27.000000000 +0100
++++ b/gcc/cppdefault.cc	2014-08-18 16:20:32.893944536 +0200
+@@ -35,6 +35,8 @@
+ # undef CROSS_INCLUDE_DIR
+ #endif
+ 
++#undef LOCAL_INCLUDE_DIR
++
+ const struct default_include cpp_include_defaults[]
+ #ifdef INCLUDE_DEFAULTS
+ = INCLUDE_DEFAULTS;
+--- a/gcc/gcc.cc	2014-03-23 12:30:57.000000000 +0100
++++ b/gcc/gcc.cc	2014-08-18 13:19:32.689201690 +0200
+@@ -1162,10 +1162,10 @@
+ /* Default prefixes to attach to command names.  */
+ 
+ #ifndef STANDARD_STARTFILE_PREFIX_1
+-#define STANDARD_STARTFILE_PREFIX_1 "/lib/"
++#define STANDARD_STARTFILE_PREFIX_1 ""
+ #endif
+ #ifndef STANDARD_STARTFILE_PREFIX_2
+-#define STANDARD_STARTFILE_PREFIX_2 "/usr/lib/"
++#define STANDARD_STARTFILE_PREFIX_2 ""
+ #endif
+ 
+ #ifdef CROSS_DIRECTORY_STRUCTURE  /* Don't use these prefixes for a cross compiler.  */
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/ppc-musl.patch b/pkgs/development/compilers/gcc/ng/common/gcc/ppc-musl.patch
new file mode 100644
index 000000000000..bc90888a3797
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/ppc-musl.patch
@@ -0,0 +1,18 @@
+diff --git a/gcc/config/rs6000/sysv4.h b/gcc/config/rs6000/sysv4.h
+index cbee89140dd..e1f26b0a096 100644
+--- a/gcc/config/rs6000/sysv4.h
++++ b/gcc/config/rs6000/sysv4.h
+@@ -996,13 +996,7 @@ ncrtn.o%s"
+     { GPLUSPLUS_BACKWARD_INCLUDE_DIR, "G++", 1, 1,	\
+       GPLUSPLUS_INCLUDE_DIR_ADD_SYSROOT, 0 },
+ 
+-#ifdef LOCAL_INCLUDE_DIR
+-#define INCLUDE_DEFAULTS_MUSL_LOCAL			\
+-    { LOCAL_INCLUDE_DIR, 0, 0, 1, 1, 2 },		\
+-    { LOCAL_INCLUDE_DIR, 0, 0, 1, 1, 0 },
+-#else
+ #define INCLUDE_DEFAULTS_MUSL_LOCAL
+-#endif
+ 
+ #ifdef PREFIX_INCLUDE_DIR
+ #define INCLUDE_DEFAULTS_MUSL_PREFIX			\
diff --git a/pkgs/development/compilers/gcc/ng/common/libgcc/cfi_startproc-reorder-label.diff b/pkgs/development/compilers/gcc/ng/common/libgcc/cfi_startproc-reorder-label.diff
new file mode 100644
index 000000000000..ea6dfe9c9b47
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/libgcc/cfi_startproc-reorder-label.diff
@@ -0,0 +1,16 @@
+this patch fixes build for clang-18+
+
+diff --git a/libgcc/config/aarch64/lse.S b/libgcc/config/aarch64/lse.S
+index ecef47086..b478dd4d9 100644
+--- a/libgcc/config/aarch64/lse.S
++++ b/libgcc/config/aarch64/lse.S
+@@ -174,8 +174,8 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
+ 	.globl	\name
+ 	HIDDEN(\name)
+ 	SYMBOL_TYPE(\name, %function)
+-	.cfi_startproc
+ \name:
++	.cfi_startproc
+ .endm
+ 
+ .macro	ENDFN name
diff --git a/pkgs/development/compilers/gcc/ng/common/libgcc/darwin-fix-reexport.patch b/pkgs/development/compilers/gcc/ng/common/libgcc/darwin-fix-reexport.patch
new file mode 100644
index 000000000000..dbb790e1eec3
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/libgcc/darwin-fix-reexport.patch
@@ -0,0 +1,11 @@
+--- a/libgcc/config/t-slibgcc-darwin
++++ b/libgcc/config/t-slibgcc-darwin
+@@ -139,8 +139,7 @@ libgcc_s.1.dylib: all-multi libgcc_s.$(SHLIB_SOVERSION)$(SHLIB_EXT)
+ 	  $(CC) -arch $${arch} -nodefaultlibs -dynamiclib -nodefaultrpaths \
+ 	    -o libgcc_s.1$(SHLIB_EXT)_T_$${mlib} \
+ 	    -Wl,-reexport_library,libgcc_s.$(SHLIB_SOVERSION)$(SHLIB_EXT)_T_$${mlib} \
+ 	    -lSystem \
+-	    -Wl,-reexported_symbols_list,$(srcdir)/config/darwin-unwind.ver \
+ 	    -install_name $(SHLIB_RPATH)/libgcc_s.1.dylib \
+ 	    -compatibility_version 1 -current_version 1.1 ; \
+ 	done
diff --git a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
index ac1398f7daff..1f130f95dae2 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
@@ -127,9 +127,44 @@ stdenv.mkDerivation (finalAttrs: {
   # library's own headers, and `libgcc_s` links against it.
   buildInputs = lib.optional (threads != null) threads;
 
+  # Move `.cfi_startproc` after the function label in the aarch64 LSE helpers.
+  # clang 18 and later refuse to assemble the output otherwise, which is what
+  # stops LLVM building against this libgcc. Not upstream in 16. Held back on
+  # Darwin as the monolithic set does.
   patches =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      ./cfi_startproc-reorder-label.diff
+    ]
+    # Darwin is in scope but untested here. `darwin-detection` is paired by
+    # version in the monolithic set -- 14's variant for 16, 15's for 15 --
+    # which is what `getVersionFile` resolves to.
+    #
+    # The third is Iain Sandoe's branch, taken from Homebrew as the monolithic
+    # set takes it. It spans the monorepo, so this is only the part that lives
+    # here; `gcc` and `libsanitizer` take theirs the same way. It is also what
+    # makes `cfi_startproc-reorder-label` above redundant on Darwin: it drops
+    # `STARTFN` for an `ENTRY` macro that already writes the label ahead of
+    # `.cfi_startproc`.
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      ./darwin-fix-reexport.patch
+      (getVersionFile "libgcc/darwin-detection.patch")
+      (fetchpatch {
+        name = "darwin-aarch64-support.patch";
+        url =
+          if lib.versionAtLeast release_version "16" then
+            "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-16.1.0.diff"
+          else
+            "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-15.3.0.diff";
+        includes = [ "libgcc/*" ];
+        hash =
+          if lib.versionAtLeast release_version "16" then
+            "sha256-hDtEL/xAtavikWa1JYNbJLkyydc5H/iu2W7lvz+mRG0="
+          else
+            "sha256-5ctdSqxRJ445SSNao29WVurZsPbmgrCN+RmCAIEyUXw=";
+      })
+    ]
     # Backports of commits that are in the GCC 16 release branch already.
-    lib.optionals (lib.versionOlder release_version "16") [
+    ++ lib.optionals (lib.versionOlder release_version "16") [
       (fetchpatch {
         name = "delete-MACHMODE_H.patch";
         url = "https://github.com/gcc-mirror/gcc/commit/493aae4b034d62054d5e7e54dc06cd9a8be54e29.diff";
diff --git a/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix b/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix
index c90ed42e5848..c0a3a238e020 100644
--- a/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix
@@ -6,6 +6,7 @@
   release_version,
   version,
   monorepoSrc ? null,
+  fetchpatch,
   runCommand,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -39,6 +40,30 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/libsanitizer";
 
+  # This component's share of Iain Sandoe's Darwin branch, taken from Homebrew
+  # as the monolithic set takes it. One `configure.tgt` case; `gcc` and
+  # `libgcc` take their own parts of the same diff.
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    (fetchpatch {
+      name = "darwin-aarch64-support.patch";
+      url =
+        if lib.versionAtLeast release_version "16" then
+          "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-16.1.0.diff"
+        else
+          "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-15.3.0.diff";
+      includes = [ "libsanitizer/*" ];
+      hash =
+        if lib.versionAtLeast release_version "16" then
+          "sha256-NvDEjWfD2eEPJWtWOjtMeymdADPx9rm7Sn+6iGQg5EI="
+        else
+          "sha256-UF2p8qg7M6e4gsSC3TIyyE8+F+tPJUjiGF30fW53XeM=";
+    })
+  ];
+
+  # `sourceRoot` above puts `patchPhase` inside `libsanitizer`, but the patch
+  # names its files from the top of the monorepo.
+  patchFlags = [ "-p2" ];
+
   postUnpack = ''
     mkdir -p libstdc++-v3/src/
     ln -s ${libstdcxx}/lib/libstdc++.la libstdc++-v3/src/libstdc++.la
diff --git a/pkgs/development/compilers/gcc/ng/common/patches.nix b/pkgs/development/compilers/gcc/ng/common/patches.nix
index b90111765e45..3465ee7df324 100644
--- a/pkgs/development/compilers/gcc/ng/common/patches.nix
+++ b/pkgs/development/compilers/gcc/ng/common/patches.nix
@@ -31,6 +31,19 @@
     }
   ];
 
+  # Paired by version, as the monolithic set pairs them: 14's variant for 16,
+  # 15's for 15.
+  "libgcc/darwin-detection.patch" = [
+    {
+      after = "16";
+      path = ../16;
+    }
+    {
+      after = "15";
+      path = ../15;
+    }
+  ];
+
   # In Git: https://github.com/Ericson2314/gcc/tree/regular-dirs-in-libgcc-15
   "libgcc/force-regular-dirs.patch" = [
     {
