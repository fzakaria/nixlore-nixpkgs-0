From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gccNGPackages_15.grust: init
Date: Tue, 15 Jul 2025 04:57:32 +0000
Message-ID: <425294.patch.18bb3a0a6e90@nixpkgs.nixlore.dev>
In-Reply-To: <425294@nixpkgs.nixlore.dev>
References: <425294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425294/commits/18bb3a0a6e90b5e6e9ca12d5ae039cae72f83204
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/ng/common/default.nix       |  32 +++
 .../compilers/gcc/ng/common/gcc/default.nix   |  18 +-
 .../gcc/ng/common/libgrust/default.nix        | 190 ++++++++++++++++++
 3 files changed, 234 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/ng/common/libgrust/default.nix

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index cec1dae019ac..6d10f5caaac0 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -115,6 +115,38 @@ makeScopeWithSplicing' {
       libsanitizer = callPackage ./libsanitizer { };
       libquadmath = callPackage ./libquadmath { };
 
+      grust-unwrapped = gccPackages.gcc-unwrapped.override {
+        stdenv = overrideCC stdenv buildGccPackages.gcc;
+        langRust = true;
+      };
+
+      libgrust = callPackage ./libgrust {
+        stdenv = overrideCC stdenv buildGccPackages.gcc;
+        grust = buildGccPackages.grustNoLibgrust;
+      };
+
+      grust = wrapCCWith rec {
+        cc = gccPackages.grust-unwrapped;
+        libcxx = targetGccPackages.libstdcxx;
+        bintools = binutils;
+        extraPackages = [
+          targetGccPackages.libgcc
+        ];
+        nixSupport.cc-cflags = gccPackages.grustNoLibgrust.nixSupport.cc-cflags ++ [
+          "-B${targetGccPackages.libgrust}/lib/"
+        ];
+      };
+
+      grustNoLibgrust = wrapCCWith rec {
+        cc = gccPackages.grust-unwrapped;
+        libcxx = targetGccPackages.libstdcxx;
+        bintools = binutils;
+        extraPackages = [
+          targetGccPackages.libgcc
+        ];
+        inherit (gccPackages.gcc) nixSupport;
+      };
+
       gfortran-unwrapped = gccPackages.gcc-unwrapped.override {
         stdenv = overrideCC stdenv buildGccPackages.gcc;
         langFortran = true;
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 1c9da0841f77..1160429fc17f 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -15,6 +15,7 @@
   langObjC ? stdenv.targetPlatform.isDarwin,
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langJit ? false,
+  langRust ? false,
   enablePlugin ? lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform,
   runCommand,
   buildPackages,
@@ -31,6 +32,7 @@
   getVersionFile,
   buildGccPackages,
   targetPackages,
+  cargo,
   libc,
   bintools,
 }:
@@ -48,7 +50,8 @@ let
     ++ lib.optional langGo "go"
     ++ lib.optional langObjC "objc"
     ++ lib.optional langObjCpp "obj-c++"
-    ++ lib.optional langJit "jit";
+    ++ lib.optional langJit "jit"
+    ++ lib.optional langRust "rust";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${targetPrefix}${
@@ -86,11 +89,14 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    texinfo
-    which
-    gettext
-  ] ++ lib.optional (perl != null) perl;
+  nativeBuildInputs =
+    [
+      texinfo
+      which
+      gettext
+    ]
+    ++ lib.optional (perl != null) perl
+    ++ lib.optional langRust cargo;
 
   buildInputs =
     [
diff --git a/pkgs/development/compilers/gcc/ng/common/libgrust/default.nix b/pkgs/development/compilers/gcc/ng/common/libgrust/default.nix
new file mode 100644
index 000000000000..6f7831652743
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/common/libgrust/default.nix
@@ -0,0 +1,190 @@
+{
+  lib,
+  stdenv,
+  grust,
+  gcc_meta,
+  release_version,
+  version,
+  monorepoSrc ? null,
+  buildPackages,
+  autoreconfHook269,
+  libiberty,
+  libgcc,
+  libbacktrace,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libgrust";
+  inherit version;
+
+  src = monorepoSrc;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    autoreconfHook269
+    libiberty
+    grust
+  ];
+
+  autoreconfFlags = "--install --force --verbose . libgrust";
+
+  postUnpack = ''
+    mkdir -p ./build
+    buildRoot=$(readlink -e "./build")
+  '';
+
+  postPatch = ''
+    sourceRoot=$(readlink -e "./libgrust")
+  '';
+
+  enableParallelBuilding = true;
+
+  preConfigure =
+    ''
+      cd "$buildRoot"
+
+      mkdir -p build-${stdenv.buildPlatform.config}/libiberty/
+      cd build-${stdenv.buildPlatform.config}/libiberty/
+      ln -s ${libiberty}/lib/libiberty.a ./
+
+      mkdir -p "$buildRoot/gcc"
+      cd "$buildRoot/gcc"
+
+      (
+      export AS_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$AS_FOR_BUILD"}
+      export CC_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$CC_FOR_BUILD"}
+      export CPP_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$CPP_FOR_BUILD"}
+      export CXX_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$CXX_FOR_BUILD"}
+      export LD_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc.bintools "$LD_FOR_BUILD"}
+
+      export AS=$AS_FOR_BUILD
+      export CC=$CC_FOR_BUILD
+      export CPP=$CPP_FOR_BUILD
+      export CXX=$CXX_FOR_BUILD
+      export LD=$LD_FOR_BUILD
+
+      export AS_FOR_TARGET=${lib.getExe' stdenv.cc "$AS"}
+      export CC_FOR_TARGET=${lib.getExe' stdenv.cc "$CC"}
+      export CPP_FOR_TARGET=${lib.getExe' stdenv.cc "$CPP"}
+      export LD_FOR_TARGET=${lib.getExe' stdenv.cc.bintools "$LD"}
+
+      export NIX_CFLAGS_COMPILE_FOR_BUILD+=' -DGENERATOR_FILE=1'
+
+      "$sourceRoot/../gcc/configure" $topLevelConfigureFlags
+
+      make \
+        config.h
+      )
+      mkdir -p "$buildRoot/gcc/include"
+
+      mkdir -p "$buildRoot/gcc/libbacktrace/.libs"
+      cp ${libbacktrace}/lib/libbacktrace.a "$buildRoot/gcc/libbacktrace/.libs/libbacktrace.a"
+      cp -r ${libbacktrace}/lib/*.la "$buildRoot/gcc/libbacktrace"
+      cp -r ${libbacktrace.dev}/include/*.h "$buildRoot/gcc/libbacktrace"
+
+      mkdir -p "$buildRoot/gcc/libgcc"
+      ln -s "${libgcc.dev}/include/gthr-default.h" "$buildRoot/gcc/libgcc"
+
+      mkdir -p "$buildRoot/gcc/${stdenv.hostPlatform.config}/libgrust"
+      ln -s "$buildRoot/gcc/libbacktrace" "$buildRoot/gcc/${stdenv.buildPlatform.config}/libbacktrace"
+      ln -s "$buildRoot/gcc/libgcc" "$buildRoot/gcc/${stdenv.buildPlatform.config}/libgcc"
+      cd "$buildRoot/gcc/${stdenv.hostPlatform.config}/libgrust"
+      configureScript=$sourceRoot/configure
+      chmod +x "$configureScript"
+
+      export AS_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$AS_FOR_BUILD"}
+      export CC_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$CC_FOR_BUILD"}
+      export CPP_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$CPP_FOR_BUILD"}
+      export CXX_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc "$CXX_FOR_BUILD"}
+      export LD_FOR_BUILD=${lib.getExe' buildPackages.stdenv.cc.bintools "$LD_FOR_BUILD"}
+
+      export AS=${lib.getExe' stdenv.cc "$AS"}
+      export CC=${lib.getExe' stdenv.cc "$CC"}
+      export CPP=${lib.getExe' stdenv.cc "$CPP"}
+      export CXX=${lib.getExe' stdenv.cc "$CXX"}
+      export LD=${lib.getExe' stdenv.cc.bintools "$LD"}
+
+      export AS_FOR_TARGET=${lib.getExe' stdenv.cc "$AS_FOR_TARGET"}
+      export CC_FOR_TARGET=${lib.getExe' stdenv.cc "$CC_FOR_TARGET"}
+      export CPP_FOR_TARGET=${lib.getExe' stdenv.cc "$CPP_FOR_TARGET"}
+      export LD_FOR_TARGET=${lib.getExe' stdenv.cc.bintools "$LD_FOR_TARGET"}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isMusl ''
+      NIX_CFLAGS_COMPILE_OLD=$NIX_CFLAGS_COMPILE
+      NIX_CFLAGS_COMPILE+=' -isystem ${stdenv.cc.cc}/lib/gcc/${stdenv.hostPlatform.config}/${version}/include-fixed'
+    '';
+
+  topLevelConfigureFlags =
+    [
+      "--build=${stdenv.buildPlatform.config}"
+      "--host=${stdenv.buildPlatform.config}"
+      "--target=${stdenv.hostPlatform.config}"
+
+      "--disable-bootstrap"
+      "--disable-multilib"
+      "--with-multilib-list="
+      "--enable-languages=fortran"
+
+      "--disable-fixincludes"
+      "--disable-intl"
+      "--disable-lto"
+      "--disable-libatomic"
+      "--disable-libbacktrace"
+      "--disable-libcpp"
+      "--disable-libssp"
+      "--disable-libquadmath"
+      "--disable-libgomp"
+      "--disable-libvtv"
+      "--disable-vtable-verify"
+
+      "--with-system-zlib"
+    ]
+    ++ lib.optional (stdenv.hostPlatform.libc == "glibc")
+      # Cheat and use previous stage's glibc to avoid infinite recursion. As
+      # of GCC 11, libgcc only cares if the version is greater than 2.19,
+      # which is quite ancient, so this little lie should be fine.
+      "--with-glibc-version=${buildPackages.glibc.version}";
+
+  configurePlatforms = [
+    "build"
+    "host"
+  ];
+
+  configureFlags = [
+    "--disable-dependency-tracking"
+    "gcc_cv_target_thread_file=single"
+    # $CC cannot link binaries, let alone run then
+    "cross_compiling=true"
+  ];
+
+  # Set the variable back the way it was, see corresponding code in
+  # `preConfigure`.
+  postConfigure = lib.optionalString stdenv.hostPlatform.isMusl ''
+    NIX_CFLAGS_COMPILE=$NIX_CFLAGS_COMPILE_OLD
+  '';
+
+  makeFlags = [ "MULTIBUILDTOP:=../" ];
+
+  postInstall = ''
+    moveToOutput "lib/gcc/${stdenv.hostPlatform.config}/${version}/include" "$dev"
+    mkdir -p "$out/lib" "$dev/include"
+    ln -s "$out/lib/gcc/${stdenv.hostPlatform.config}/${version}"/* "$out/lib"
+    ln -s "$dev/lib/gcc/${stdenv.hostPlatform.config}/${version}/include"/* "$dev/include/"
+  '';
+
+  doCheck = true;
+
+  passthru = {
+    isGNU = true;
+  };
+
+  meta = gcc_meta // {
+    homepage = "https://gcc.gnu.org/";
+  };
+})
