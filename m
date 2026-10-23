From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: devendor network stack dependencies for 1.12+
Date: Fri, 23 Oct 2026 11:07:17 +0000
Message-ID: <577762.patch.501f243242c8@nixpkgs.nixlore.dev>
In-Reply-To: <577762@nixpkgs.nixlore.dev>
References: <577762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577762/commits/501f243242c854601b997230f6a85b0b1feaf990
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL,
enabling devendoring of OpenSSL, curl, libgit2, libssh2, nghttp2, and zlib
(and zstd for >= 1.13) via upstream USE_SYSTEM_* make flags.

Key changes:
- Enable USE_SYSTEM_{OPENSSL,LIBSSH2,NGHTTP2,CURL,LIBGIT2,ZLIB}=1 on 1.12+
  and USE_SYSTEM_ZSTD=1 on 1.13+.
- In postInstall, skip removing vendored cert.pem on 1.12+ where
  USE_SYSTEM_LIBGIT2=1 skips staging it.
- Set LIBWHICH_LIBRARY_PATH and LD_LIBRARY_PATH to networkStackLibs for
  base/Makefile libwhich bare dlopen lookups.
- Add networkStackLibs to RUNPATH in postFixup for libjulia-internal,
  libjulia-codegen, and libexec/julia/lld to resolve versioned sonames
  dlopened by stdlib JLLs and needed by lld during pkgimage precompilation.
- Skip upstream stdlib JLL stub tests asserting exact BinaryBuilder
  pinned version numbers, verified instead via postInstallCheck smoke tests.

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/development/compilers/julia/generic.nix | 149 ++++++++++++++++---
 1 file changed, 132 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 38de79e52f49..951d2d4d2ef1 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -16,8 +16,12 @@
   perl,
   gnum4,
   openssl,
+  libgit2,
+  libssh2,
   libxml2,
+  nghttp2,
   zlib,
+  zstd,
   buildPackages,
   darwin,
   unzip,
@@ -26,6 +30,28 @@
 }:
 
 let
+  # Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL and
+  # supports the USE_SYSTEM_* build flags to link against system libraries.
+  # Sonames checked against Julia's stdlib JLL stubs (stdlib/*_jll):
+  #   libssl.so.3, libcrypto.so.3, libcurl.so.4, libgit2.so.1.9,
+  #   libssh2.so.1, libnghttp2.so.14, libz.so.1, libzstd.so.1
+  # WARNING: libgit2 uses MAJOR.MINOR for its soname (libgit2.so.1.9); bumping
+  # nixpkgs libgit2 past 1.9 will break LibGit2_jll unless a compatibility
+  # symlink is provided or LibGit2_jll is patched.
+  useSystemNetworkStack = lib.versionAtLeast version "1.12";
+
+  networkStackLibs = [
+    openssl
+    curl
+    libgit2
+    libssh2
+    nghttp2
+    zlib
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "1.13") [
+    zstd
+  ];
+
   skip_tests = [
     # test flaky on ofborg
     "channels"
@@ -57,6 +83,20 @@ let
   ]
   ++ lib.optionals (lib.versionOlder version "1.12") [
     "compiler/codegen" # older versions' test was in lowercase
+  ]
+  ++ lib.optionals useSystemNetworkStack [
+    # Upstream stdlib JLL stub tests assert exact equality with BinaryBuilder's
+    # pinned versions (e.g. OpenSSL 3.5.8, Zstd 1.5.7). When devendored, system
+    # versions differ. Functional testing is covered by the stdlib suites
+    # (LibGit2, download, Tar, Sockets, etc.) and postInstallCheck smoke tests.
+    "OpenSSL_jll"
+    "LibGit2_jll"
+    "LibSSH2_jll"
+    "nghttp2_jll"
+    "Zlib_jll"
+  ]
+  ++ lib.optionals (useSystemNetworkStack && lib.versionAtLeast version "1.13") [
+    "Zstd_jll"
   ];
 in
 
@@ -82,6 +122,10 @@ stdenv.mkDerivation rec {
     gnum4
     openssl
   ]
+  ++ lib.optionals (useSystemNetworkStack && lib.versionAtLeast version "1.13") [
+    # base/Makefile symlinks the zstd CLI into libexec/julia for Pkg to use
+    zstd.bin
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     curl
     darwin.DarwinTools
@@ -96,6 +140,16 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals (lib.versionAtLeast version "1.11") [
     cacert
+  ]
+  ++ lib.optionals useSystemNetworkStack [
+    openssl
+    curl
+    libgit2
+    libssh2
+    nghttp2
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "1.13") [
+    zstd
   ];
 
   dontUseCmakeConfigure = true;
@@ -111,11 +165,6 @@ stdenv.mkDerivation rec {
   + lib.optionalString (lib.versionOlder version "1.12") ''
     substituteInPlace deps/tools/common.mk \
       --replace-fail "CMAKE_COMMON := " "CMAKE_COMMON := ${lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10"} "
-  ''
-  + lib.optionalString (lib.versionAtLeast version "1.12") ''
-    substituteInPlace deps/openssl.mk \
-      --replace-fail 'cd $(dir $<) && $(TAR) -zxf $<' \
-                     'cd $(dir $<) && $(TAR) -zxf $< && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" openssl-$(OPENSSL_VER)/Configure'
   '';
 
   preBuild = lib.optionalString (lib.versionAtLeast version "1.11") ''
@@ -123,6 +172,22 @@ stdenv.mkDerivation rec {
     export TERMINFO="${ncurses.out}/share/terminfo/";
   '';
 
+  env =
+    (lib.optionalAttrs (lib.versionOlder version "1.11" || stdenv.hostPlatform.isAarch64) {
+      NIX_CFLAGS_COMPILE = toString [
+        "-Wno-error=implicit-function-declaration"
+        "-Wno-error=incompatible-pointer-types"
+      ];
+    })
+    // (lib.optionalAttrs useSystemNetworkStack {
+      # `base/Makefile` locates the system libraries with Julia's `libwhich`
+      # helper, which resolves them with a bare dlopen. libwhich only reads
+      # LIBWHICH_LIBRARY_PATH, and then re-executes itself with the value in
+      # LD_LIBRARY_PATH or DYLD_LIBRARY_PATH, so set both.
+      LIBWHICH_LIBRARY_PATH = lib.makeLibraryPath networkStackLibs;
+      LD_LIBRARY_PATH = lib.makeLibraryPath networkStackLibs;
+    });
+
   makeFlags = [
     "prefix=$(out)"
     "USE_BINARYBUILDER=0"
@@ -137,25 +202,71 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
+  ]
+  ++ lib.optionals useSystemNetworkStack [
+    "USE_SYSTEM_OPENSSL=1"
+    "USE_SYSTEM_LIBSSH2=1"
+    "USE_SYSTEM_NGHTTP2=1"
+    "USE_SYSTEM_CURL=1"
+    "USE_SYSTEM_LIBGIT2=1"
+    "USE_SYSTEM_ZLIB=1"
+  ]
+  ++ lib.optionals (useSystemNetworkStack && lib.versionAtLeast version "1.13") [
+    "USE_SYSTEM_ZSTD=1"
   ];
 
   postInstall = ''
-    rm $out/share/julia/cert.pem
+    ${lib.optionalString (!useSystemNetworkStack) "rm $out/share/julia/cert.pem"}
     ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
   '';
 
   # remove forbidden reference to $TMPDIR
   preFixup = lib.optionalString stdenv.hostPlatform.isElf ''
     for file in libcurl.so libgmpxx.so libmpfr.so; do
-      patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
+      if [ -e "$out/lib/julia/$file" ]; then
+        target=$(realpath "$out/lib/julia/$file")
+        case "$target" in
+          "$out"/*)
+            patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$target"
+            ;;
+        esac
+      fi
     done
   '';
 
   # Code signing is done as part of the build process, but that
   # doesn't quite work so we re-sign it here.
-  postFixup = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-    codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
+    ''
+    + lib.optionalString useSystemNetworkStack ''
+      # Julia's installer copies or symlinks the system libraries into
+      # lib/julia under their unversioned names (libssl.so etc.), but the
+      # stdlib JLL stubs dlopen their exact sonames (libssl.so.3 etc.),
+      # which can only be resolved through the library search path of the
+      # caller (libjulia-internal). Additionally, libjulia-codegen and lld
+      # depend directly on system zlib and zstd, but CMake install RPATH only
+      # points to lib/julia. Because patchelf --shrink-rpath in the fixup phase
+      # would drop non-NEEDED rpaths, add them here in postFixup.
+      ${lib.optionalString stdenv.hostPlatform.isElf ''
+        for target in "$out/lib/julia/libjulia-internal.so" "$out/lib/julia/libjulia-codegen.so" "$out/libexec/julia/lld"; do
+          if [ -e "$target" ]; then
+            patchelf --add-rpath "${lib.makeLibraryPath networkStackLibs}" "$target"
+          fi
+        done
+      ''}
+      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+        for target in "$out/lib/julia/libjulia-internal.dylib" "$out/lib/julia/libjulia-codegen.dylib" "$out/libexec/julia/lld"; do
+          if [ -e "$target" ]; then
+            ${lib.concatMapStringsSep "\n    " (p: ''
+              install_name_tool -add_rpath "${lib.getLib p}/lib" "$target"
+            '') networkStackLibs}
+            codesign -s - --force "$target"
+          fi
+        done
+      ''}
+    '';
 
   # tests are flaky for aarch64-linux on hydra
   # some tests not working on aarch64-darwin for unrelated reasons
@@ -182,17 +293,21 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
+  postInstallCheck = lib.optionalString useSystemNetworkStack ''
+    # Smoke-test that devendored stdlib JLL stubs can be loaded and dlopened
+    $out/bin/julia --startup-file=no -e '
+      using OpenSSL_jll, LibCURL_jll, LibGit2_jll, LibSSH2_jll, nghttp2_jll, Zlib_jll
+      ${lib.optionalString (lib.versionAtLeast version "1.13") "using Zstd_jll"}
+    '
+    if [ -f "$out/libexec/julia/lld" ]; then
+      "$out/libexec/julia/lld" -flavor gnu --version
+    fi
+  '';
+
   dontStrip = true;
 
   enableParallelBuilding = true;
 
-  env = lib.optionalAttrs (lib.versionOlder version "1.11" || stdenv.hostPlatform.isAarch64) {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=implicit-function-declaration"
-      "-Wno-error=incompatible-pointer-types"
-    ];
-  };
-
   meta = {
     description = "High-level performance-oriented dynamical language for technical computing";
     mainProgram = "julia";
