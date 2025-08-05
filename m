From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Simplify definitions of libcs
Date: Tue, 05 Aug 2025 20:17:52 +0000
Message-ID: <431251.patch.1870d8250015@nixpkgs.nixlore.dev>
In-Reply-To: <431251@nixpkgs.nixlore.dev>
References: <431251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431251/commits/1870d82500150236626b2ebfebeffa85361a789a
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Used `stdenvNoLibc` directly in the package files instead of
  overriding `stdenv` to it in `all-packages.nix`
- Moved applicable libcs to `pkgs/by-name` (note: not newlib because
  it's also accessible via `newlib-nano`)
---
 pkgs/by-name/av/avrlibc/package.nix           | 45 +++++++++++
 pkgs/by-name/mu/musl/package.nix              |  6 ++
 pkgs/by-name/wa/wasilibc/package.nix          | 79 ++++++++++++++++++
 .../libraries/wasilibc/default.nix            | 80 -------------------
 pkgs/development/misc/avr/libc/default.nix    | 45 -----------
 pkgs/development/misc/newlib/default.nix      | 10 +--
 pkgs/top-level/all-packages.nix               | 19 +----
 7 files changed, 136 insertions(+), 148 deletions(-)
 create mode 100644 pkgs/by-name/av/avrlibc/package.nix
 create mode 100644 pkgs/by-name/wa/wasilibc/package.nix
 delete mode 100644 pkgs/development/libraries/wasilibc/default.nix
 delete mode 100644 pkgs/development/misc/avr/libc/default.nix

diff --git a/pkgs/by-name/av/avrlibc/package.nix b/pkgs/by-name/av/avrlibc/package.nix
new file mode 100644
index 000000000000..67829b91d9b2
--- /dev/null
+++ b/pkgs/by-name/av/avrlibc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoLibc,
+  fetchurl,
+  automake,
+  autoconf,
+}:
+
+stdenvNoLibc.mkDerivation (finalAttrs: {
+  pname = "avr-libc";
+  version = "2.2.1";
+
+  tag_version = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
+  src = fetchurl {
+    url = "https://github.com/avrdudes/avr-libc/releases/download/avr-libc-${finalAttrs.tag_version}-release/avr-libc-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-AGpjBsu8k4w721g6xU+T/n18jPl/nN6R+RxvsCc6tGU=";
+  };
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+  ];
+
+  # Make sure we don't strip the libraries in lib/gcc/avr.
+  stripDebugList = [ "bin" ];
+  dontPatchELF = true;
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    incdir = "/avr/include";
+  };
+
+  meta = with lib; {
+    description = "C runtime library for AVR microcontrollers";
+    homepage = "https://github.com/avrdudes/avr-libc";
+    changelog = "https://github.com/avrdudes/avr-libc/blob/avr-libc-${finalAttrs.tag_version}-release/NEWS";
+    license = licenses.bsd3;
+    platforms = [ "avr-none" ];
+    maintainers = with maintainers; [
+      mguentner
+      emilytrau
+    ];
+  };
+})
diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 9eafb3301059..198f5d6a066e 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -1,11 +1,17 @@
 {
   stdenv,
+  stdenvNoLibc,
   lib,
   fetchurl,
   linuxHeaders ? null,
   useBSDCompatHeaders ? true,
 }:
 let
+  stdenv' = if stdenv.hostPlatform != stdenv.buildPlatform then stdenvNoLibc else stdenv;
+in
+let
+  stdenv = stdenv';
+
   cdefs_h = fetchurl {
     name = "sys-cdefs.h";
     url = "https://git.alpinelinux.org/aports/plain/main/libc-dev/sys-cdefs.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
new file mode 100644
index 000000000000..4ec6324d61c1
--- /dev/null
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenvNoLibc,
+  buildPackages,
+  lib,
+  firefox-unwrapped,
+  firefox-esr-unwrapped,
+}:
+
+let
+  pname = "wasilibc";
+  version = "22-unstable-2024-10-16";
+in
+stdenvNoLibc.mkDerivation {
+  inherit pname version;
+
+  src = buildPackages.fetchFromGitHub {
+    owner = "WebAssembly";
+    repo = "wasi-libc";
+    rev = "98897e29fcfc81e2b12e487e4154ac99188330c4";
+    hash = "sha256-NFKhMJj/quvN3mR7lmxzA9w46KhX92iG0rQA9qDeS8I=";
+    fetchSubmodules = true;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "share"
+  ];
+
+  # clang-13: error: argument unused during compilation: '-rtlib=compiler-rt' [-Werror,-Wunused-command-line-argument]
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "-Werror" ""
+  '';
+
+  preBuild = ''
+    export SYSROOT_LIB=${builtins.placeholder "out"}/lib
+    export SYSROOT_INC=${builtins.placeholder "dev"}/include
+    export SYSROOT_SHARE=${builtins.placeholder "share"}/share
+    mkdir -p "$SYSROOT_LIB" "$SYSROOT_INC" "$SYSROOT_SHARE"
+    makeFlagsArray+=(
+      "SYSROOT_LIB:=$SYSROOT_LIB"
+      "SYSROOT_INC:=$SYSROOT_INC"
+      "SYSROOT_SHARE:=$SYSROOT_SHARE"
+      # https://bugzilla.mozilla.org/show_bug.cgi?id=1773200
+      "BULK_MEMORY_SOURCES:="
+    )
+
+  '';
+
+  enableParallelBuilding = true;
+
+  # We just build right into the install paths, per the `preBuild`.
+  dontInstall = true;
+
+  preFixup = ''
+    ln -s $share/share/undefined-symbols.txt $out/lib/wasi.imports
+  '';
+
+  passthru.tests = {
+    inherit firefox-unwrapped firefox-esr-unwrapped;
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/WebAssembly/wasi-sdk/releases/tag/wasi-sdk-${version}";
+    description = "WASI libc implementation for WebAssembly";
+    homepage = "https://wasi.dev";
+    platforms = platforms.wasi;
+    maintainers = with maintainers; [
+      matthewbauer
+      rvolosatovs
+    ];
+    license = with licenses; [
+      asl20
+      llvm-exception
+      mit
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
deleted file mode 100644
index 3d605f04b1f4..000000000000
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  buildPackages,
-  fetchFromGitHub,
-  lib,
-  firefox-unwrapped,
-  firefox-esr-unwrapped,
-}:
-
-let
-  pname = "wasilibc";
-  version = "22-unstable-2024-10-16";
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = buildPackages.fetchFromGitHub {
-    owner = "WebAssembly";
-    repo = "wasi-libc";
-    rev = "98897e29fcfc81e2b12e487e4154ac99188330c4";
-    hash = "sha256-NFKhMJj/quvN3mR7lmxzA9w46KhX92iG0rQA9qDeS8I=";
-    fetchSubmodules = true;
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "share"
-  ];
-
-  # clang-13: error: argument unused during compilation: '-rtlib=compiler-rt' [-Werror,-Wunused-command-line-argument]
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "-Werror" ""
-  '';
-
-  preBuild = ''
-    export SYSROOT_LIB=${builtins.placeholder "out"}/lib
-    export SYSROOT_INC=${builtins.placeholder "dev"}/include
-    export SYSROOT_SHARE=${builtins.placeholder "share"}/share
-    mkdir -p "$SYSROOT_LIB" "$SYSROOT_INC" "$SYSROOT_SHARE"
-    makeFlagsArray+=(
-      "SYSROOT_LIB:=$SYSROOT_LIB"
-      "SYSROOT_INC:=$SYSROOT_INC"
-      "SYSROOT_SHARE:=$SYSROOT_SHARE"
-      # https://bugzilla.mozilla.org/show_bug.cgi?id=1773200
-      "BULK_MEMORY_SOURCES:="
-    )
-
-  '';
-
-  enableParallelBuilding = true;
-
-  # We just build right into the install paths, per the `preBuild`.
-  dontInstall = true;
-
-  preFixup = ''
-    ln -s $share/share/undefined-symbols.txt $out/lib/wasi.imports
-  '';
-
-  passthru.tests = {
-    inherit firefox-unwrapped firefox-esr-unwrapped;
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/WebAssembly/wasi-sdk/releases/tag/wasi-sdk-${version}";
-    description = "WASI libc implementation for WebAssembly";
-    homepage = "https://wasi.dev";
-    platforms = platforms.wasi;
-    maintainers = with maintainers; [
-      matthewbauer
-      rvolosatovs
-    ];
-    license = with licenses; [
-      asl20
-      llvm-exception
-      mit
-    ];
-  };
-}
diff --git a/pkgs/development/misc/avr/libc/default.nix b/pkgs/development/misc/avr/libc/default.nix
deleted file mode 100644
index a0e928ab2918..000000000000
--- a/pkgs/development/misc/avr/libc/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "avr-libc";
-  version = "2.2.1";
-
-  tag_version = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
-  src = fetchurl {
-    url = "https://github.com/avrdudes/avr-libc/releases/download/avr-libc-${finalAttrs.tag_version}-release/avr-libc-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-AGpjBsu8k4w721g6xU+T/n18jPl/nN6R+RxvsCc6tGU=";
-  };
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-  ];
-
-  # Make sure we don't strip the libraries in lib/gcc/avr.
-  stripDebugList = [ "bin" ];
-  dontPatchELF = true;
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    incdir = "/avr/include";
-  };
-
-  meta = with lib; {
-    description = "C runtime library for AVR microcontrollers";
-    homepage = "https://github.com/avrdudes/avr-libc";
-    changelog = "https://github.com/avrdudes/avr-libc/blob/avr-libc-${finalAttrs.tag_version}-release/NEWS";
-    license = licenses.bsd3;
-    platforms = [ "avr-none" ];
-    maintainers = with maintainers; [
-      mguentner
-      emilytrau
-    ];
-  };
-})
diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index b09ffb076886..6f37ed837531 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoLibc,
   fetchurl,
   buildPackages,
   lib,
@@ -11,7 +11,7 @@
   nanoizeNewlib ? false,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "newlib";
   version = "4.5.0.20241231";
 
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     # "normal" view to the outside world: the binaries in $out will
     # execute on `stdenv.hostPlatform`.  We then fool newlib's build
     # process into doing the right thing.
-    "--host=${stdenv.targetPlatform.config}"
+    "--host=${stdenvNoLibc.targetPlatform.config}"
 
   ]
   ++ (
@@ -134,8 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
     + ''[ "$(find $out -type f | wc -l)" -gt 0 ] || (echo '$out is empty' 1>&2 && exit 1)'';
 
   passthru = {
-    incdir = "/${stdenv.targetPlatform.config}/include";
-    libdir = "/${stdenv.targetPlatform.config}/lib";
+    incdir = "/${stdenvNoLibc.targetPlatform.config}/include";
+    libdir = "/${stdenvNoLibc.targetPlatform.config}/lib";
   };
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f64bfcdaa731..00fc49d70662 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6646,10 +6646,6 @@ with pkgs;
 
   h3 = h3_3;
 
-  avrlibc = callPackage ../development/misc/avr/libc {
-    stdenv = stdenvNoLibc;
-  };
-
   sourceFromHead = callPackage ../build-support/source-from-head-fun.nix { };
 
   jruby = callPackage ../development/interpreters/jruby { };
@@ -8005,12 +8001,6 @@ with pkgs;
     withGd = true;
   };
 
-  musl = callPackage ../by-name/mu/musl/package.nix (
-    lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
-      stdenv = stdenvNoLibc;
-    }
-  );
-
   # These are used when building compiler-rt / libgcc, prior to building libc.
   preLibcHeaders =
     let
@@ -8082,10 +8072,6 @@ with pkgs;
         package = windows.mcfgthreads;
       };
 
-  wasilibc = callPackage ../development/libraries/wasilibc {
-    stdenv = stdenvNoLibc;
-  };
-
   # Only supported on Linux and only on glibc
   glibcLocales =
     if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu then
@@ -16287,12 +16273,9 @@ with pkgs;
 
   xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
 
-  newlib = callPackage ../development/misc/newlib {
-    stdenv = stdenvNoLibc;
-  };
+  newlib = callPackage ../development/misc/newlib { };
 
   newlib-nano = callPackage ../development/misc/newlib {
-    stdenv = stdenvNoLibc;
     nanoizeNewlib = true;
   };
 
