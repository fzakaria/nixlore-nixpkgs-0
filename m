From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] build2: move to pkgs/by-name, also move bootstrap to separate package
Date: Sat, 17 Jan 2026 00:06:30 +0000
Message-ID: <480855.patch.92f81802d5ee@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/92f81802d5ee6432a47ff19001ac97ced7b54b4e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This triggers 1 "rebuild", however this is not really a rebuild.
This commit just moves `build2.passthru.bootstrap` to
`build2-bootstrap`, which is seen as a new package.
It is already build since it's a dependency of `build2`.

in conclusion this doesn't create any rebuilds
---
 .../nix-ldflags-sysdirs.patch                 |  42 ++++++
 pkgs/by-name/bu/build2-bootstrap/package.nix  |  78 +++++++++++
 .../by-name/bu/build2-bootstrap/setup-hook.sh |  91 +++++++++++++
 pkgs/by-name/bu/build2/package.nix            | 115 ++++++++++++++++
 .../bu/build2/remove-config-store-paths.patch |  14 ++
 .../tools/build-managers/build2/bootstrap.nix |  56 --------
 .../tools/build-managers/build2/default.nix   | 125 ------------------
 .../build2/nix-ldflags-sysdirs.patch          |  42 ------
 .../build2/remove-config-store-paths.patch    |  14 --
 .../tools/build-managers/build2/setup-hook.sh |  91 -------------
 pkgs/top-level/all-packages.nix               |   5 -
 11 files changed, 340 insertions(+), 333 deletions(-)
 create mode 100644 pkgs/by-name/bu/build2-bootstrap/nix-ldflags-sysdirs.patch
 create mode 100644 pkgs/by-name/bu/build2-bootstrap/package.nix
 create mode 100644 pkgs/by-name/bu/build2-bootstrap/setup-hook.sh
 create mode 100644 pkgs/by-name/bu/build2/package.nix
 create mode 100644 pkgs/by-name/bu/build2/remove-config-store-paths.patch
 delete mode 100644 pkgs/development/tools/build-managers/build2/bootstrap.nix
 delete mode 100644 pkgs/development/tools/build-managers/build2/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/build2/nix-ldflags-sysdirs.patch
 delete mode 100644 pkgs/development/tools/build-managers/build2/remove-config-store-paths.patch
 delete mode 100644 pkgs/development/tools/build-managers/build2/setup-hook.sh

diff --git a/pkgs/by-name/bu/build2-bootstrap/nix-ldflags-sysdirs.patch b/pkgs/by-name/bu/build2-bootstrap/nix-ldflags-sysdirs.patch
new file mode 100644
index 000000000000..4a1013f16e01
--- /dev/null
+++ b/pkgs/by-name/bu/build2-bootstrap/nix-ldflags-sysdirs.patch
@@ -0,0 +1,42 @@
+diff --git a/libbuild2/cc/common.cxx b/libbuild2/cc/common.cxx
+index f848003c..0f14f9a5 100644
+--- a/libbuild2/cc/common.cxx
++++ b/libbuild2/cc/common.cxx
+@@ -966,6 +966,17 @@ namespace build2
+     void
+     msvc_extract_library_search_dirs (const strings&, dir_paths&); // msvc.cxx
+ 
++    static strings split (const string& s, const char delim) {
++      stringstream ss (s);
++      string item;
++      strings result;
++
++      while (getline (ss, item, delim)) {
++        result.push_back (item);
++      }
++      return result;
++    }
++
+     dir_paths common::
+     extract_library_search_dirs (const scope& bs) const
+     {
+@@ -987,8 +998,19 @@ namespace build2
+           msvc_extract_library_search_dirs (v, r);
+         else
+           gcc_extract_library_search_dirs (v, r);
++
+       };
+ 
++      // NIX_LDFLAGS are implicitly used when linking,
++      // so its -L flags effectively specify system dirs.
++      // However, they are only enabled when actually linking and are thus
++      // not detected by build2, so we need to manually pick them up here.
++      if (auto s = getenv ("NIX_LDFLAGS")) {
++        // TODO: do we need more robust args splitting here? e.g. shlex.split
++        auto args = split (s.value (), ' ');
++        gcc_extract_library_search_dirs (args, r);
++      }
++
+       // Note that the compiler mode options are in sys_lib_dirs.
+       //
+       if (auto l = bs[c_loptions]) extract (*l, c_loptions);
diff --git a/pkgs/by-name/bu/build2-bootstrap/package.nix b/pkgs/by-name/bu/build2-bootstrap/package.nix
new file mode 100644
index 000000000000..5c5c4098e65e
--- /dev/null
+++ b/pkgs/by-name/bu/build2-bootstrap/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  fixDarwinDylibNames,
+}:
+stdenv.mkDerivation rec {
+  pname = "build2-bootstrap";
+  version = "0.17.0";
+  src = fetchurl {
+    url = "https://download.build2.org/${version}/build2-toolchain-${version}.tar.xz";
+    hash = "sha256-NyKonqht90JTnQ+Ru0Qp/Ua79mhVOjUHgKY0EbZIv10=";
+  };
+  patches = [
+    # Pick up sysdirs from NIX_LDFLAGS
+    ./nix-ldflags-sysdirs.patch
+  ];
+
+  sourceRoot = "build2-toolchain-${version}/build2";
+  makefile = "bootstrap.gmake";
+  enableParallelBuilding = true;
+
+  setupHook = ./setup-hook.sh;
+
+  strictDeps = true;
+
+  propagatedBuildInputs = lib.optionals stdenv.targetPlatform.isDarwin [
+    fixDarwinDylibNames
+
+    # Build2 needs to use lld on Darwin because it creates thin archives when it detects `llvm-ar`,
+    # which ld64 does not support.
+    (lib.getBin buildPackages.llvmPackages.lld)
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    build2/b-boot --version
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D build2/b-boot $out/bin/b
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/nix-support/setup-hook \
+      --subst-var-by isTargetDarwin '${toString stdenv.targetPlatform.isDarwin}'
+  '';
+
+  passthru = {
+    configSharedStatic =
+      enableShared: enableStatic:
+      if enableShared && enableStatic then
+        "both"
+      else if enableShared then
+        "shared"
+      else if enableStatic then
+        "static"
+      else
+        throw "neither shared nor static libraries requested";
+  };
+
+  meta = {
+    homepage = "https://www.build2.org/";
+    description = "Bootstrap for the 'build2' package, you most likely want to use that one";
+    license = lib.licenses.mit;
+    changelog = "https://git.build2.org/cgit/build2/tree/NEWS";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      hiro98
+      r-burns
+    ];
+  };
+}
diff --git a/pkgs/by-name/bu/build2-bootstrap/setup-hook.sh b/pkgs/by-name/bu/build2-bootstrap/setup-hook.sh
new file mode 100644
index 000000000000..ba6b616cf417
--- /dev/null
+++ b/pkgs/by-name/bu/build2-bootstrap/setup-hook.sh
@@ -0,0 +1,91 @@
+# shellcheck shell=bash
+
+build2ConfigurePhase() {
+    runHook preConfigure
+
+    local flagsArray=(
+        "config.c=$CC"
+        "config.cxx=$CXX"
+        "config.cc.coptions+=-O2"
+        "config.cc.poptions+=-DNDEBUG"
+        "config.install.root=$prefix"
+        "config.install.bin=${!outputBin}/bin"
+        "config.install.doc=${!outputDoc}/share/doc/${shareDocName}"
+        "config.install.exec_root=${!outputBin}"
+        "config.install.include=${!outputInclude}/include"
+        "config.install.lib=${!outputLib}/lib"
+        "config.install.libexec=${!outputLib}/libexec"
+        "config.install.man=${!outputDoc}/share/man"
+        "config.install.sbin=${!outputBin}/sbin"
+        "config.install.bin.mode=755"
+    )
+    concatTo flagsArray build2ConfigureFlags build2ConfigureFlagsArray
+
+    # shellcheck disable=SC2157
+    if [ -n "@isTargetDarwin@" ]; then
+        flagsArray+=("config.bin.ld=ld64-lld")
+        flagsArray+=("config.cc.loptions+=-fuse-ld=lld")
+        flagsArray+=("config.cc.loptions+=-headerpad_max_install_names")
+    fi
+
+    echo 'configure flags' "${flagsArray[@]}"
+
+    b configure "${flagsArray[@]}"
+
+    runHook postConfigure
+}
+
+build2BuildPhase() {
+    runHook preBuild
+
+    local flagsArray=()
+    concatTo flagsArray build2BuildFlags build2BuildFlagsArray
+
+    echo 'build flags' "${flagsArray[@]}"
+    b "${flagsArray[@]}"
+
+    runHook postBuild
+}
+
+build2CheckPhase() {
+    runHook preCheck
+
+    local flagsArray=()
+    concatTo flagsArray build2CheckFlags build2CheckFlags
+
+    echo 'check flags' "${flagsArray[@]}"
+
+    b test "${build2Dir:-.}" "${flagsArray[@]}"
+
+    runHook postCheck
+}
+
+build2InstallPhase() {
+    runHook preInstall
+
+    local flagsArray=()
+    concatTo flagsArray build2InstallFlags build2InstallFlagsArray installTargets
+
+    echo 'install flags' "${flagsArray[@]}"
+    b install "${flagsArray[@]}"
+
+    runHook postInstall
+}
+
+if [ -z "${dontUseBuild2Configure-}" ] && [ -z "${configurePhase-}" ]; then
+    # shellcheck disable=SC2034
+    setOutputFlags=
+    configurePhase=build2ConfigurePhase
+fi
+
+if [ -z "${dontUseBuild2Build-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=build2BuildPhase
+fi
+
+if [ -z "${dontUseBuild2Check-}" ] && [ -z "${checkPhase-}" ]; then
+    checkPhase=build2CheckPhase
+fi
+
+if [ -z "${dontUseBuild2Install-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=build2InstallPhase
+fi
diff --git a/pkgs/by-name/bu/build2/package.nix b/pkgs/by-name/bu/build2/package.nix
new file mode 100644
index 000000000000..8c0391dc4f75
--- /dev/null
+++ b/pkgs/by-name/bu/build2/package.nix
@@ -0,0 +1,115 @@
+{
+  stdenv,
+  lib,
+  # Break cycle by using self-contained toolchain for bootstrapping
+  build2-bootstrap,
+  fetchurl,
+  fixDarwinDylibNames,
+  libbutl,
+  libpkgconf,
+  buildPackages,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+let
+  inherit (build2-bootstrap.passthru) configSharedStatic;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "build2";
+  version = "0.17.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  setupHook = build2-bootstrap.setupHook;
+
+  src = fetchurl {
+    url = "https://pkg.cppget.org/1/alpha/build2/build2-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Kx5X/GV3GjFSbjo1mzteiHnnm4mr6+NAKIR/mEE+IdA=";
+  };
+
+  patches = [
+    # Remove any build/host config entries which refer to nix store paths
+    ./remove-config-store-paths.patch
+  ]
+  ++ build2-bootstrap.patches;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    build2-bootstrap
+  ];
+  disallowedReferences = [
+    build2-bootstrap
+    libbutl.dev
+    libpkgconf.dev
+  ];
+  buildInputs = [
+    libbutl
+    libpkgconf
+  ];
+
+  # Build2 uses @rpath on darwin
+  # https://github.com/build2/build2/issues/166
+  # N.B. this only adjusts the install_name after all libraries are installed;
+  # packages containing multiple interdependent libraries may have
+  # LC_LOAD_DYLIB entries containing @rpath, requiring manual fixup
+  propagatedBuildInputs = lib.optionals stdenv.targetPlatform.isDarwin [
+    fixDarwinDylibNames
+
+    # Build2 needs to use lld on Darwin because it creates thin archives when it detects `llvm-ar`,
+    # which ld64 does not support.
+    (lib.getBin buildPackages.llvmPackages.lld)
+  ];
+
+  postPatch = ''
+    patchShebangs --build tests/bash/testscript
+  '';
+
+  build2ConfigureFlags = [
+    "config.bin.lib=${configSharedStatic enableShared enableStatic}"
+    "config.cc.poptions+=-I${lib.getDev libpkgconf}/include/pkgconf"
+    "config.build2.libpkgconf=true"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -add_rpath "''${!outputLib}/lib" "''${!outputBin}/bin/b"
+  '';
+
+  postFixup = ''
+    substituteInPlace $dev/nix-support/setup-hook \
+      --subst-var-by isTargetDarwin '${toString stdenv.targetPlatform.isDarwin}'
+  '';
+
+  passthru = {
+    bootstrap = build2-bootstrap;
+    inherit configSharedStatic;
+  };
+
+  meta = {
+    inherit (build2-bootstrap.meta)
+      homepage
+      license
+      changelog
+      platforms
+      maintainers
+      ;
+    description = "Build2 build system";
+    longDescription = ''
+      build2 is an open source (MIT), cross-platform build toolchain
+      that aims to approximate Rust Cargo's convenience for developing
+      and packaging C/C++ projects while providing more depth and
+      flexibility, especially in the build system.
+
+      build2 is a hierarchy of tools consisting of a general-purpose
+      build system, package manager (for package consumption), and
+      project manager (for project development). It is primarily aimed
+      at C/C++ projects as well as mixed-language projects involving
+      one of these languages (see bash and rust modules, for example).
+    '';
+    mainProgram = "b";
+  };
+})
diff --git a/pkgs/by-name/bu/build2/remove-config-store-paths.patch b/pkgs/by-name/bu/build2/remove-config-store-paths.patch
new file mode 100644
index 000000000000..6eeed0eb061b
--- /dev/null
+++ b/pkgs/by-name/bu/build2/remove-config-store-paths.patch
@@ -0,0 +1,14 @@
+--- a/libbuild2/buildfile
++++ b/libbuild2/buildfile
+@@ -86,8 +86,11 @@ build2_config_lines = [strings]
+ host_config_lines = [strings]
+ 
+ for l: $regex.replace_lines(                                                   \
++  $regex.replace_lines(                                                        \
+   $config.save(),                                                              \
+   '^( *(#|(config\.(test[. ]|dist\.|install\.chroot|config\.hermetic))).*|)$', \
++  [null], return_lines),                                                       \
++  '^.*'$getenv(NIX_STORE)'/[a-z0-9]{32}-.*$',                                  \
+   [null])
+ {
+   build2_config_lines += $l
diff --git a/pkgs/development/tools/build-managers/build2/bootstrap.nix b/pkgs/development/tools/build-managers/build2/bootstrap.nix
deleted file mode 100644
index 6ef211423641..000000000000
--- a/pkgs/development/tools/build-managers/build2/bootstrap.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkgs,
-  buildPackages,
-  fixDarwinDylibNames,
-}:
-stdenv.mkDerivation rec {
-  pname = "build2-bootstrap";
-  version = "0.17.0";
-  src = fetchurl {
-    url = "https://download.build2.org/${version}/build2-toolchain-${version}.tar.xz";
-    hash = "sha256-NyKonqht90JTnQ+Ru0Qp/Ua79mhVOjUHgKY0EbZIv10=";
-  };
-  patches = [
-    # Pick up sysdirs from NIX_LDFLAGS
-    ./nix-ldflags-sysdirs.patch
-  ];
-
-  sourceRoot = "build2-toolchain-${version}/build2";
-  makefile = "bootstrap.gmake";
-  enableParallelBuilding = true;
-
-  setupHook = ./setup-hook.sh;
-
-  strictDeps = true;
-
-  propagatedBuildInputs = lib.optionals stdenv.targetPlatform.isDarwin [
-    fixDarwinDylibNames
-
-    # Build2 needs to use lld on Darwin because it creates thin archives when it detects `llvm-ar`,
-    # which ld64 does not support.
-    (lib.getBin buildPackages.llvmPackages.lld)
-  ];
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    build2/b-boot --version
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D build2/b-boot $out/bin/b
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/nix-support/setup-hook \
-      --subst-var-by isTargetDarwin '${toString stdenv.targetPlatform.isDarwin}'
-  '';
-
-  inherit (pkgs.build2) passthru;
-}
diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
deleted file mode 100644
index e8f21f173ebb..000000000000
--- a/pkgs/development/tools/build-managers/build2/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  stdenv,
-  lib,
-  build2,
-  fetchurl,
-  fixDarwinDylibNames,
-  libbutl,
-  libpkgconf,
-  buildPackages,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? !enableShared,
-}:
-let
-  configSharedStatic =
-    enableShared: enableStatic:
-    if enableShared && enableStatic then
-      "both"
-    else if enableShared then
-      "shared"
-    else if enableStatic then
-      "static"
-    else
-      throw "neither shared nor static libraries requested";
-in
-stdenv.mkDerivation rec {
-  pname = "build2";
-  version = "0.17.0";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  setupHook = ./setup-hook.sh;
-
-  src = fetchurl {
-    url = "https://pkg.cppget.org/1/alpha/build2/build2-${version}.tar.gz";
-    hash = "sha256-Kx5X/GV3GjFSbjo1mzteiHnnm4mr6+NAKIR/mEE+IdA=";
-  };
-
-  patches = [
-    # Remove any build/host config entries which refer to nix store paths
-    ./remove-config-store-paths.patch
-    # Pick up sysdirs from NIX_LDFLAGS
-    ./nix-ldflags-sysdirs.patch
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    build2
-  ];
-  disallowedReferences = [
-    build2
-    libbutl.dev
-    libpkgconf.dev
-  ];
-  buildInputs = [
-    libbutl
-    libpkgconf
-  ];
-
-  # Build2 uses @rpath on darwin
-  # https://github.com/build2/build2/issues/166
-  # N.B. this only adjusts the install_name after all libraries are installed;
-  # packages containing multiple interdependent libraries may have
-  # LC_LOAD_DYLIB entries containing @rpath, requiring manual fixup
-  propagatedBuildInputs = lib.optionals stdenv.targetPlatform.isDarwin [
-    fixDarwinDylibNames
-
-    # Build2 needs to use lld on Darwin because it creates thin archives when it detects `llvm-ar`,
-    # which ld64 does not support.
-    (lib.getBin buildPackages.llvmPackages.lld)
-  ];
-
-  postPatch = ''
-    patchShebangs --build tests/bash/testscript
-  '';
-
-  build2ConfigureFlags = [
-    "config.bin.lib=${configSharedStatic enableShared enableStatic}"
-    "config.cc.poptions+=-I${lib.getDev libpkgconf}/include/pkgconf"
-    "config.build2.libpkgconf=true"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -add_rpath "''${!outputLib}/lib" "''${!outputBin}/bin/b"
-  '';
-
-  postFixup = ''
-    substituteInPlace $dev/nix-support/setup-hook \
-      --subst-var-by isTargetDarwin '${toString stdenv.targetPlatform.isDarwin}'
-  '';
-
-  passthru = {
-    bootstrap = build2;
-    inherit configSharedStatic;
-  };
-
-  meta = {
-    homepage = "https://www.build2.org/";
-    description = "Build2 build system";
-    license = lib.licenses.mit;
-    longDescription = ''
-      build2 is an open source (MIT), cross-platform build toolchain
-      that aims to approximate Rust Cargo's convenience for developing
-      and packaging C/C++ projects while providing more depth and
-      flexibility, especially in the build system.
-
-      build2 is a hierarchy of tools consisting of a general-purpose
-      build system, package manager (for package consumption), and
-      project manager (for project development). It is primarily aimed
-      at C/C++ projects as well as mixed-language projects involving
-      one of these languages (see bash and rust modules, for example).
-    '';
-    changelog = "https://git.build2.org/cgit/build2/tree/NEWS";
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      hiro98
-      r-burns
-    ];
-    mainProgram = "b";
-  };
-}
diff --git a/pkgs/development/tools/build-managers/build2/nix-ldflags-sysdirs.patch b/pkgs/development/tools/build-managers/build2/nix-ldflags-sysdirs.patch
deleted file mode 100644
index 4a1013f16e01..000000000000
--- a/pkgs/development/tools/build-managers/build2/nix-ldflags-sysdirs.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/libbuild2/cc/common.cxx b/libbuild2/cc/common.cxx
-index f848003c..0f14f9a5 100644
---- a/libbuild2/cc/common.cxx
-+++ b/libbuild2/cc/common.cxx
-@@ -966,6 +966,17 @@ namespace build2
-     void
-     msvc_extract_library_search_dirs (const strings&, dir_paths&); // msvc.cxx
- 
-+    static strings split (const string& s, const char delim) {
-+      stringstream ss (s);
-+      string item;
-+      strings result;
-+
-+      while (getline (ss, item, delim)) {
-+        result.push_back (item);
-+      }
-+      return result;
-+    }
-+
-     dir_paths common::
-     extract_library_search_dirs (const scope& bs) const
-     {
-@@ -987,8 +998,19 @@ namespace build2
-           msvc_extract_library_search_dirs (v, r);
-         else
-           gcc_extract_library_search_dirs (v, r);
-+
-       };
- 
-+      // NIX_LDFLAGS are implicitly used when linking,
-+      // so its -L flags effectively specify system dirs.
-+      // However, they are only enabled when actually linking and are thus
-+      // not detected by build2, so we need to manually pick them up here.
-+      if (auto s = getenv ("NIX_LDFLAGS")) {
-+        // TODO: do we need more robust args splitting here? e.g. shlex.split
-+        auto args = split (s.value (), ' ');
-+        gcc_extract_library_search_dirs (args, r);
-+      }
-+
-       // Note that the compiler mode options are in sys_lib_dirs.
-       //
-       if (auto l = bs[c_loptions]) extract (*l, c_loptions);
diff --git a/pkgs/development/tools/build-managers/build2/remove-config-store-paths.patch b/pkgs/development/tools/build-managers/build2/remove-config-store-paths.patch
deleted file mode 100644
index 6eeed0eb061b..000000000000
--- a/pkgs/development/tools/build-managers/build2/remove-config-store-paths.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/libbuild2/buildfile
-+++ b/libbuild2/buildfile
-@@ -86,8 +86,11 @@ build2_config_lines = [strings]
- host_config_lines = [strings]
- 
- for l: $regex.replace_lines(                                                   \
-+  $regex.replace_lines(                                                        \
-   $config.save(),                                                              \
-   '^( *(#|(config\.(test[. ]|dist\.|install\.chroot|config\.hermetic))).*|)$', \
-+  [null], return_lines),                                                       \
-+  '^.*'$getenv(NIX_STORE)'/[a-z0-9]{32}-.*$',                                  \
-   [null])
- {
-   build2_config_lines += $l
diff --git a/pkgs/development/tools/build-managers/build2/setup-hook.sh b/pkgs/development/tools/build-managers/build2/setup-hook.sh
deleted file mode 100644
index ba6b616cf417..000000000000
--- a/pkgs/development/tools/build-managers/build2/setup-hook.sh
+++ /dev/null
@@ -1,91 +0,0 @@
-# shellcheck shell=bash
-
-build2ConfigurePhase() {
-    runHook preConfigure
-
-    local flagsArray=(
-        "config.c=$CC"
-        "config.cxx=$CXX"
-        "config.cc.coptions+=-O2"
-        "config.cc.poptions+=-DNDEBUG"
-        "config.install.root=$prefix"
-        "config.install.bin=${!outputBin}/bin"
-        "config.install.doc=${!outputDoc}/share/doc/${shareDocName}"
-        "config.install.exec_root=${!outputBin}"
-        "config.install.include=${!outputInclude}/include"
-        "config.install.lib=${!outputLib}/lib"
-        "config.install.libexec=${!outputLib}/libexec"
-        "config.install.man=${!outputDoc}/share/man"
-        "config.install.sbin=${!outputBin}/sbin"
-        "config.install.bin.mode=755"
-    )
-    concatTo flagsArray build2ConfigureFlags build2ConfigureFlagsArray
-
-    # shellcheck disable=SC2157
-    if [ -n "@isTargetDarwin@" ]; then
-        flagsArray+=("config.bin.ld=ld64-lld")
-        flagsArray+=("config.cc.loptions+=-fuse-ld=lld")
-        flagsArray+=("config.cc.loptions+=-headerpad_max_install_names")
-    fi
-
-    echo 'configure flags' "${flagsArray[@]}"
-
-    b configure "${flagsArray[@]}"
-
-    runHook postConfigure
-}
-
-build2BuildPhase() {
-    runHook preBuild
-
-    local flagsArray=()
-    concatTo flagsArray build2BuildFlags build2BuildFlagsArray
-
-    echo 'build flags' "${flagsArray[@]}"
-    b "${flagsArray[@]}"
-
-    runHook postBuild
-}
-
-build2CheckPhase() {
-    runHook preCheck
-
-    local flagsArray=()
-    concatTo flagsArray build2CheckFlags build2CheckFlags
-
-    echo 'check flags' "${flagsArray[@]}"
-
-    b test "${build2Dir:-.}" "${flagsArray[@]}"
-
-    runHook postCheck
-}
-
-build2InstallPhase() {
-    runHook preInstall
-
-    local flagsArray=()
-    concatTo flagsArray build2InstallFlags build2InstallFlagsArray installTargets
-
-    echo 'install flags' "${flagsArray[@]}"
-    b install "${flagsArray[@]}"
-
-    runHook postInstall
-}
-
-if [ -z "${dontUseBuild2Configure-}" ] && [ -z "${configurePhase-}" ]; then
-    # shellcheck disable=SC2034
-    setOutputFlags=
-    configurePhase=build2ConfigurePhase
-fi
-
-if [ -z "${dontUseBuild2Build-}" ] && [ -z "${buildPhase-}" ]; then
-    buildPhase=build2BuildPhase
-fi
-
-if [ -z "${dontUseBuild2Check-}" ] && [ -z "${checkPhase-}" ]; then
-    checkPhase=build2CheckPhase
-fi
-
-if [ -z "${dontUseBuild2Install-}" ] && [ -z "${installPhase-}" ]; then
-    installPhase=build2InstallPhase
-fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae4b00cdb1d3..85265ba6cb1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5934,11 +5934,6 @@ with pkgs;
 
   black-macchiato = with python3Packages; toPythonApplication black-macchiato;
 
-  build2 = callPackage ../development/tools/build-managers/build2 {
-    # Break cycle by using self-contained toolchain for bootstrapping
-    build2 = buildPackages.callPackage ../development/tools/build-managers/build2/bootstrap.nix { };
-  };
-
   # Dependency of build2, must also break cycle for this
   libbutl = callPackage ../development/libraries/libbutl {
     build2 = build2.bootstrap;
