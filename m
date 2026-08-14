From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccNGPackages: Do not use vendored libbacktrace
Date: Fri, 14 Aug 2026 01:03:35 +0000
Message-ID: <552489.patch.2a1d427bd9d8@nixpkgs.nixlore.dev>
In-Reply-To: <552489@nixpkgs.nixlore.dev>
References: <552489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552489/commits/2a1d427bd9d87e587c8062fc1e6b3d36e6152880
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `gccNGPackages.libbacktrace`: Remove, in favor of the `libbacktrace`
  package in `pkgs/by-name`

- `stdenvNoCxx`: New, a compiler with a libc but no C++ standard library

- `libbacktrace`: Build with `stdenvNoCxx`, so `libstdc++` can link it
  without a cycle

- `gccNGPackages.gcc`, `gccNGPackages.libgfortran`,
  `gccNGPackages.libstdcxx`: Take `libbacktrace` as a build input and pass
  `--with-system-libbacktrace`

That option is not upstream; it comes from a patch posted to gcc-patches[^1],
which we fetch from the archive rather than vendor.

One posting covers every component that links libbacktrace, so each
package filters it down to the files its own `src` carries, and leaves
out the generated files because we regenerate those locally anyway.

`gcc` and `libgfortran` were already using this `libbacktrace`, but by
faking up the sibling directory an in-tree build would have had --
archive, libtool archive and headers -- for the relative paths to resolve
against. Passing the flag lets that go.

Note that this means our libstdc++ is getting `std::stacktrace` support
for the first time; we were unwittingly excluding the vendored support.
Nothing failed, which is why it went unnoticed:
`--enable-libstdcxx-backtrace` defaults to `auto`, and `auto` means yes
wherever the library is hosted, so the feature was asked for. But the
probe that picks the object format runs `libbacktrace/filetype.awk`,
which was not among the files we copied, so it got nothing back, warned
"could not determine output file type", and quietly settled on
`enable_libstdcxx_backtrace=no`.

Note also that with this approach, a downstream `libbacktrace`
*cannot* be built by the regular `stdenv` with `useGccNG = true`,
because its symbols would conflict. We'll see whether that is acceptable
or not. If it isn't, we can still avoid vendoring, but we will need to
replicate the symbol renaming that GCC would have done externally.

[^1]: https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/li/libbacktrace/package.nix      | 30 +++++++
 .../compilers/gcc/ng/common/default.nix       |  1 -
 .../compilers/gcc/ng/common/gcc/default.nix   | 45 ++++++++--
 .../gcc/ng/common/libbacktrace/default.nix    | 84 -------------------
 .../gcc/ng/common/libgfortran/default.nix     | 26 ++++--
 .../gcc/ng/common/libstdcxx/default.nix       | 24 ++++++
 6 files changed, 113 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/ng/common/libbacktrace/default.nix

diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 0e4f30d052ba..97f9b7f71fd6 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -1,5 +1,8 @@
 {
+  stdenvNoCC,
   stdenv,
+  overrideCC,
+  buildPackages,
   lib,
   fetchFromGitHub,
   enableStatic ? stdenv.hostPlatform.isStatic,
@@ -8,6 +11,33 @@
   autoreconfHook,
 }:
 
+let
+  # With GCC NG, `libstdc++` links this rather than compiling its own copy,
+  # which puts it below the C++ standard library rather than above; built with
+  # the ordinary `stdenv` the two would create a cycle.
+  #
+  # I would rather this bootstrapping detail not leak into the `package.nix`,
+  # but I don't see another solution available since all-package.nix overrides
+  # of "by-name" packages are no longer allowed.
+  #
+  # TODO: hoist this back out to a `stdenvNoCXX` in `all-packages.nix`,
+  # where the next package needing a hosted-but-C++-free compiler can
+  # share it. `nixpkgs-vet` blocks that today: it wants `strictDeps` and
+  # `__structuredAttrs`, but this is only relevant for derivations made
+  # with `stdenv.mkDerivation` --- `stdenv` itself is *not* such a
+  # derivation!
+  stdenv' =
+    if stdenvNoCC.hostPlatform.useLLVM or false then
+      overrideCC stdenvNoCC buildPackages.llvmPackages.clangNoLibcxx
+    else if stdenvNoCC.hostPlatform.useGccNG or false then
+      overrideCC stdenvNoCC buildPackages.gccNGPackages.gccWithLibatomic
+    else
+      stdenv;
+in
+let
+  stdenv = stdenv';
+in
+
 stdenv.mkDerivation {
   pname = "libbacktrace";
   version = "0-unstable-2026-05-03";
diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 9929fee1e655..bd3c12496714 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -109,7 +109,6 @@ makeScopeWithSplicing' {
         bintools = binutils;
       };
 
-      libbacktrace = callPackage ./libbacktrace { };
       libiberty = callPackage ./libiberty { };
       libsanitizer = callPackage ./libsanitizer { };
       libquadmath = callPackage ./libquadmath { };
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index fd282acfda67..d653673ff6b3 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -16,7 +16,6 @@
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langJit ? false,
   enablePlugin ? lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform,
-  runCommand,
   buildPackages,
   isl,
   zlib,
@@ -35,6 +34,8 @@
   fromVCS ? false,
   getVersionFile,
   buildGccPackages,
+  libbacktrace,
+  autoreconfHook269,
   bintools,
   # Build the shared runtime libraries, and so have the driver's specs emit
   # `-lgcc_s`. Derived the way the monolithic build derives it.
@@ -119,10 +120,44 @@ stdenv.mkDerivation (finalAttrs: {
     })
 
     (getVersionFile "gcc/fix-collect2-paths.diff")
+
+    # From the posting to gcc-patches, which covers every component that links
+    # libbacktrace. Take only this component's non-generated files: the
+    # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
+    # slightly different from the one the patch was made against.
+    (fetchpatch {
+      name = "system-libbacktrace.patch";
+      url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
+      includes = [
+        "config/libbacktrace.m4"
+        "gcc/configure.ac"
+        "gcc/Makefile.in"
+      ];
+      hash = "sha256-i+J4B5f+zrXERPqJxwjEm/JHZhDsV6Gmxx/n9+G0shM=";
+    })
   ];
 
   enableParallelBuilding = true;
 
+  # The patches above touch `gcc/configure.ac`, and this is the one component
+  # whose `configure` nothing regenerates on its own -- it has no
+  # `Makefile.am`, so it is not part of any `autoreconf` the other packages
+  # run. Only `gcc` is named, because reconfiguring the whole monorepo is both
+  # slow and unnecessary.
+  #
+  # Regenerating rather than carrying `configure` in the patch keeps that patch
+  # to what was actually written, and lets it apply to a tree whose generated
+  # files have moved on.
+  autoreconfFlags = "--verbose --force gcc";
+
+  # `aclocal` finds the macro added under `config/` through `ACLOCAL_AMFLAGS`
+  # in a `Makefile.am`, which `gcc` does not have. Without this the macro is
+  # simply undefined, and `autoconf` leaves its name in the script as literal
+  # shell rather than failing.
+  preAutoreconf = ''
+    export ACLOCAL_PATH="$PWD/config''${ACLOCAL_PATH:+:$ACLOCAL_PATH}"
+  '';
+
   hardeningDisable = [
     "format" # Some macro-indirect formatting in e.g. libcpp
   ];
@@ -154,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
   depsBuildTarget = [ (bintools.bintools or bintools) ];
 
   nativeBuildInputs = [
+    autoreconfHook269
     texinfo
     which
     gettext
@@ -165,6 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libbacktrace
     gmp
     libmpc
     mpfr
@@ -211,11 +248,6 @@ stdenv.mkDerivation (finalAttrs: {
     + ''
       cd "$buildRoot"
 
-      mkdir -p "$buildRoot/libbacktrace/.libs"
-      cp ${buildGccPackages.libbacktrace}/lib/libbacktrace.a "$buildRoot/libbacktrace/.libs/libbacktrace.a"
-      cp -r ${buildGccPackages.libbacktrace}/lib/*.la "$buildRoot/libbacktrace"
-      cp -r ${buildGccPackages.libbacktrace.dev}/include/*.h "$buildRoot/libbacktrace"
-
       mkdir -p "$buildRoot/libiberty/pic"
       cp ${buildGccPackages.libiberty}/lib/libiberty.a "$buildRoot/libiberty"
       cp ${buildGccPackages.libiberty}/lib/libiberty_pic.a "$buildRoot/libiberty/pic/libiberty.a"
@@ -296,6 +328,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the driver finds them on `PATH` under their target-prefixed names, via
     # the `find_a_program` patches above.
     "--with-system-zlib"
+    "--with-system-libbacktrace"
     "--without-included-gettext"
     "--enable-linker-build-id"
     # Deliberately *no* `--with-sysroot` / `--with-native-system-header-dir`
diff --git a/pkgs/development/compilers/gcc/ng/common/libbacktrace/default.nix b/pkgs/development/compilers/gcc/ng/common/libbacktrace/default.nix
deleted file mode 100644
index 75cf777746a7..000000000000
--- a/pkgs/development/compilers/gcc/ng/common/libbacktrace/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  gcc_meta,
-  release_version,
-  version,
-  monorepoSrc ? null,
-  runCommand,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libbacktrace";
-  inherit version;
-
-  src = runCommand "libbacktrace-src-${version}" { src = monorepoSrc; } (
-    ''
-      runPhase unpackPhase
-
-      mkdir -p "$out/gcc"
-      cp gcc/BASE-VER "$out/gcc"
-      cp gcc/DATESTAMP "$out/gcc"
-
-      cp -r include "$out"
-      cp -r libbacktrace "$out"
-
-      cp config.guess "$out"
-      cp config.rpath "$out"
-      cp config.sub "$out"
-      cp config-ml.in "$out"
-      cp ltmain.sh "$out"
-      cp install-sh "$out"
-      cp move-if-change "$out"
-      cp mkinstalldirs "$out"
-      cp test-driver "$out"
-
-    ''
-    # `MD5SUMS` exists only in release tarballs, not in a VCS checkout.
-    + ''
-      if [[ -f MD5SUMS ]]; then cp MD5SUMS "$out"; fi
-    ''
-  );
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  enableParallelBuilding = true;
-
-  sourceRoot = "${finalAttrs.src.name}/libbacktrace";
-
-  preConfigure = ''
-    mkdir ../../build
-    cd ../../build
-    configureScript=../$sourceRoot/configure
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # GNU debuglink is not supported on macOS (Mach-O format)
-    # Skip the gnudebuglink tests which fail on Darwin
-    export libbacktrace_cv_objcopy_debuglink=no
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/lib"
-    cp .libs/*.a "$out/lib"
-    cp libbacktrace*.la "$out/lib"
-
-    mkdir -p "$dev/include"
-    cp backtrace-supported.h "$dev/include"
-
-    runHook postInstall
-  '';
-
-  doCheck = true;
-
-  passthru = {
-    isGNU = true;
-  };
-
-  meta = gcc_meta // {
-    homepage = "https://gcc.gnu.org/";
-  };
-})
diff --git a/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix b/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
index 7b294b56bbae..e18e9ef0c3e0 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
@@ -7,6 +7,7 @@
   version,
   getVersionFile,
   monorepoSrc ? null,
+  fetchpatch,
   autoreconfHook269,
   libiberty,
   buildPackages,
@@ -26,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  buildInputs = [ libbacktrace ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     autoreconfHook269
@@ -35,6 +38,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (getVersionFile "libgfortran/force-regular-dirs.patch")
+
+    # From the posting to gcc-patches, which covers every component that links
+    # libbacktrace. Take only this component's non-generated files: the
+    # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
+    # slightly different from the one the patch was made against.
+    (fetchpatch {
+      name = "system-libbacktrace.patch";
+      url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
+      includes = [
+        "config/libbacktrace.m4"
+        "libgfortran/configure.ac"
+        "libgfortran/Makefile.am"
+      ];
+      hash = "sha256-QB+Wto9V1XXYhUhUSeP7Mxoj/iZQdMOT+7aSWyHjXX0=";
+    })
   ];
 
   autoreconfFlags = "--install --force --verbose . libgfortran";
@@ -87,16 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     )
     mkdir -p "$buildRoot/gcc/include"
 
-    mkdir -p "$buildRoot/gcc/libbacktrace/.libs"
-    cp ${libbacktrace}/lib/libbacktrace.a "$buildRoot/gcc/libbacktrace/.libs/libbacktrace.a"
-    cp -r ${libbacktrace}/lib/*.la "$buildRoot/gcc/libbacktrace"
-    cp -r ${libbacktrace.dev}/include/*.h "$buildRoot/gcc/libbacktrace"
-
     mkdir -p "$buildRoot/gcc/libgcc"
     ln -s "${libgcc.dev}/include/gthr-default.h" "$buildRoot/gcc/libgcc"
 
     mkdir -p "$buildRoot/gcc/${stdenv.hostPlatform.config}/libgfortran"
-    ln -s "$buildRoot/gcc/libbacktrace" "$buildRoot/gcc/${stdenv.buildPlatform.config}/libbacktrace"
     ln -s "$buildRoot/gcc/libgcc" "$buildRoot/gcc/${stdenv.buildPlatform.config}/libgcc"
     cd "$buildRoot/gcc/${stdenv.hostPlatform.config}/libgfortran"
     configureScript=$sourceRoot/configure
@@ -166,6 +178,8 @@ stdenv.mkDerivation (finalAttrs: {
     # $CC cannot link binaries, let alone run then
     "cross_compiling=true"
     "--with-toolexeclibdir=${placeholder "dev"}/lib"
+
+    "--with-system-libbacktrace"
   ];
 
   # Set the variable back the way it was, see corresponding code in
diff --git a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
index 08865b5ff519..7aa83baae41f 100644
--- a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
@@ -11,6 +11,7 @@
   runCommand,
   gettext,
   libgcc,
+  libbacktrace,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libstdcxx";
@@ -76,6 +77,24 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     })
     (getVersionFile "libstdcxx/force-regular-dirs.patch")
+
+    # From the posting to gcc-patches, which covers every component that links
+    # libbacktrace. Take only this component's non-generated files: the
+    # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
+    # slightly different from the one the patch was made against.
+    (fetchpatch {
+      name = "system-libbacktrace.patch";
+      url = "https://inbox.sourceware.org/gcc-patches/20260814013206.3818461-1-git@JohnEricson.me/raw";
+      includes = [
+        "config/libbacktrace.m4"
+        "libstdc++-v3/acinclude.m4"
+        "libstdc++-v3/src/Makefile.am"
+        "libstdc++-v3/src/c++23/Makefile.am"
+        "libstdc++-v3/src/c++23/stacktrace.cc"
+        "libstdc++-v3/src/experimental/Makefile.am"
+      ];
+      hash = "sha256-qcs5N+KgBs2FScqGUZRYbAKkI2oDnm+G/ZN9RCAgZpw=";
+    })
   ];
 
   postUnpack = ''
@@ -90,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  buildInputs = [ libbacktrace ];
+
   nativeBuildInputs = [
     autoreconfHook269
     gettext
@@ -168,12 +189,15 @@ stdenv.mkDerivation (finalAttrs: {
     "cross_compiling=true"
     "--disable-multilib"
 
+    "--with-system-libbacktrace"
+
     # `gnu` is the glibc locale model: `config/locale/gnu/ctype_members.cc`
     # reads `__ctype_b`, which only glibc has. Forcing it everywhere breaks any
     # other libc -- on musl the build fails converting `const unsigned short *`
     # to `const ctype_base::mask *`. Configure picks the right model from the
     # host triple on its own, as it does for the monolithic build, which passes
     # no `--enable-clocale` at all.
+
     "--disable-libstdcxx-pch"
     "--disable-vtable-verify"
     "--enable-libstdcxx-visibility"
