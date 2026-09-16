From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hydra: 0-unstable-2026-03-16 -> 0-unstable-2026-09-09
Date: Wed, 16 Sep 2026 07:14:47 +0000
Message-ID: <563797.patch.bbcc151aa797@nixpkgs.nixlore.dev>
In-Reply-To: <563797@nixpkgs.nixlore.dev>
References: <563797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563797/commits/bbcc151aa79726c1fe126e9708f3525a9bb2a733
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's queue runner and evaluator have been rewritten in Rust and moved
into their own subprojects, so this package is now just the Perl web
application and its data files. The C++ toolchain along with libpqxx,
boost and prometheus-cpp are gone with them.

Nix dropped its Perl bindings in 2.35 and Hydra took over maintaining
them, so nix-perl is built here from the same source tree.

Upstream pins Nix 2.35 again, which lets the nix-eval-jobs override go.

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01WXgarR6c1r5vvR3FSAUGjP
---
 pkgs/by-name/hy/hydra/nix-perl.nix |  74 +++++++++
 pkgs/by-name/hy/hydra/package.nix  | 250 ++++++++++++-----------------
 2 files changed, 180 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/hy/hydra/nix-perl.nix

diff --git a/pkgs/by-name/hy/hydra/nix-perl.nix b/pkgs/by-name/hy/hydra/nix-perl.nix
new file mode 100644
index 000000000000..37260bc71c80
--- /dev/null
+++ b/pkgs/by-name/hy/hydra/nix-perl.nix
@@ -0,0 +1,74 @@
+# Nix's Perl bindings. They were dropped from Nix itself in 2.35 and are now
+# maintained in the Hydra repository:
+# https://github.com/NixOS/hydra/commit/1dd13469091cd25656cfa0db4b8a353c1a2c26e7
+{
+  lib,
+  stdenv,
+  src,
+  meson,
+  ninja,
+  nix-store,
+  perl,
+  perlPackages,
+  pkg-config,
+}:
+perl.pkgs.toPerlModule (
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "nix-perl";
+    inherit (nix-store) version;
+    inherit src;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    sourceRoot = "${finalAttrs.src.name}/subprojects/nix-perl";
+
+    nativeBuildInputs = [
+      meson
+      ninja
+      perl
+      pkg-config
+    ];
+
+    buildInputs = [
+      nix-store
+      # We compile against perl's CORE headers, which `#include <crypt.h>` from
+      # the `libxcrypt` perl propagates.
+      perl
+      perlPackages.DBDSQLite
+      perlPackages.DBI
+    ];
+
+    preConfigure = ''
+      echo ${finalAttrs.version} > .version
+    ''
+    # Upstream's `meson.build` compiles `Store.xs` against perl's `CORE` headers but without perl's
+    # own `ccflags`.
+    # Some of those (e.g. `-DNO_POSIX_2008_LOCALE` on Darwin) change the layout of
+    # `PerlInterpreter`, so the module then fails the XS handshake on load.
+    + ''
+      export NIX_CFLAGS_COMPILE+=" $(perl -MConfig -e 'print join " ", grep { /^-D/ } split " ", $Config{ccflags}')"
+    '';
+
+    mesonBuildType = "release";
+
+    mesonFlags = [
+      (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+    ];
+
+    mesonCheckFlags = [ "--print-errorlogs" ];
+
+    doCheck = true;
+
+    nativeCheckInputs = [
+      perlPackages.Test2Harness
+    ];
+
+    meta = {
+      description = "Perl bindings for the Nix store, as maintained in the Hydra repository";
+      homepage = "https://github.com/NixOS/hydra";
+      license = lib.licenses.lgpl21Plus;
+      platforms = lib.platforms.unix;
+    };
+  })
+)
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 6574c94923b3..ce297c9b7ea1 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -1,77 +1,72 @@
 {
   stdenv,
   lib,
+  callPackage,
+  fetchFromGitHub,
   nixVersions,
+  nix-eval-jobs,
+  nixosTests,
   perlPackages,
   buildEnv,
+  unstableGitUpdater,
+
   makeWrapper,
+  mdbook,
+  meson,
+  ninja,
+  nukeReferences,
   unzip,
-  pkg-config,
-  libpqxx,
-  top-git,
-  mercurial,
-  darcs,
-  subversion,
-  breezy,
-  openssl,
+
   bzip2,
-  libxslt,
   perl,
-  postgresql,
-  prometheus-cpp,
-  nukeReferences,
-  git,
-  nlohmann_json,
-  openssh,
-  openldap,
-  gnused,
+  pixz,
+
   coreutils,
   findutils,
+  gnused,
+  gnutar,
   gzip,
+  openssh,
   xz,
-  gnutar,
-  rpm,
-  dpkg,
+
+  breezy,
+  darcs,
+  gitMinimal,
+  mercurial,
+  subversion,
+  top-git,
+
   cdrkit,
-  pixz,
-  boost,
-  mdbook,
-  foreman,
-  python3,
-  netcat,
-  cacert,
-  glibcLocales,
-  meson,
-  ninja,
-  nix-eval-jobs,
-  fetchFromGitHub,
-  nixosTests,
-  unstableGitUpdater,
+  dpkg,
+  rpm,
 }:
 
 let
-  # Need these pins until we bump past https://github.com/NixOS/hydra/pull/1828
-  nix = nixVersions.nix_2_34;
-  nixEvalJobsVersion = "2.34.3";
-  nix-eval-jobs_2_34 =
-    (nix-eval-jobs.override {
-      nixComponents = nixVersions.nixComponents_2_34;
-    }).overrideAttrs
-      {
-        version = nixEvalJobsVersion;
-        src = fetchFromGitHub {
-          owner = "NixOS";
-          repo = "nix-eval-jobs";
-          tag = "v${nixEvalJobsVersion}";
-          hash = "sha256-YaVQAgBxWbUBFHXLBLzdUyVvuA/DDw80SEnn9iq0Veo=";
-        };
-      };
+  # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
+  nixComponents = nixVersions.nixComponents_2_35;
+
+  version = "0-unstable-2026-09-09";
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = "hydra";
+    rev = "1d1d8b1c6fdc08444a514f383b291228f19d72d8";
+    hash = "sha256-wbPw1mlCrZODGxWFSXkOjCtKRWYeZYcs/W24yay3tKM=";
+  };
+
+  nix-perl = callPackage ./nix-perl.nix {
+    inherit src;
+    inherit (nixComponents) nix-store;
+  };
 
   perlDeps = buildEnv {
     name = "hydra-perl-deps";
-    paths =
-      with perlPackages;
-      lib.closePropagation [
+    paths = lib.closePropagation (
+      [
+        gitMinimal
+        nix-perl
+      ]
+      ++ (with perlPackages; [
         AuthenSASL
         CatalystActionREST
         CatalystAuthenticationStoreDBIxClass
@@ -84,21 +79,20 @@ let
         CatalystPluginSessionStateCookie
         CatalystPluginSessionStoreFastMmap
         CatalystPluginStackTrace
-        CatalystRuntime
         CatalystTraitForRequestProxyBase
         CatalystViewDownload
         CatalystViewJSON
         CatalystViewTT
-        CatalystXScriptServerStarman
         CatalystXRoleApplicator
+        CatalystXScriptServerStarman
         CryptPassphrase
         CryptPassphraseArgon2
         CryptRandPasswd
+        DataDump
+        DateTime
         DBDPg
         DBDSQLite
         DBIxClassHelpers
-        DataDump
-        DateTime
         DigestSHA1
         EmailMIME
         EmailSender
@@ -122,11 +116,10 @@ let
         NumberBytesHuman
         PadWalker
         ParallelForkManager
-        PerlCriticCommunity
         PrometheusTinyShared
         ReadonlyX
-        SQLSplitStatement
         SetScalar
+        SQLSplitStatement
         Starman
         StringCompareConstantTime
         SysHostnameLong
@@ -136,140 +129,109 @@ let
         TestPostgreSQL
         TextDiff
         TextTable
-        UUID4Tiny
+        URIdb
+        UUIDURandom
         XMLSimple
         YAML
-        (nix.libs.nix-perl-bindings or nix.perl-bindings or null)
-        git
-      ];
+      ])
+    );
   };
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
-  version = "0-unstable-2026-03-16";
+  inherit version src;
   # nixpkgs-update: no auto update
 
-  src = fetchFromGitHub {
-    owner = "NixOS";
-    repo = "hydra";
-    rev = "a40d42862da88cce78a27dd594e1484a034aac4d";
-    hash = "sha256-8pttLK/JQiUL6EXJfjBtBggiLw+769JdQGrpM7klXdg=";
-  };
+  sourceRoot = "${finalAttrs.src.name}/subprojects/hydra";
 
   outputs = [
     "out"
     "doc"
   ];
 
-  buildInputs = [
-    unzip
-    libpqxx
-    top-git
-    mercurial
-    darcs
-    subversion
-    breezy
-    openssl
-    bzip2
-    libxslt
-    nix
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    mdbook
+    meson
+    ninja
+    nukeReferences
+    perl
     perlDeps
+    unzip
+  ];
+
+  buildInputs = [
     perl
-    pixz
-    boost
-    nlohmann_json
-    prometheus-cpp
+    perlDeps
   ];
 
   hydraPath = lib.makeBinPath (
     [
-      subversion
-      openssh
-      nix
-      nix-eval-jobs_2_34
+      breezy
+      bzip2
       coreutils
+      darcs
       findutils
-      pixz
-      gzip
-      bzip2
-      xz
+      gitMinimal
+      gnused
       gnutar
-      unzip
-      git
-      top-git
+      gzip
       mercurial
-      darcs
-      gnused
-      breezy
+      nix-eval-jobs
+      nixComponents.nix-cli
+      openssh
+      pixz
+      subversion
+      top-git
+      unzip
+      xz
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      rpm
-      dpkg
       cdrkit
+      dpkg
+      rpm
     ]
   );
 
-  nativeBuildInputs = [
-    meson
-    ninja
-    makeWrapper
-    pkg-config
-    mdbook
-    nukeReferences
-  ];
-
-  nativeCheckInputs = [
-    cacert
-    foreman
-    glibcLocales
-    python3
-    netcat
-    nix-eval-jobs_2_34
-    openldap
-    postgresql
-  ];
-
-  env = {
-    OPENLDAP_ROOT = openldap;
-  };
-
-  shellHook = ''
-    PATH=$(pwd)/src/script:$(pwd)/src/hydra-queue-runner:$(pwd)/src/hydra-evaluator:$PATH
-    PERL5LIB=$(pwd)/src/lib:$PERL5LIB;
-  '';
-
   mesonBuildType = "release";
 
   postPatch = ''
     patchShebangs .
   '';
 
-  preCheck = ''
-    export LOGNAME=''${LOGNAME:-foo}
-    # set $HOME for bzr so it can create its trace file
-    export HOME=$(mktemp -d)
+  # Tests live in subprojects/hydra-tests and need PostgreSQL plus the Rust
+  # daemons. Covered by nixosTests.hydra instead.
+  doCheck = false;
+
+  # subprojects/hydra-manual is a separate meson project upstream.
+  postBuild = ''
+    mdbook build ../../hydra-manual -d "$NIX_BUILD_TOP/manual"
   '';
 
   postInstall = ''
-    mkdir -p $out/nix-support
+    mkdir -p $doc/share/doc/hydra $out/nix-support
+    cp -r $NIX_BUILD_TOP/manual/. $doc/share/doc/hydra
+    echo "doc manual $doc/share/doc/hydra" >> $out/nix-support/hydra-build-products
+
     for i in $out/bin/*; do
         read -n 4 chars < $i
         if [[ $chars =~ ELF ]]; then continue; fi
         wrapProgram $i \
             --prefix PERL5LIB ':' "$out/libexec/hydra/lib:${perlPackages.makePerlPath [ perlDeps ]}" \
-            --prefix PATH ':' $out/bin:$hydraPath \
+            --prefix PATH ':' "$out/bin:$hydraPath" \
             --set-default HYDRA_RELEASE ${finalAttrs.version} \
             --set HYDRA_HOME $out/libexec/hydra \
-            --set NIX_RELEASE ${nix.name or "unknown"} \
-            --set NIX_EVAL_JOBS_RELEASE ${nix-eval-jobs_2_34.name or "unknown"}
+            --set NIX_RELEASE ${nixComponents.nix-cli.name or "unknown"} \
+            --set NIX_EVAL_JOBS_RELEASE ${nix-eval-jobs.name or "unknown"}
     done
   '';
 
-  doCheck = true;
-
   passthru = {
-    inherit nix perlDeps;
+    inherit nix-perl perlDeps;
+    nix = nixComponents.nix-cli;
     tests = { inherit (nixosTests) hydra; };
     updateScript = unstableGitUpdater { };
   };
@@ -277,7 +239,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Nix-based continuous build system";
     homepage = "https://nixos.org/hydra";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       conni2461
