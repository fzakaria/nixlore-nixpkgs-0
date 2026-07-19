From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mozart2{,-binary}: migrate to pkgs/by-name
Date: Sun, 19 Jul 2026 15:29:35 +0000
Message-ID: <543526.patch.b9a2920c0e7b@nixpkgs.nixlore.dev>
In-Reply-To: <543526@nixpkgs.nixlore.dev>
References: <543526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543526/commits/b9a2920c0e7b3c9d23bd37419163b7da8e00df95
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move mozart2 to pkgs/by-name/mo/mozart2/package.nix
- Move mozart-binary to pkgs/by-name/mo/mozart-binary/package.nix
- Relocate patch-limits.diff alongside mozart2
- Remove mozart2 and mozart2-binary from all-packages.nix
- No functional changes; structural migration only
---
 pkgs/by-name/mo/mozart-binary/package.nix     |  92 +++++++++++++++
 pkgs/by-name/mo/mozart2/package.nix           | 105 ++++++++++++++++++
 pkgs/by-name/mo/mozart2/patch-limits.diff     |  10 ++
 pkgs/development/compilers/mozart/binary.nix  |  92 ---------------
 pkgs/development/compilers/mozart/default.nix | 105 ------------------
 .../compilers/mozart/patch-limits.diff        |  10 --
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 207 insertions(+), 211 deletions(-)
 create mode 100644 pkgs/by-name/mo/mozart-binary/package.nix
 create mode 100644 pkgs/by-name/mo/mozart2/package.nix
 create mode 100644 pkgs/by-name/mo/mozart2/patch-limits.diff
 delete mode 100644 pkgs/development/compilers/mozart/binary.nix
 delete mode 100644 pkgs/development/compilers/mozart/default.nix
 delete mode 100644 pkgs/development/compilers/mozart/patch-limits.diff

diff --git a/pkgs/by-name/mo/mozart-binary/package.nix b/pkgs/by-name/mo/mozart-binary/package.nix
new file mode 100644
index 000000000000..fea17f6feb44
--- /dev/null
+++ b/pkgs/by-name/mo/mozart-binary/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  boost,
+  gmp,
+  tcl-8_5,
+  tk-8_5,
+  emacs,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    binaries = {
+      x86_64-linux = fetchurl {
+        url = "mirror://sourceforge/project/mozart-oz/v${finalAttrs.version}-alpha.0/mozart2-${finalAttrs.version}-alpha.0+build.4105.5c06ced-x86_64-linux.tar.gz";
+        hash = "sha256-v0D/TlNe9tajFAWsicvjUY0/aPOV/n/z5Qt3WaPMTmc=";
+      };
+    };
+  in
+  {
+    pname = "mozart-binary";
+    version = "2.0.0";
+
+    preferLocalBuild = true;
+
+    src =
+      binaries.${stdenv.hostPlatform.system}
+        or (throw "unsupported system: ${stdenv.hostPlatform.system}");
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    libPath = lib.makeLibraryPath [
+      stdenv.cc.cc
+      boost
+      gmp
+      tcl-8_5
+      tk-8_5
+    ];
+
+    env.TK_LIBRARY = "${tk-8_5}/lib/tk8.5";
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    buildCommand = ''
+      mkdir $out
+      tar xvf $src -C $out --strip-components=1
+
+      for exe in $out/bin/{ozemulator,ozwish} ; do
+        patchelf --set-interpreter $(< $NIX_CC/nix-support/dynamic-linker) \
+                 --set-rpath $libPath \
+                 $exe
+      done
+
+      wrapProgram $out/bin/ozwish \
+        --set OZHOME $out \
+        --set TK_LIBRARY $TK_LIBRARY
+
+      wrapProgram $out/bin/ozemulator --set OZHOME $out
+
+      ${lib.optionalString (emacs != null) ''
+        wrapProgram $out/bin/oz --suffix PATH ":" ${lib.makeBinPath [ emacs ]}
+      ''}
+
+      sed -i $out/share/applications/oz.desktop \
+          -e "s,Exec=oz %u,Exec=$out/bin/oz %u,"
+
+      gzip -9n $out/share/mozart/elisp"/"*.elc
+
+      patchShebangs $out
+    '';
+
+    meta = {
+      homepage = "https://www.mozart-oz.org/";
+      description = "Multiplatform implementation of the Oz programming language";
+      longDescription = ''
+        The Mozart Programming System combines ongoing research in
+        programming language design and implementation, constraint logic
+        programming, distributed computing, and human-computer
+        interfaces. Mozart implements the Oz language and provides both
+        expressive power and advanced functionality.
+      '';
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.mit;
+      platforms = lib.attrNames binaries;
+      hydraPlatforms = [ ];
+    };
+  }
+)
diff --git a/pkgs/by-name/mo/mozart2/package.nix b/pkgs/by-name/mo/mozart2/package.nix
new file mode 100644
index 000000000000..fdb960cbec92
--- /dev/null
+++ b/pkgs/by-name/mo/mozart2/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  fetchurl,
+  fetchpatch,
+  cmake,
+  unzip,
+  makeWrapper,
+  boost183,
+  llvmPackages,
+  gmp,
+  emacs-nox,
+  jre8_headless,
+  tcl,
+  tk,
+}:
+
+let
+  stdenv = llvmPackages.stdenv;
+
+  # This is a workaround to avoid using sbt.
+  # I guess it is acceptable to fetch the bootstrapping compiler in binary form.
+  bootcompiler = fetchurl {
+    url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
+    hash = "sha256-X8Lby0vhsFO0IWZw2r5aXFRRWCaMaBXQMfn9B5EK8ME=";
+  };
+  emacs = emacs-nox;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mozart2";
+  version = "2.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/mozart/mozart2/releases/download/v${finalAttrs.version}/mozart2-${finalAttrs.version}-Source.zip";
+    hash = "sha256-lLYEC+SvSGbMqkIDFOCzG5g0XKy0gNXYQT3+78tPTdU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    ./patch-limits.diff
+    (fetchpatch {
+      name = "remove-uses-of-deprecated-boost-apis.patch";
+      url = "https://github.com/mozart/mozart2/commit/4256d3a9122e1cbb01400a1807bdee66088ff274.patch";
+      hash = "sha256-AnOrBnxoCxqis+RdCsq8EKBg//jcNHSOFYUvf7vh+Hc=";
+    })
+  ];
+
+  postConfigure = ''
+    cp ${bootcompiler} bootcompiler/bootcompiler.jar
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    unzip
+    jre8_headless
+  ];
+
+  cmakeFlags = [
+    "-DBoost_USE_STATIC_LIBS=OFF"
+    "-DMOZART_BOOST_USE_STATIC_LIBS=OFF"
+    # We are building with clang, as nix does not support having clang and
+    # gcc together as compilers and we need clang for the sources generation.
+    # However, clang emits tons of warnings about gcc's atomic-base library.
+    "-DCMAKE_CXX_FLAGS=-Wno-braced-scalar-init"
+  ];
+
+  fixupPhase = ''
+    wrapProgram $out/bin/oz --set OZEMACS ${emacs}/bin/emacs
+  '';
+
+  buildInputs = [
+    boost183
+    gmp
+    emacs
+    tcl
+    tk
+  ];
+
+  postPatch = ''
+    substituteInPlace {vm,.}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace vm/vm/test/gtest/{googletest,.}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace bootcompiler/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace {boosthost,opi,wish,stdlib}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  meta = {
+    description = "Open source implementation of Oz 3";
+    maintainers = with lib.maintainers; [
+      layus
+      h7x4
+    ];
+    license = lib.licenses.bsd2;
+    homepage = "https://mozart.github.io";
+    platforms = lib.platforms.all;
+    # Trace/BPT trap: 5
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+
+})
diff --git a/pkgs/by-name/mo/mozart2/patch-limits.diff b/pkgs/by-name/mo/mozart2/patch-limits.diff
new file mode 100644
index 000000000000..336f5b3dbbdd
--- /dev/null
+++ b/pkgs/by-name/mo/mozart2/patch-limits.diff
@@ -0,0 +1,10 @@
+--- mozart2-2.0.1.orig/vm/vm/main/core-forward-decl.hh	2018-09-05 03:16:51.000000000 +0200
++++ mozart2-2.0.1/vm/vm/main/core-forward-decl.hh	2021-08-03 10:31:50.281476430 +0200
+@@ -36,6 +36,7 @@
+ #include <cstdint>
+ #include <ostream>
+ #include <functional>
++#include <limits>
+ #include <memory>
+ #include <cassert>
+ 
diff --git a/pkgs/development/compilers/mozart/binary.nix b/pkgs/development/compilers/mozart/binary.nix
deleted file mode 100644
index fea17f6feb44..000000000000
--- a/pkgs/development/compilers/mozart/binary.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  boost,
-  gmp,
-  tcl-8_5,
-  tk-8_5,
-  emacs,
-}:
-
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    binaries = {
-      x86_64-linux = fetchurl {
-        url = "mirror://sourceforge/project/mozart-oz/v${finalAttrs.version}-alpha.0/mozart2-${finalAttrs.version}-alpha.0+build.4105.5c06ced-x86_64-linux.tar.gz";
-        hash = "sha256-v0D/TlNe9tajFAWsicvjUY0/aPOV/n/z5Qt3WaPMTmc=";
-      };
-    };
-  in
-  {
-    pname = "mozart-binary";
-    version = "2.0.0";
-
-    preferLocalBuild = true;
-
-    src =
-      binaries.${stdenv.hostPlatform.system}
-        or (throw "unsupported system: ${stdenv.hostPlatform.system}");
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    libPath = lib.makeLibraryPath [
-      stdenv.cc.cc
-      boost
-      gmp
-      tcl-8_5
-      tk-8_5
-    ];
-
-    env.TK_LIBRARY = "${tk-8_5}/lib/tk8.5";
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    buildCommand = ''
-      mkdir $out
-      tar xvf $src -C $out --strip-components=1
-
-      for exe in $out/bin/{ozemulator,ozwish} ; do
-        patchelf --set-interpreter $(< $NIX_CC/nix-support/dynamic-linker) \
-                 --set-rpath $libPath \
-                 $exe
-      done
-
-      wrapProgram $out/bin/ozwish \
-        --set OZHOME $out \
-        --set TK_LIBRARY $TK_LIBRARY
-
-      wrapProgram $out/bin/ozemulator --set OZHOME $out
-
-      ${lib.optionalString (emacs != null) ''
-        wrapProgram $out/bin/oz --suffix PATH ":" ${lib.makeBinPath [ emacs ]}
-      ''}
-
-      sed -i $out/share/applications/oz.desktop \
-          -e "s,Exec=oz %u,Exec=$out/bin/oz %u,"
-
-      gzip -9n $out/share/mozart/elisp"/"*.elc
-
-      patchShebangs $out
-    '';
-
-    meta = {
-      homepage = "https://www.mozart-oz.org/";
-      description = "Multiplatform implementation of the Oz programming language";
-      longDescription = ''
-        The Mozart Programming System combines ongoing research in
-        programming language design and implementation, constraint logic
-        programming, distributed computing, and human-computer
-        interfaces. Mozart implements the Oz language and provides both
-        expressive power and advanced functionality.
-      '';
-      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-      license = lib.licenses.mit;
-      platforms = lib.attrNames binaries;
-      hydraPlatforms = [ ];
-    };
-  }
-)
diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
deleted file mode 100644
index fdb960cbec92..000000000000
--- a/pkgs/development/compilers/mozart/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  unzip,
-  makeWrapper,
-  boost183,
-  llvmPackages,
-  gmp,
-  emacs-nox,
-  jre8_headless,
-  tcl,
-  tk,
-}:
-
-let
-  stdenv = llvmPackages.stdenv;
-
-  # This is a workaround to avoid using sbt.
-  # I guess it is acceptable to fetch the bootstrapping compiler in binary form.
-  bootcompiler = fetchurl {
-    url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
-    hash = "sha256-X8Lby0vhsFO0IWZw2r5aXFRRWCaMaBXQMfn9B5EK8ME=";
-  };
-  emacs = emacs-nox;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mozart2";
-  version = "2.0.1";
-
-  src = fetchurl {
-    url = "https://github.com/mozart/mozart2/releases/download/v${finalAttrs.version}/mozart2-${finalAttrs.version}-Source.zip";
-    hash = "sha256-lLYEC+SvSGbMqkIDFOCzG5g0XKy0gNXYQT3+78tPTdU=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  patches = [
-    ./patch-limits.diff
-    (fetchpatch {
-      name = "remove-uses-of-deprecated-boost-apis.patch";
-      url = "https://github.com/mozart/mozart2/commit/4256d3a9122e1cbb01400a1807bdee66088ff274.patch";
-      hash = "sha256-AnOrBnxoCxqis+RdCsq8EKBg//jcNHSOFYUvf7vh+Hc=";
-    })
-  ];
-
-  postConfigure = ''
-    cp ${bootcompiler} bootcompiler/bootcompiler.jar
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    unzip
-    jre8_headless
-  ];
-
-  cmakeFlags = [
-    "-DBoost_USE_STATIC_LIBS=OFF"
-    "-DMOZART_BOOST_USE_STATIC_LIBS=OFF"
-    # We are building with clang, as nix does not support having clang and
-    # gcc together as compilers and we need clang for the sources generation.
-    # However, clang emits tons of warnings about gcc's atomic-base library.
-    "-DCMAKE_CXX_FLAGS=-Wno-braced-scalar-init"
-  ];
-
-  fixupPhase = ''
-    wrapProgram $out/bin/oz --set OZEMACS ${emacs}/bin/emacs
-  '';
-
-  buildInputs = [
-    boost183
-    gmp
-    emacs
-    tcl
-    tk
-  ];
-
-  postPatch = ''
-    substituteInPlace {vm,.}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace vm/vm/test/gtest/{googletest,.}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace bootcompiler/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace {boosthost,opi,wish,stdlib}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.6)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = {
-    description = "Open source implementation of Oz 3";
-    maintainers = with lib.maintainers; [
-      layus
-      h7x4
-    ];
-    license = lib.licenses.bsd2;
-    homepage = "https://mozart.github.io";
-    platforms = lib.platforms.all;
-    # Trace/BPT trap: 5
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-
-})
diff --git a/pkgs/development/compilers/mozart/patch-limits.diff b/pkgs/development/compilers/mozart/patch-limits.diff
deleted file mode 100644
index 336f5b3dbbdd..000000000000
--- a/pkgs/development/compilers/mozart/patch-limits.diff
+++ /dev/null
@@ -1,10 +0,0 @@
---- mozart2-2.0.1.orig/vm/vm/main/core-forward-decl.hh	2018-09-05 03:16:51.000000000 +0200
-+++ mozart2-2.0.1/vm/vm/main/core-forward-decl.hh	2021-08-03 10:31:50.281476430 +0200
-@@ -36,6 +36,7 @@
- #include <cstdint>
- #include <ostream>
- #include <functional>
-+#include <limits>
- #include <memory>
- #include <cassert>
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f789eac0467..b83698a3e793 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3992,10 +3992,6 @@ with pkgs;
 
   mono6 = callPackage ../development/compilers/mono/6.nix { };
 
-  mozart2 = callPackage ../development/compilers/mozart { };
-
-  mozart2-binary = callPackage ../development/compilers/mozart/binary.nix { };
-
   buildNimPackage = callPackage ../build-support/build-nim-package.nix { };
   buildNimSbom = callPackage ../build-support/build-nim-sbom.nix { };
   nimOverrides = callPackage ./nim-overrides.nix { };
