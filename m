From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixVersions.nix_2_28: remove
Date: Sat, 25 Apr 2026 11:05:37 +0000
Message-ID: <513339.patch.3d85c9981338@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339/commits/3d85c99813382f475f1366c4eb71c01a9d467747
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.28 was the last release packaged with the monolithic
common-meson.nix expression and is no longer maintained upstream.
Drop it together with the now-unused common-meson.nix and nix-perl.nix
helpers and the storeDir/stateDir/confDir plumbing that only fed
that code path.
---
 ci/default.nix                                |   2 +-
 lib/tests/release.nix                         |   1 -
 .../package-management/nix/common-meson.nix   | 274 ------------------
 pkgs/tools/package-management/nix/default.nix |  43 +--
 .../tools/package-management/nix/nix-perl.nix | 107 -------
 pkgs/top-level/all-packages.nix               |   7 +-
 6 files changed, 6 insertions(+), 428 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/common-meson.nix
 delete mode 100644 pkgs/tools/package-management/nix/nix-perl.nix

diff --git a/ci/default.nix b/ci/default.nix
index 2be2a17c6f2c..cb67b18501fd 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -185,7 +185,7 @@ rec {
   };
   parse = pkgs.lib.recurseIntoAttrs {
     nix_latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
-    nix_2_28 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_28; };
+    stable = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.stable; };
     lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
     lix_latest = pkgs.callPackage ./parse.nix { nix = pkgs.lixPackageSets.latest.lix; };
   };
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 54d62f87b3d5..280c88cee66b 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -9,7 +9,6 @@
   pkgsBB ? pkgs.pkgsBuildBuild,
   nix ? pkgs-nixVersions.stable,
   nixVersions ? [
-    pkgs-nixVersions.nix_2_28
     nix
     pkgs-nixVersions.latest
   ],
diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
deleted file mode 100644
index 4a5b765a4131..000000000000
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ /dev/null
@@ -1,274 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  version,
-  suffix ? "",
-  hash ? null,
-  src ? fetchFromGitHub {
-    owner = "NixOS";
-    repo = "nix";
-    rev = version;
-    inherit hash;
-  },
-  patches ? [ ],
-  teams ? [ lib.teams.nix ],
-  self_attribute_name,
-}@args:
-assert (hash == null) -> (src != null);
-{
-  stdenv,
-  bison,
-  boehmgc,
-  boost,
-  brotli,
-  busybox-sandbox-shell,
-  bzip2,
-  callPackage,
-  cmake,
-  curl,
-  doxygen,
-  editline,
-  flex,
-  git,
-  gtest,
-  jq,
-  lib,
-  libarchive,
-  libblake3,
-  libcpuid,
-  libgit2,
-  libsodium,
-  lowdown,
-  lowdown-unsandboxed,
-  toml11,
-  man,
-  meson,
-  ninja,
-  mdbook,
-  nlohmann_json,
-  nixosTests,
-  openssl,
-  perl,
-  python3,
-  pkg-config,
-  rapidcheck,
-  rsync,
-  sqlite,
-  util-linuxMinimal,
-  xz,
-  enableDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  withAWS ? lib.meta.availableOn stdenv.hostPlatform aws-c-common,
-  aws-c-common,
-  aws-sdk-cpp,
-  withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
-  libseccomp,
-
-  confDir,
-  stateDir,
-  storeDir,
-
-  # passthru tests
-  pkgsi686Linux,
-  pkgsStatic,
-  runCommand,
-  pkgs,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nix";
-
-  version = "${version}${suffix}";
-  VERSION_SUFFIX = suffix;
-
-  inherit src patches;
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals enableDocumentation [
-    "man"
-    "doc"
-  ];
-
-  hardeningDisable = [
-    "shadowstack"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
-
-  nativeCheckInputs = [
-    git
-    man
-  ];
-
-  nativeBuildInputs = [
-    bison
-    cmake
-    flex
-    jq
-    meson
-    ninja
-    pkg-config
-    rsync
-  ]
-  ++ lib.optionals enableDocumentation [
-    (lib.getBin lowdown-unsandboxed)
-    mdbook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    util-linuxMinimal
-  ]
-  ++ lib.optionals enableDocumentation [
-    python3
-    doxygen
-  ];
-
-  buildInputs = [
-    boost
-    brotli
-    bzip2
-    curl
-    editline
-    libgit2
-    libsodium
-    lowdown
-    openssl
-    sqlite
-    toml11
-    xz
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "2.26") [
-    libblake3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    libcpuid
-  ]
-  ++ lib.optionals withLibseccomp [
-    libseccomp
-  ]
-  ++ lib.optionals withAWS [
-    aws-sdk-cpp
-  ];
-
-  propagatedBuildInputs = [
-    boehmgc
-    nlohmann_json
-    libarchive
-  ];
-
-  checkInputs = [
-    gtest
-    rapidcheck
-  ];
-
-  postPatch = ''
-    patchShebangs --build tests
-  '';
-
-  preConfigure =
-    # Copy libboost_context so we don't get all of Boost in our closure.
-    # https://github.com/NixOS/nixpkgs/issues/45462
-    lib.optionalString (!enableStatic) ''
-      mkdir -p $out/lib
-      cp -pd ${boost}/lib/{libboost_context*,libboost_thread*,libboost_system*} $out/lib
-      rm -f $out/lib/*.a
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        chmod u+w $out/lib/*.so.*
-        patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib $out/lib/libboost_thread.so.*
-      ''}
-    '';
-
-  dontUseCmakeConfigure = true;
-
-  mesonFlags = [
-    (lib.mesonBool "unit-tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
-    (lib.mesonBool "bindings" false)
-    (lib.mesonOption "libstore:store-dir" storeDir)
-    (lib.mesonOption "libstore:localstatedir" stateDir)
-    (lib.mesonOption "libstore:sysconfdir" confDir)
-    (lib.mesonEnable "libutil:cpuid" stdenv.hostPlatform.isx86_64)
-    (lib.mesonEnable "libstore:seccomp-sandboxing" withLibseccomp)
-    (lib.mesonBool "libstore:embedded-sandbox-shell" (
-      stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
-    ))
-    (lib.mesonBool "doc-gen" enableDocumentation)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    (lib.mesonOption "libstore:sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
-    # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
-  ]
-  ++ lib.optionals (stdenv.cc.isGNU && !enableStatic) [
-    # TODO: do we still need this?
-    # "--enable-lto"
-  ];
-
-  doCheck = true;
-
-  # socket path becomes too long otherwise
-  preInstallCheck =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      export TMPDIR=$NIX_BUILD_TOP
-    ''
-    # See https://github.com/NixOS/nix/issues/5687
-    + lib.optionalString (stdenv.hostPlatform.system == "aarch64-linux") ''
-      echo "exit 0" > tests/functional/flakes/show.sh
-    ''
-    + ''
-      # nixStatic otherwise does not find its man pages in tests.
-      export MANPATH=$man/share/man:$MANPATH
-    '';
-
-  separateDebugInfo = stdenv.hostPlatform.isLinux && !enableStatic;
-
-  passthru = {
-    inherit aws-sdk-cpp boehmgc;
-
-    # TODO:
-    perl-bindings = perl.pkgs.toPerlModule (
-      callPackage ./nix-perl.nix {
-        nix = finalAttrs.finalPackage;
-      }
-    );
-
-    tests = import ./tests.nix {
-      inherit
-        runCommand
-        version
-        src
-        lib
-        stdenv
-        pkgs
-        pkgsi686Linux
-        pkgsStatic
-        nixosTests
-        self_attribute_name
-        ;
-      nix = finalAttrs.finalPackage;
-    };
-  };
-
-  # point 'nix edit' and ofborg at the file that defines the attribute,
-  # not this common file.
-  pos = builtins.unsafeGetAttrPos "version" args;
-  meta = {
-    description = "Powerful package manager that makes package management reliable and reproducible";
-    longDescription = ''
-      Nix is a powerful package manager for Linux and other Unix systems that
-      makes package management reliable and reproducible. It provides atomic
-      upgrades and rollbacks, side-by-side installation of multiple versions of
-      a package, multi-user package management and easy setup of build
-      environments.
-    '';
-    homepage = "https://nixos.org/";
-    license = lib.licenses.lgpl21Plus;
-    inherit teams;
-    platforms = lib.platforms.unix;
-    # Gets stuck in functional-tests in cross-trunk jobset and doesn't timeout
-    # https://hydra.nixos.org/build/298175022
-    # probably https://github.com/NixOS/nix/issues/13042
-    broken = stdenv.hostPlatform.system == "i686-linux" && stdenv.buildPlatform != stdenv.hostPlatform;
-    outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
-    mainProgram = "nix";
-  };
-})
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index de0556356e53..c2c53570d5c5 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -5,30 +5,13 @@
   nixDependencies,
   generateSplicesForMkScope,
   fetchFromGitHub,
-  fetchpatch2,
   runCommand,
   pkgs,
   pkgsi686Linux,
   pkgsStatic,
   nixosTests,
-
-  storeDir ? "/nix/store",
-  stateDir ? "/nix/var",
-  confDir ? "/etc",
 }:
 let
-  # Called for Nix == 2.28. Transitional until we always use
-  # per-component packages.
-  commonMeson =
-    args:
-    nixDependencies.callPackage (import ./common-meson.nix ({ inherit lib fetchFromGitHub; } // args)) {
-      inherit
-        storeDir
-        stateDir
-        confDir
-        ;
-    };
-
   # Intentionally does not support overrideAttrs etc
   # Use only for tests that are about the package relation to `pkgs` and/or NixOS.
   addTestsShallowly =
@@ -135,34 +118,15 @@ let
     stdenv.system == "aarch64-darwin"
   ) ./patches/skip-flaky-darwin-tests.patch;
 
-  # Lowdown 3.0 compatibility patch for nix 2.31–2.33; fetched from the
-  # upstream backport (same diff on every maintenance branch after
-  # fetchpatch strips metadata).  Nix 2.34.4+ and the git snapshot
-  # already include the fix in their tagged source.
-  lowdown30Patch = pkgs.fetchpatch {
-    name = "nix-lowdown-3.0-support.patch";
-    url = "https://github.com/NixOS/nix/commit/472c35c561bd9e8db1465e0677f1efe2cb88c568.patch";
-    hash = "sha256-ZCQgI/euBN8t9rgdCsGRgrcEWG3T5MUc+bQc4tIcHuI=";
-  };
-
-  # Lowdown 3.0 compatibility patch for nix 2.28 and 2.30, which have a
-  # different markdown.cc layout (no LOWDOWN_TERM_NORELLINK branch) and
-  # never received an upstream backport.
+  # Lowdown 3.0 compatibility patch for nix 2.30, which has a different
+  # markdown.cc layout (no LOWDOWN_TERM_NORELLINK branch) and never
+  # received an upstream backport.
   lowdown30PatchOld = ./patches/lowdown-3.0-compat-2.28-2.30.patch;
 in
 lib.makeExtensible (
   self:
   (
     {
-      nix_2_28 = commonMeson {
-        version = "2.28.6";
-        hash = "sha256-jg2YDTFt8CY4kMg4ha3UK5C+mQY+Zg67nwNy+CmTk5w=";
-        self_attribute_name = "nix_2_28";
-        patches = patches_common ++ [
-          lowdown30PatchOld
-        ];
-      };
-
       nixComponents_2_30 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
           version = "2.30.4";
@@ -251,6 +215,7 @@ lib.makeExtensible (
         nix_2_26 = throw "nix_2_26 has been removed. use nix_2_31.";
         nix_2_27 = throw "nix_2_27 has been removed. use nix_2_31.";
         nix_2_25 = throw "nix_2_25 has been removed. use nix_2_31.";
+        nix_2_28 = throw "nix_2_28 has been removed. use nix_2_31.";
         nix_2_29 = throw "nix_2_29 has been removed. use nix_2_31.";
         nix_2_32 = throw "nix_2_32 has been removed. use nix_2_34.";
         nix_2_33 = throw "nix_2_33 has been removed. use nix_2_34.";
diff --git a/pkgs/tools/package-management/nix/nix-perl.nix b/pkgs/tools/package-management/nix/nix-perl.nix
deleted file mode 100644
index 828255f5453a..000000000000
--- a/pkgs/tools/package-management/nix/nix-perl.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  stdenv,
-  lib,
-  perl,
-  pkg-config,
-  curl,
-  nix,
-  libsodium,
-  boost,
-  autoreconfHook,
-  autoconf-archive,
-  xz,
-  meson,
-  ninja,
-  bzip2,
-  libarchive,
-}:
-
-let
-  atLeast223 = lib.versionAtLeast nix.version "2.23";
-  atLeast224 = lib.versionAtLeast nix.version "2.24";
-  atLeast226 = lib.versionAtLeast nix.version "2.26";
-
-  mkConfigureOption =
-    {
-      mesonOption,
-      autoconfOption,
-      value,
-    }:
-    let
-      setFlagTo =
-        if atLeast223 then lib.mesonOption mesonOption else lib.withFeatureAs true autoconfOption;
-    in
-    setFlagTo value;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nix-perl";
-  inherit (nix) version src;
-
-  postUnpack = "sourceRoot=$sourceRoot/${lib.optionalString atLeast224 "src"}/perl";
-
-  # TODO: Remove this once the nix build also uses meson
-  postPatch = lib.optionalString (atLeast224 && lib.versionOlder nix.version "2.27") ''
-    substituteInPlace lib/Nix/Store.xs \
-      --replace-fail 'config-util.hh' 'nix/config.h' \
-      --replace-fail 'config-store.hh' 'nix/config.h'
-  '';
-
-  buildInputs = [
-    boost
-    bzip2
-    curl
-    libsodium
-    nix
-    perl
-    xz
-  ]
-  ++ lib.optional atLeast226 libarchive;
-
-  # Not cross-safe since Nix checks for curl/perl via
-  # NEED_PROG/find_program, but both seem to be needed at runtime
-  # as well.
-  nativeBuildInputs = [
-    pkg-config
-    perl
-    curl
-  ]
-  ++ (
-    if atLeast223 then
-      [
-        meson
-        ninja
-      ]
-    else
-      [
-        autoconf-archive
-        autoreconfHook
-      ]
-  );
-
-  # `perlPackages.Test2Harness` is marked broken for Darwin
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  nativeCheckInputs = [
-    perl.pkgs.Test2Harness
-  ];
-
-  ${if atLeast223 then "mesonFlags" else "configureFlags"} = [
-    (mkConfigureOption {
-      mesonOption = "dbi_path";
-      autoconfOption = "dbi";
-      value = "${perl.pkgs.DBI}/${perl.libPrefix}";
-    })
-    (mkConfigureOption {
-      mesonOption = "dbd_sqlite_path";
-      autoconfOption = "dbd-sqlite";
-      value = "${perl.pkgs.DBDSQLite}/${perl.libPrefix}";
-    })
-  ]
-  ++ lib.optionals atLeast223 [
-    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
-  ];
-
-  preConfigure = "export NIX_STATE_DIR=$TMPDIR";
-
-  passthru = { inherit perl; };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca575294d8bc..1ba48c03fa67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11833,12 +11833,7 @@ with pkgs;
     callPackage ../tools/package-management/nix/dependencies-scope.nix { }
   );
 
-  nixVersions = recurseIntoAttrs (
-    callPackage ../tools/package-management/nix {
-      storeDir = config.nix.storeDir or "/nix/store";
-      stateDir = config.nix.stateDir or "/nix/var";
-    }
-  );
+  nixVersions = recurseIntoAttrs (callPackage ../tools/package-management/nix { });
 
   nix = nixVersions.stable;
 
