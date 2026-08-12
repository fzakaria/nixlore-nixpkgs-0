From: "Christopher Harrison" <christopher.harrison@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] chickenPackages: build CHICKEN 5 and 6 from shared expressions
Date: Wed, 12 Aug 2026 22:13:35 +0000
Message-ID: <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047/commits/2311b62b342e77f1969cfea4b54038384f7ded8e
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CHICKEN 6 set was added as a copy of the CHICKEN 5 one, following the
existing 4-vs-5 split, but the two releases only really differ in the
compiler's version, its egg binary version, and the egg channel their eggs
come from.  Everything else -- the compiler derivation, the egg builder, the
scope that ties them together, the egg metadata reader and the script that
generates the egg set -- now lives in common/, and each release directory
keeps only what is genuinely per release: deps.toml, overrides.nix, and the
arguments in default.nix.

CHICKEN 4 is left alone.  It predates deps.toml and update.sh, it patches and
regenerates the compiler's own sources, and it is no longer supported
upstream, so it has little to share.

Aligning the two expressions changes the CHICKEN 5 compiler derivation:

  - The bootstrap stage is gone.  Building a throwaway compiler and rebuilding
    with it is a leftover of the CHICKEN 4 expression, which patches Scheme
    sources and therefore needs a working CHICKEN to regenerate the C files.
    CHICKEN 5 needs no patch and its tarball ships the generated C files.

  - checkTarget is set, so the test suite now actually runs.  The generic
    check phase probes for a target with a bare `make`, which fails here
    because PLATFORM is only given in makeFlags, so the suite was silently
    skipped.  It passes: 76 sections, in 12 minutes, with the two tests the
    expression disables in postPatch still disabled.

  - dontConfigure is set.  CHICKEN 5 has no configure script at all, so this
    is a no-op for it; it is CHICKEN 6, whose hand-written configure rejects
    the options stdenv passes, that needs it.

  - The setup hook is generated from the binary version with replaceVars,
    rather than kept as one copy per release.

The egg builder gains the CHICKEN 6 egg cache export, which is harmless for
CHICKEN 5, and loses an unused binding.  As @DerGuteMoritz notes in review,
the export only needs doing once: the install phase runs in the same shell as
the build phase.

Every CHICKEN 5 egg therefore rebuilds, with no expected change to what they
contain.

Sharing the expression also shares its meta, so Xophmeister, who added the
CHICKEN 6 set, is now listed as a maintainer of CHICKEN 5 as well.

Assisted-by: Claude Code (claude-opus-5[1m])
---
 doc/languages-frameworks/chicken.section.md   |  19 +--
 .../compilers/chicken/5/chicken.nix           | 101 ---------------
 .../compilers/chicken/5/default.nix           | 115 ++++-------------
 .../compilers/chicken/5/eggDerivation.nix     |  92 --------------
 .../compilers/chicken/5/read-egg.scm          |  43 -------
 .../compilers/chicken/5/setup-hook.sh         |   6 -
 .../development/compilers/chicken/5/update.sh |  15 ---
 .../compilers/chicken/6/chicken.nix           | 105 ----------------
 .../compilers/chicken/6/default.nix           | 102 +++------------
 .../compilers/chicken/6/eggDerivation.nix     | 103 ---------------
 .../compilers/chicken/6/read-egg.scm          |  43 -------
 .../compilers/chicken/6/setup-hook.sh         |   6 -
 .../development/compilers/chicken/6/update.sh |  15 ---
 .../compilers/chicken/common/chicken.nix      | 118 ++++++++++++++++++
 .../compilers/chicken/common/default.nix      | 107 ++++++++++++++++
 .../chicken/common/eggDerivation.nix          | 108 ++++++++++++++++
 .../compilers/chicken/common/read-egg.scm     |  43 +++++++
 .../compilers/chicken/common/setup-hook.sh    |   6 +
 .../compilers/chicken/common/update.sh        |  32 +++++
 19 files changed, 466 insertions(+), 713 deletions(-)
 delete mode 100644 pkgs/development/compilers/chicken/5/chicken.nix
 delete mode 100644 pkgs/development/compilers/chicken/5/eggDerivation.nix
 delete mode 100644 pkgs/development/compilers/chicken/5/read-egg.scm
 delete mode 100644 pkgs/development/compilers/chicken/5/setup-hook.sh
 delete mode 100755 pkgs/development/compilers/chicken/5/update.sh
 delete mode 100644 pkgs/development/compilers/chicken/6/chicken.nix
 delete mode 100644 pkgs/development/compilers/chicken/6/eggDerivation.nix
 delete mode 100644 pkgs/development/compilers/chicken/6/read-egg.scm
 delete mode 100644 pkgs/development/compilers/chicken/6/setup-hook.sh
 delete mode 100755 pkgs/development/compilers/chicken/6/update.sh
 create mode 100644 pkgs/development/compilers/chicken/common/chicken.nix
 create mode 100644 pkgs/development/compilers/chicken/common/default.nix
 create mode 100644 pkgs/development/compilers/chicken/common/eggDerivation.nix
 create mode 100644 pkgs/development/compilers/chicken/common/read-egg.scm
 create mode 100644 pkgs/development/compilers/chicken/common/setup-hook.sh
 create mode 100755 pkgs/development/compilers/chicken/common/update.sh

diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index 2c72fda8c1d9..f93b2b0199e0 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -23,6 +23,11 @@ attrset of eggs published for that release. Note that upstream has not ported
 every egg to CHICKEN 6 yet, so `chickenPackages_6.chickenEggs` is considerably
 smaller than its CHICKEN 5 counterpart.
 
+CHICKEN 5 and 6 are built from the same expressions, in
+`pkgs/development/compilers/chicken/common/`; the release directories next to
+it hold only what differs between releases, which is the compiler's version and
+its egg set. CHICKEN 4 predates that arrangement and stands on its own.
+
 ## Using Eggs {#sec-chicken-using}
 
 Eggs described in Nixpkgs are available inside the
@@ -47,13 +52,13 @@ variables `CHICKEN_INCLUDE_PATH` and `CHICKEN_REPOSITORY_PATH`.
 
 For CHICKEN 5 and 6, the egg set is generated from upstream's list of latest
 egg releases, so there is no list of eggs to curate in Nixpkgs: every egg
-published for that release is included. The generated metadata lives in
-`deps.toml` alongside the compiler, and is regenerated by running the
-`update.sh` script in the same directory:
+published for that release is included. The generated metadata lives in the
+release directory's `deps.toml`, and is regenerated by running the shared
+`update.sh` script with the release to update:
 
 ```
-$ cd pkgs/development/compilers/chicken/6/
-$ ./update.sh
+$ cd pkgs/development/compilers/chicken/common/
+$ ./update.sh 6
 ```
 
 This clones upstream's `eggs-<major>-latest` repository, prefetches each egg
@@ -61,8 +66,8 @@ tarball and converts the egg metadata into `deps.toml`. Do not edit
 `deps.toml` by hand.
 
 Eggs that need extra native dependencies or other fixups are patched up in
-`overrides.nix` in the same directory; the entries there are keyed by egg name
-and applied automatically by `eggDerivation`.
+`overrides.nix` in the release directory; the entries there are keyed by egg
+name and applied automatically by `eggDerivation`.
 
 ## Adding Eggs {#sec-chicken-adding-eggs}
 
diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
deleted file mode 100644
index 7df46bcebe8b..000000000000
--- a/pkgs/development/compilers/chicken/5/chicken.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  darwin,
-  bootstrap-chicken ? null,
-  testers,
-}:
-
-let
-  platform =
-    with stdenv.hostPlatform;
-    if isDarwin then
-      "macosx"
-    else if isCygwin then
-      "cygwin"
-    else if (isFreeBSD || isOpenBSD) then
-      "bsd"
-    else if isSunOS then
-      "solaris"
-    else
-      "linux"; # Should be a sane default
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "chicken";
-  version = "5.4.0";
-
-  binaryVersion = 11;
-
-  src = fetchurl {
-    url = "https://code.call-cc.org/releases/${finalAttrs.version}/chicken-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-PF1KphwRZ79tm/nq+JHadjC6n188Fb8JUVpwOb/N7F8=";
-  };
-
-  # Disable two broken tests: "static link" and "linking tests"
-  postPatch = ''
-    sed -i tests/runtests.sh -e "/static link/,+4 { s/^/# / }"
-    sed -i tests/runtests.sh -e "/linking tests/,+11 { s/^/# / }"
-  '';
-
-  setupHook = lib.optional (bootstrap-chicken != null) ./setup-hook.sh;
-
-  makeFlags = [
-    "PLATFORM=${platform}"
-    "PREFIX=$(out)"
-    "C_COMPILER=$(CC)"
-    "CXX_COMPILER=$(CXX)"
-  ]
-  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-    "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
-    "LINKER_OPTIONS=-headerpad_max_install_names"
-    "POSTINSTALL_PROGRAM=install_name_tool"
-  ])
-  ++ (lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "HOSTSYSTEM=${stdenv.hostPlatform.config}"
-    "TARGET_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
-    "TARGET_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
-  ]);
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    darwin.autoSignDarwinBinariesHook
-  ];
-
-  buildInputs = lib.optionals (bootstrap-chicken != null) [
-    bootstrap-chicken
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  postCheck = ''
-    ./csi -R chicken.pathname -R chicken.platform \
-       -p "(assert (equal? \"${toString finalAttrs.binaryVersion}\" (pathname-file (car (repository-path)))))"
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "csi -version";
-  };
-
-  meta = {
-    homepage = "https://call-cc.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      corngood
-      nagy
-      konst-aa
-    ];
-    platforms = lib.platforms.unix;
-    description = "Portable compiler for the Scheme programming language";
-    longDescription = ''
-      CHICKEN is a compiler for the Scheme programming language.
-      CHICKEN produces portable and efficient C, supports almost all
-      of the R5RS Scheme language standard, and includes many
-      enhancements and extensions. CHICKEN runs on Linux, macOS,
-      Windows, and many Unix flavours.
-    '';
-  };
-})
diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index 24af7d891055..a92957e4aee7 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -1,94 +1,31 @@
-{
-  lib,
-  newScope,
-  fetchurl,
-}:
-let
-  # Some eggs mistakenly declare dependencies on modules which are part of chicken itself and thus
-  # need not (and cannot) be installed as eggs. Instead of marking such eggs as broken, we remove
-  # these invalid dependencies.
+{ callPackage }:
+
+(callPackage ../common {
+  version = "5.4.0";
+  hash = "sha256-PF1KphwRZ79tm/nq+JHadjC6n188Fb8JUVpwOb/N7F8=";
+  binaryVersion = 11;
+
+  # Disable two broken tests: "static link" and "linking tests"
+  postPatch = ''
+    sed -i tests/runtests.sh -e "/static link/,+4 { s/^/# / }"
+    sed -i tests/runtests.sh -e "/linking tests/,+11 { s/^/# / }"
+  '';
+
+  depsFile = ./deps.toml;
+  overridesFile = ./overrides.nix;
+
+  # cond-expand shows up because read-egg.scm flattens conditional dependency
+  # forms to their head.
   invalidDependencies = [
     "srfi-4"
     "cond-expand"
     "http-curl"
   ];
-in
-lib.makeScope newScope (self: {
-
-  fetchegg =
-    {
-      pname,
-      version,
-      sha256,
-      ...
-    }:
-    fetchurl {
-      inherit sha256;
-      url = "https://code.call-cc.org/egg-tarballs/5/${pname}/${pname}-${version}.tar.gz";
-    };
-
-  eggDerivation = self.callPackage ./eggDerivation.nix { };
-
-  chicken = self.callPackage ./chicken.nix {
-    bootstrap-chicken = self.chicken.override { bootstrap-chicken = null; };
-  };
-
-  chickenEggs = lib.recurseIntoAttrs (
-    lib.makeScope self.newScope (
-      eggself:
-      (lib.mapAttrs (
-        pname:
-        eggData@{
-          version,
-          synopsis,
-          dependencies,
-          license,
-          ...
-        }:
-        self.eggDerivation {
-          inherit pname version;
-          src = self.fetchegg (eggData // { inherit pname; });
-          buildInputs = map (x: eggself.${x}) (lib.subtractLists invalidDependencies dependencies);
-          meta.homepage = "https://wiki.call-cc.org/eggref/5/${pname}";
-          meta.description = synopsis;
-          meta.license =
-            (
-              lib.licenses
-              // {
-                "agpl" = lib.licenses.agpl3Only;
-                "artistic" = lib.licenses.artistic2;
-                "bsd" = lib.licenses.bsd3;
-                "bsd-0-clause" = lib.licenses.bsd0;
-                "bsd-1-clause" = lib.licenses.bsd1;
-                "bsd-2-clause" = lib.licenses.bsd2;
-                "bsd-3" = lib.licenses.bsd3;
-                "bsd-3-clause" = lib.licenses.bsd3;
-                "gpl" = lib.licenses.gpl3Only;
-                "gpl-2" = lib.licenses.gpl2Only;
-                "gplv2" = lib.licenses.gpl2Only;
-                "gpl-3" = lib.licenses.gpl3Only;
-                "gpl-3.0" = lib.licenses.gpl3Only;
-                "gplv3" = lib.licenses.gpl3Only;
-                "lgpl" = lib.licenses.lgpl3Only;
-                "lgpl-2" = lib.licenses.lgpl2Only;
-                "lgpl-2.0+" = lib.licenses.lgpl2Plus;
-                "lgpl-2.1" = lib.licenses.lgpl21Only;
-                "lgpl-2.1-or-later" = lib.licenses.lgpl21Plus;
-                "lgpl-3" = lib.licenses.lgpl3Only;
-                "lgplv3" = lib.licenses.lgpl3Only;
-                "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
-                "public-domain" = lib.licenses.publicDomain;
-                "srfi" = lib.licenses.bsd3;
-                "unicode" = lib.licenses.ucd;
-                "unknown" = lib.licenses.free;
-                "zlib-acknowledgement" = lib.licenses.zlib;
-              }
-            ).${license} or license;
-        }
-      ) (lib.importTOML ./deps.toml))
-    )
-  );
-
-  egg2nix = self.callPackage ./egg2nix.nix { };
-
-})
+}).overrideScope
+  (
+    final: prev: {
+      # egg2nix generates the hand-curated CHICKEN 4 egg set, but is itself a
+      # CHICKEN 5 program.
+      egg2nix = final.callPackage ./egg2nix.nix { };
+    }
+  )
diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
deleted file mode 100644
index dcb8e8dbd6f4..000000000000
--- a/pkgs/development/compilers/chicken/5/eggDerivation.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  callPackage,
-  lib,
-  stdenv,
-  chicken,
-  makeWrapper,
-}:
-{
-  src,
-  buildInputs ? [ ],
-  chickenInstallFlags ? [ ],
-  cscOptions ? [ ],
-  ...
-}@args:
-
-let
-  nameVersionAssertion =
-    pred: lib.assertMsg pred "either name or both pname and version must be given";
-  pname =
-    if args ? pname then
-      assert nameVersionAssertion (!args ? name && args ? version);
-      args.pname
-    else
-      assert nameVersionAssertion (args ? name && !args ? version);
-      lib.getName args.name;
-  version = if args ? version then args.version else lib.getVersion args.name;
-  name = if args ? name then args.name else "${args.pname}-${args.version}";
-  overrides = callPackage ./overrides.nix { };
-  override = if builtins.hasAttr pname overrides then builtins.getAttr pname overrides else lib.id;
-in
-(stdenv.mkDerivation (
-  {
-    pname = "chicken-${pname}";
-    inherit version;
-    propagatedBuildInputs = buildInputs;
-    nativeBuildInputs = [
-      chicken
-      makeWrapper
-    ];
-    buildInputs = [ chicken ];
-
-    strictDeps = true;
-
-    env = {
-      CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
-    }
-    // (args.env or { });
-
-    buildPhase = ''
-      runHook preBuild
-      chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      export CHICKEN_INSTALL_PREFIX=$out
-      export CHICKEN_INSTALL_REPOSITORY=$out/lib/chicken/${toString chicken.binaryVersion}
-      chicken-install -cached -host ${lib.escapeShellArgs chickenInstallFlags}
-
-      # Patching generated .egg-info instead of original .egg to work around https://bugs.call-cc.org/ticket/1855
-      csi -e "(write (cons '(version \"${version}\") (read)))" < "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info" > "${pname}.egg-info.new"
-      mv "${pname}.egg-info.new" "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info"
-
-      for f in $out/bin/*
-      do
-        wrapProgram $f \
-          --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
-          --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
-          --prefix PATH : "$out/bin:${chicken}/bin:$CHICKEN_REPOSITORY_PATH"
-      done
-
-      runHook postInstall
-    '';
-
-    dontConfigure = true;
-
-    meta = {
-      inherit (chicken.meta) platforms;
-    }
-    // args.meta or { };
-  }
-  // removeAttrs args [
-    "name"
-    "pname"
-    "version"
-    "buildInputs"
-    "meta"
-  ]
-)).overrideAttrs
-  override
diff --git a/pkgs/development/compilers/chicken/5/read-egg.scm b/pkgs/development/compilers/chicken/5/read-egg.scm
deleted file mode 100644
index b5e3d5c3d05a..000000000000
--- a/pkgs/development/compilers/chicken/5/read-egg.scm
+++ /dev/null
@@ -1,43 +0,0 @@
-(import (chicken process-context)
-        (chicken format)
-        (chicken string))
-
-(define env-var get-environment-variable)
-(define ref alist-ref)
-
-(define egg (read))
-
-(printf "[~A]\n" (env-var "EGG_NAME"))
-
-(define dependencies
-  (map (lambda (dep)
-         (->string (if (list? dep)
-                       (car dep)
-                       dep)))
-       (append
-        (ref 'dependencies egg eqv? '())
-        ;; TODO separate this into `buildInputs` and `propagatedBuildInputs`
-        (ref 'build-dependencies egg eqv? '()))))
-(printf "dependencies = [~A]\n"
-        (string-intersperse (map (lambda (dep) (sprintf "~S" dep))
-                                 dependencies)
-                            ", "))
-
-(define license (ref 'license egg))
-(printf "license = ~S\n"
-        (if (not license)
-            ""
-            (string-translate (->string (car license))
-                              "ABCDEFGHIJKLMNOPQRSTUVWXYZ "
-                              "abcdefghijklmnopqrstuvwxyz-")))
-
-(printf "sha256 = ~S\n" (env-var "EGG_SHA256"))
-
-(define synopsis (ref 'synopsis egg))
-(printf "synopsis = ~S\n"
-        (if (not synopsis)
-            ""
-            (car synopsis)))
-
-(printf "version = ~S\n" (env-var "EGG_VERSION"))
-(print)
diff --git a/pkgs/development/compilers/chicken/5/setup-hook.sh b/pkgs/development/compilers/chicken/5/setup-hook.sh
deleted file mode 100644
index 55324c05508e..000000000000
--- a/pkgs/development/compilers/chicken/5/setup-hook.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-addChickenRepositoryPath() {
-    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$1/lib/chicken/11"
-    addToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share"
-}
-
-addEnvHooks "$targetOffset" addChickenRepositoryPath
diff --git a/pkgs/development/compilers/chicken/5/update.sh b/pkgs/development/compilers/chicken/5/update.sh
deleted file mode 100755
index edf698c6dff4..000000000000
--- a/pkgs/development/compilers/chicken/5/update.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken nix-prefetch-git jq
-
-setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/5/"
-cd $(nix-prefetch-git --deepClone --quiet \
-       https://code.call-cc.org/eggs-5-latest | jq --raw-output .path)
-
-echo "# THIS IS A GENERATED FILE.  DO NOT EDIT!" > $_this_dir/deps.toml
-for i, item in */*/*.egg {
-  setglobal ENV.EGG_NAME=$(dirname $(dirname $item))
-  setglobal ENV.EGG_VERSION=$(basename $(dirname $item))
-  setglobal ENV.EGG_URL="$[ENV.URL_PREFIX]$[ENV.EGG_NAME]/$[ENV.EGG_NAME]-$[ENV.EGG_VERSION].tar.gz"
-  setglobal ENV.EGG_SHA256=$(nix-prefetch-url $[ENV.EGG_URL])
-  csi -s $_this_dir/read-egg.scm < $item
-} >> $_this_dir/deps.toml
diff --git a/pkgs/development/compilers/chicken/6/chicken.nix b/pkgs/development/compilers/chicken/6/chicken.nix
deleted file mode 100644
index ff24f0034133..000000000000
--- a/pkgs/development/compilers/chicken/6/chicken.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  darwin,
-  testers,
-}:
-
-let
-  platform =
-    with stdenv.hostPlatform;
-    if isDarwin then
-      "macosx"
-    else if isCygwin then
-      "cygwin"
-    else if (isFreeBSD || isOpenBSD) then
-      "bsd"
-    else if isSunOS then
-      "solaris"
-    else
-      "linux"; # Should be a sane default
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "chicken";
-  version = "6.0.0";
-
-  binaryVersion = 12;
-
-  src = fetchurl {
-    url = "https://code.call-cc.org/releases/${finalAttrs.version}/chicken-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-koNVUrG2h60mc35Cm1q6NlEL9Cn4gW7A9tM2yMtB9EM=";
-  };
-
-  setupHook = ./setup-hook.sh;
-
-  # CHICKEN 6 ships a "configure" script, but it is hand-written rather than
-  # generated by autoconf: it only writes the make variables below into
-  # "config.make" and rejects any option it does not know about (including the
-  # ones stdenv would pass, such as --build and --bindir).  Command line
-  # variables take precedence over "config.make", so passing them to make
-  # directly is equivalent and avoids fighting the generic configure phase.
-  dontConfigure = true;
-
-  makeFlags = [
-    "PLATFORM=${platform}"
-    "PREFIX=$(out)"
-    "C_COMPILER=$(CC)"
-    "CXX_COMPILER=$(CXX)"
-  ]
-  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-    "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
-    "LINKER_OPTIONS=-headerpad_max_install_names"
-    "POSTINSTALL_PROGRAM=install_name_tool"
-  ])
-  ++ (lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "HOSTSYSTEM=${stdenv.hostPlatform.config}"
-    "TARGET_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
-    "TARGET_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
-  ]);
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    darwin.autoSignDarwinBinariesHook
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  # The generic check phase probes for a target with a bare `make check`, which
-  # fails here because PLATFORM is only given in makeFlags, so the test suite
-  # would be silently skipped.
-  checkTarget = "check";
-
-  postCheck = ''
-    ./csi -R chicken.pathname -R chicken.platform \
-       -p "(assert (equal? \"${toString finalAttrs.binaryVersion}\" (pathname-file (car (repository-path)))))"
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "csi -version";
-  };
-
-  meta = {
-    homepage = "https://call-cc.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      corngood
-      nagy
-      konst-aa
-      Xophmeister
-    ];
-    platforms = lib.platforms.unix;
-    description = "Portable compiler for the Scheme programming language";
-    longDescription = ''
-      CHICKEN is a compiler for the Scheme programming language.
-      CHICKEN produces portable and efficient C, supports almost all
-      of the R7RS Scheme language standard, and includes many
-      enhancements and extensions. CHICKEN runs on Linux, macOS,
-      Windows, and many Unix flavours.
-    '';
-  };
-})
diff --git a/pkgs/development/compilers/chicken/6/default.nix b/pkgs/development/compilers/chicken/6/default.nix
index 2516c3ad1102..12a739d7f481 100644
--- a/pkgs/development/compilers/chicken/6/default.nix
+++ b/pkgs/development/compilers/chicken/6/default.nix
@@ -1,92 +1,18 @@
-{
-  lib,
-  newScope,
-  fetchurl,
-}:
-let
-  # Some eggs declare dependencies on modules which are part of chicken itself and thus need not
-  # (and cannot) be installed as eggs. Instead of marking such eggs as broken, we remove these
-  # invalid dependencies. Note that r7rs is one of them in CHICKEN 6, where it is no longer an
-  # egg, and that cond-expand shows up because read-egg.scm flattens conditional dependencies
-  # to their head; the only egg using one restricts it to CHICKEN 5.
+{ callPackage }:
+
+callPackage ../common {
+  version = "6.0.0";
+  hash = "sha256-koNVUrG2h60mc35Cm1q6NlEL9Cn4gW7A9tM2yMtB9EM=";
+  binaryVersion = 12;
+
+  depsFile = ./deps.toml;
+  overridesFile = ./overrides.nix;
+
+  # r7rs is part of the core in CHICKEN 6 and has no egg in the 6 channel;
+  # cond-expand shows up because read-egg.scm flattens conditional dependency
+  # forms to their head, and the only egg using one restricts it to CHICKEN 5.
   invalidDependencies = [
     "cond-expand"
     "r7rs"
   ];
-in
-lib.makeScope newScope (self: {
-
-  fetchegg =
-    {
-      pname,
-      version,
-      sha256,
-      ...
-    }:
-    fetchurl {
-      inherit sha256;
-      url = "https://code.call-cc.org/egg-tarballs/6/${pname}/${pname}-${version}.tar.gz";
-    };
-
-  eggDerivation = self.callPackage ./eggDerivation.nix { };
-
-  chicken = self.callPackage ./chicken.nix { };
-
-  chickenEggs = lib.recurseIntoAttrs (
-    lib.makeScope self.newScope (
-      eggself:
-      (lib.mapAttrs (
-        pname:
-        eggData@{
-          version,
-          synopsis,
-          dependencies,
-          license,
-          ...
-        }:
-        self.eggDerivation {
-          inherit pname version;
-          src = self.fetchegg (eggData // { inherit pname; });
-          buildInputs = map (x: eggself.${x}) (lib.subtractLists invalidDependencies dependencies);
-          meta.homepage = "https://wiki.call-cc.org/eggref/6/${pname}";
-          meta.description = synopsis;
-          meta.license =
-            (
-              lib.licenses
-              // {
-                "agpl" = lib.licenses.agpl3Only;
-                "artistic" = lib.licenses.artistic2;
-                "bsd" = lib.licenses.bsd3;
-                "bsd-0-clause" = lib.licenses.bsd0;
-                "bsd-1-clause" = lib.licenses.bsd1;
-                "bsd-2" = lib.licenses.bsd2;
-                "bsd-2-clause" = lib.licenses.bsd2;
-                "bsd-3" = lib.licenses.bsd3;
-                "bsd-3-clause" = lib.licenses.bsd3;
-                "gpl" = lib.licenses.gpl3Only;
-                "gpl-2" = lib.licenses.gpl2Only;
-                "gplv2" = lib.licenses.gpl2Only;
-                "gpl-3" = lib.licenses.gpl3Only;
-                "gpl-3.0" = lib.licenses.gpl3Only;
-                "gplv3" = lib.licenses.gpl3Only;
-                "lgpl" = lib.licenses.lgpl3Only;
-                "lgpl-2" = lib.licenses.lgpl2Only;
-                "lgpl-2.0+" = lib.licenses.lgpl2Plus;
-                "lgpl-2.1" = lib.licenses.lgpl21Only;
-                "lgpl-2.1-or-later" = lib.licenses.lgpl21Plus;
-                "lgpl-3" = lib.licenses.lgpl3Only;
-                "lgplv3" = lib.licenses.lgpl3Only;
-                "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
-                "public-domain" = lib.licenses.publicDomain;
-                "srfi" = lib.licenses.bsd3;
-                "unicode" = lib.licenses.ucd;
-                "unknown" = lib.licenses.free;
-                "zlib-acknowledgement" = lib.licenses.zlib;
-              }
-            ).${license} or license;
-        }
-      ) (lib.importTOML ./deps.toml))
-    )
-  );
-
-})
+}
diff --git a/pkgs/development/compilers/chicken/6/eggDerivation.nix b/pkgs/development/compilers/chicken/6/eggDerivation.nix
deleted file mode 100644
index f2a26d3d2ff4..000000000000
--- a/pkgs/development/compilers/chicken/6/eggDerivation.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  callPackage,
-  lib,
-  stdenv,
-  chicken,
-  makeWrapper,
-}:
-{
-  src,
-  buildInputs ? [ ],
-  chickenInstallFlags ? [ ],
-  cscOptions ? [ ],
-  ...
-}@args:
-
-let
-  nameVersionAssertion =
-    pred: lib.assertMsg pred "either name or both pname and version must be given";
-  pname =
-    if args ? pname then
-      assert nameVersionAssertion (!args ? name && args ? version);
-      args.pname
-    else
-      assert nameVersionAssertion (args ? name && !args ? version);
-      lib.getName args.name;
-  version = if args ? version then args.version else lib.getVersion args.name;
-  # chicken-install takes a lock in its egg cache even when building an egg from
-  # the current directory, and the cache defaults to a location under HOME,
-  # which is not writable in the sandbox. The cache itself stays empty: with
-  # -cached, chicken-install builds the unpacked egg in place.
-  eggCacheSetup = ''
-    export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
-    mkdir -p "$CHICKEN_EGG_CACHE"
-  '';
-  overrides = callPackage ./overrides.nix { };
-  override = if builtins.hasAttr pname overrides then builtins.getAttr pname overrides else lib.id;
-in
-(stdenv.mkDerivation (
-  {
-    pname = "chicken-${pname}";
-    inherit version;
-    propagatedBuildInputs = buildInputs;
-    nativeBuildInputs = [
-      chicken
-      makeWrapper
-    ];
-    buildInputs = [ chicken ];
-
-    strictDeps = true;
-
-    env = {
-      CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
-    }
-    // (args.env or { });
-
-    buildPhase = ''
-      runHook preBuild
-      ${eggCacheSetup}
-      chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      ${eggCacheSetup}
-      export CHICKEN_INSTALL_PREFIX=$out
-      export CHICKEN_INSTALL_REPOSITORY=$out/lib/chicken/${toString chicken.binaryVersion}
-      chicken-install -cached -host ${lib.escapeShellArgs chickenInstallFlags}
-
-      # Patching generated .egg-info instead of original .egg to work around
-      # https://bugs.call-cc.org/ticket/1855, which is still unfixed in 6.0.0:
-      # eggs without a version property in their .egg get installed without one.
-      csi -e "(write (cons '(version \"${version}\") (read)))" < "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info" > "${pname}.egg-info.new"
-      mv "${pname}.egg-info.new" "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info"
-
-      for f in $out/bin/*
-      do
-        wrapProgram $f \
-          --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
-          --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
-          --prefix PATH : "$out/bin:${chicken}/bin:$CHICKEN_REPOSITORY_PATH"
-      done
-
-      runHook postInstall
-    '';
-
-    dontConfigure = true;
-
-    meta = {
-      inherit (chicken.meta) platforms;
-    }
-    // args.meta or { };
-  }
-  // removeAttrs args [
-    "name"
-    "pname"
-    "version"
-    "buildInputs"
-    "meta"
-  ]
-)).overrideAttrs
-  override
diff --git a/pkgs/development/compilers/chicken/6/read-egg.scm b/pkgs/development/compilers/chicken/6/read-egg.scm
deleted file mode 100644
index b5e3d5c3d05a..000000000000
--- a/pkgs/development/compilers/chicken/6/read-egg.scm
+++ /dev/null
@@ -1,43 +0,0 @@
-(import (chicken process-context)
-        (chicken format)
-        (chicken string))
-
-(define env-var get-environment-variable)
-(define ref alist-ref)
-
-(define egg (read))
-
-(printf "[~A]\n" (env-var "EGG_NAME"))
-
-(define dependencies
-  (map (lambda (dep)
-         (->string (if (list? dep)
-                       (car dep)
-                       dep)))
-       (append
-        (ref 'dependencies egg eqv? '())
-        ;; TODO separate this into `buildInputs` and `propagatedBuildInputs`
-        (ref 'build-dependencies egg eqv? '()))))
-(printf "dependencies = [~A]\n"
-        (string-intersperse (map (lambda (dep) (sprintf "~S" dep))
-                                 dependencies)
-                            ", "))
-
-(define license (ref 'license egg))
-(printf "license = ~S\n"
-        (if (not license)
-            ""
-            (string-translate (->string (car license))
-                              "ABCDEFGHIJKLMNOPQRSTUVWXYZ "
-                              "abcdefghijklmnopqrstuvwxyz-")))
-
-(printf "sha256 = ~S\n" (env-var "EGG_SHA256"))
-
-(define synopsis (ref 'synopsis egg))
-(printf "synopsis = ~S\n"
-        (if (not synopsis)
-            ""
-            (car synopsis)))
-
-(printf "version = ~S\n" (env-var "EGG_VERSION"))
-(print)
diff --git a/pkgs/development/compilers/chicken/6/setup-hook.sh b/pkgs/development/compilers/chicken/6/setup-hook.sh
deleted file mode 100644
index 6b56e2448aee..000000000000
--- a/pkgs/development/compilers/chicken/6/setup-hook.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-addChickenRepositoryPath() {
-    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$1/lib/chicken/12"
-    addToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share"
-}
-
-addEnvHooks "$targetOffset" addChickenRepositoryPath
diff --git a/pkgs/development/compilers/chicken/6/update.sh b/pkgs/development/compilers/chicken/6/update.sh
deleted file mode 100755
index 6b765256c195..000000000000
--- a/pkgs/development/compilers/chicken/6/update.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chickenPackages_6.chicken nix-prefetch-git jq
-
-setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/6/"
-cd $(nix-prefetch-git --deepClone --quiet \
-       https://code.call-cc.org/eggs-6-latest | jq --raw-output .path)
-
-echo "# THIS IS A GENERATED FILE.  DO NOT EDIT!" > $_this_dir/deps.toml
-for i, item in */*/*.egg {
-  setglobal ENV.EGG_NAME=$(dirname $(dirname $item))
-  setglobal ENV.EGG_VERSION=$(basename $(dirname $item))
-  setglobal ENV.EGG_URL="$[ENV.URL_PREFIX]$[ENV.EGG_NAME]/$[ENV.EGG_NAME]-$[ENV.EGG_VERSION].tar.gz"
-  setglobal ENV.EGG_SHA256=$(nix-prefetch-url $[ENV.EGG_URL])
-  csi -s $_this_dir/read-egg.scm < $item
-} >> $_this_dir/deps.toml
diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
new file mode 100644
index 000000000000..b7e429b93138
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  darwin,
+  replaceVars,
+  testers,
+
+  # Release-specific arguments, supplied by the per-release directory.
+  version,
+  hash,
+  # The compiler's binary compatibility version, which is part of the egg
+  # repository directory.
+  binaryVersion,
+  postPatch ? "",
+}:
+
+let
+  # CHICKEN 5 is R5RS with extensions; CHICKEN 6 targets R7RS.
+  standard = if lib.versionAtLeast version "6" then "R7RS" else "R5RS";
+
+  platform =
+    with stdenv.hostPlatform;
+    if isDarwin then
+      "macosx"
+    else if isCygwin then
+      "cygwin"
+    else if (isFreeBSD || isOpenBSD) then
+      "bsd"
+    else if isSunOS then
+      "solaris"
+    else
+      "linux"; # Should be a sane default
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chicken";
+  inherit version binaryVersion postPatch;
+
+  src = fetchurl {
+    url = "https://code.call-cc.org/releases/${finalAttrs.version}/chicken-${finalAttrs.version}.tar.gz";
+    inherit hash;
+  };
+
+  setupHook = replaceVars ./setup-hook.sh {
+    binaryVersion = toString binaryVersion;
+  };
+
+  # CHICKEN 5 has no configure script at all, and the one CHICKEN 6 ships is
+  # hand-written rather than generated by autoconf: it only writes the make
+  # variables below into "config.make" and rejects any option it does not know
+  # about (including the ones stdenv would pass, such as --build and --bindir).
+  # Command line variables take precedence over "config.make", so passing them
+  # to make directly is equivalent and avoids fighting the generic configure
+  # phase.
+  dontConfigure = true;
+
+  makeFlags = [
+    "PLATFORM=${platform}"
+    "PREFIX=$(out)"
+    "C_COMPILER=$(CC)"
+    "CXX_COMPILER=$(CXX)"
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+    "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
+    "LINKER_OPTIONS=-headerpad_max_install_names"
+    "POSTINSTALL_PROGRAM=install_name_tool"
+  ])
+  ++ (lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "HOSTSYSTEM=${stdenv.hostPlatform.config}"
+    "TARGET_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+    "TARGET_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
+  ]);
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    darwin.autoSignDarwinBinariesHook
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  # The generic check phase probes for a target with a bare `make check`, which
+  # fails here because PLATFORM is only given in makeFlags, so the test suite
+  # would be silently skipped.
+  checkTarget = "check";
+
+  postCheck = ''
+    ./csi -R chicken.pathname -R chicken.platform \
+       -p "(assert (equal? \"${toString finalAttrs.binaryVersion}\" (pathname-file (car (repository-path)))))"
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "csi -version";
+  };
+
+  meta = {
+    homepage = "https://call-cc.org/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      corngood
+      nagy
+      konst-aa
+      Xophmeister
+    ];
+    platforms = lib.platforms.unix;
+    description = "Portable compiler for the Scheme programming language";
+    longDescription = ''
+      CHICKEN is a compiler for the Scheme programming language.
+      CHICKEN produces portable and efficient C, supports almost all
+      of the ${standard} Scheme language standard, and includes many
+      enhancements and extensions. CHICKEN runs on Linux, macOS,
+      Windows, and many Unix flavours.
+    '';
+  };
+})
diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
new file mode 100644
index 000000000000..f98d345e8fdb
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/default.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  newScope,
+  fetchurl,
+
+  # Release-specific arguments, supplied by the per-release directory.
+  version,
+  hash,
+  binaryVersion,
+  postPatch ? "",
+  # Generated by ./update.sh; see the CHICKEN section of the Nixpkgs manual.
+  depsFile,
+  overridesFile,
+  # Modules which are part of chicken itself, but which some eggs declare as
+  # dependencies. They need not (and cannot) be installed as eggs, so they are
+  # removed from the dependency lists instead of marking those eggs as broken.
+  # Which modules are built in changes between releases, hence the argument.
+  invalidDependencies,
+}:
+let
+  # Upstream serves eggs per major release, so the major version selects both
+  # the egg channel and the documentation it is described in.
+  majorVersion = lib.versions.major version;
+in
+lib.makeScope newScope (self: {
+
+  fetchegg =
+    {
+      pname,
+      version,
+      sha256,
+      ...
+    }:
+    fetchurl {
+      inherit sha256;
+      url = "https://code.call-cc.org/egg-tarballs/${majorVersion}/${pname}/${pname}-${version}.tar.gz";
+    };
+
+  eggDerivation = self.callPackage ./eggDerivation.nix { inherit overridesFile; };
+
+  chicken = self.callPackage ./chicken.nix {
+    inherit
+      version
+      hash
+      binaryVersion
+      postPatch
+      ;
+  };
+
+  chickenEggs = lib.recurseIntoAttrs (
+    lib.makeScope self.newScope (
+      eggself:
+      (lib.mapAttrs (
+        pname:
+        eggData@{
+          version,
+          synopsis,
+          dependencies,
+          license,
+          ...
+        }:
+        self.eggDerivation {
+          inherit pname version;
+          src = self.fetchegg (eggData // { inherit pname; });
+          buildInputs = map (x: eggself.${x}) (lib.subtractLists invalidDependencies dependencies);
+          meta.homepage = "https://wiki.call-cc.org/eggref/${majorVersion}/${pname}";
+          meta.description = synopsis;
+          meta.license =
+            (
+              lib.licenses
+              // {
+                "agpl" = lib.licenses.agpl3Only;
+                "artistic" = lib.licenses.artistic2;
+                "bsd" = lib.licenses.bsd3;
+                "bsd-0-clause" = lib.licenses.bsd0;
+                "bsd-1-clause" = lib.licenses.bsd1;
+                "bsd-2" = lib.licenses.bsd2;
+                "bsd-2-clause" = lib.licenses.bsd2;
+                "bsd-3" = lib.licenses.bsd3;
+                "bsd-3-clause" = lib.licenses.bsd3;
+                "gpl" = lib.licenses.gpl3Only;
+                "gpl-2" = lib.licenses.gpl2Only;
+                "gplv2" = lib.licenses.gpl2Only;
+                "gpl-3" = lib.licenses.gpl3Only;
+                "gpl-3.0" = lib.licenses.gpl3Only;
+                "gplv3" = lib.licenses.gpl3Only;
+                "lgpl" = lib.licenses.lgpl3Only;
+                "lgpl-2" = lib.licenses.lgpl2Only;
+                "lgpl-2.0+" = lib.licenses.lgpl2Plus;
+                "lgpl-2.1" = lib.licenses.lgpl21Only;
+                "lgpl-2.1-or-later" = lib.licenses.lgpl21Plus;
+                "lgpl-3" = lib.licenses.lgpl3Only;
+                "lgplv3" = lib.licenses.lgpl3Only;
+                "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
+                "public-domain" = lib.licenses.publicDomain;
+                "srfi" = lib.licenses.bsd3;
+                "unicode" = lib.licenses.ucd;
+                "unknown" = lib.licenses.free;
+                "zlib-acknowledgement" = lib.licenses.zlib;
+              }
+            ).${license} or license;
+        }
+      ) (lib.importTOML depsFile))
+    )
+  );
+
+})
diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
new file mode 100644
index 000000000000..02868e2bd808
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -0,0 +1,108 @@
+{
+  callPackage,
+  lib,
+  stdenv,
+  chicken,
+  makeWrapper,
+
+  # Release-specific arguments, supplied by the per-release directory.
+  overridesFile,
+}:
+{
+  src,
+  buildInputs ? [ ],
+  chickenInstallFlags ? [ ],
+  cscOptions ? [ ],
+  ...
+}@args:
+
+let
+  nameVersionAssertion =
+    pred: lib.assertMsg pred "either name or both pname and version must be given";
+  pname =
+    if args ? pname then
+      assert nameVersionAssertion (!args ? name && args ? version);
+      args.pname
+    else
+      assert nameVersionAssertion (args ? name && !args ? version);
+      lib.getName args.name;
+  version = if args ? version then args.version else lib.getVersion args.name;
+  overrides = callPackage overridesFile { };
+  override = if builtins.hasAttr pname overrides then builtins.getAttr pname overrides else lib.id;
+in
+(stdenv.mkDerivation (
+  {
+    pname = "chicken-${pname}";
+    inherit version;
+    propagatedBuildInputs = buildInputs;
+    nativeBuildInputs = [
+      chicken
+      makeWrapper
+    ];
+    buildInputs = [ chicken ];
+
+    strictDeps = true;
+
+    env = {
+      CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
+    }
+    // (args.env or { });
+
+    buildPhase = ''
+      runHook preBuild
+
+      # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
+      # when building an egg from the current directory, and the cache defaults
+      # to a location under HOME, which is not writable in the sandbox. The
+      # cache itself stays empty: with -cached, chicken-install builds the
+      # unpacked egg in place. The install phase runs in the same shell, so it
+      # inherits this.
+      export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
+      mkdir -p "$CHICKEN_EGG_CACHE"
+
+      chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      export CHICKEN_INSTALL_PREFIX=$out
+      export CHICKEN_INSTALL_REPOSITORY=$out/lib/chicken/${toString chicken.binaryVersion}
+      chicken-install -cached -host ${lib.escapeShellArgs chickenInstallFlags}
+
+      # Patching the generated .egg-info instead of the original .egg to work
+      # around https://bugs.call-cc.org/ticket/1855, which is unfixed as of
+      # CHICKEN 6.0.0: eggs whose .egg carries no version property are
+      # installed without one.
+      csi -e "(write (cons '(version \"${version}\") (read)))" < "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info" > "${pname}.egg-info.new"
+      mv "${pname}.egg-info.new" "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info"
+
+      for f in $out/bin/*
+      do
+        wrapProgram $f \
+          --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
+          --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
+          --prefix PATH : "$out/bin:${chicken}/bin:$CHICKEN_REPOSITORY_PATH"
+      done
+
+      runHook postInstall
+    '';
+
+    dontConfigure = true;
+
+    meta = {
+      inherit (chicken.meta) platforms;
+    }
+    // args.meta or { };
+  }
+  // removeAttrs args [
+    "name"
+    "pname"
+    "version"
+    "buildInputs"
+    "meta"
+  ]
+)).overrideAttrs
+  override
diff --git a/pkgs/development/compilers/chicken/common/read-egg.scm b/pkgs/development/compilers/chicken/common/read-egg.scm
new file mode 100644
index 000000000000..b5e3d5c3d05a
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/read-egg.scm
@@ -0,0 +1,43 @@
+(import (chicken process-context)
+        (chicken format)
+        (chicken string))
+
+(define env-var get-environment-variable)
+(define ref alist-ref)
+
+(define egg (read))
+
+(printf "[~A]\n" (env-var "EGG_NAME"))
+
+(define dependencies
+  (map (lambda (dep)
+         (->string (if (list? dep)
+                       (car dep)
+                       dep)))
+       (append
+        (ref 'dependencies egg eqv? '())
+        ;; TODO separate this into `buildInputs` and `propagatedBuildInputs`
+        (ref 'build-dependencies egg eqv? '()))))
+(printf "dependencies = [~A]\n"
+        (string-intersperse (map (lambda (dep) (sprintf "~S" dep))
+                                 dependencies)
+                            ", "))
+
+(define license (ref 'license egg))
+(printf "license = ~S\n"
+        (if (not license)
+            ""
+            (string-translate (->string (car license))
+                              "ABCDEFGHIJKLMNOPQRSTUVWXYZ "
+                              "abcdefghijklmnopqrstuvwxyz-")))
+
+(printf "sha256 = ~S\n" (env-var "EGG_SHA256"))
+
+(define synopsis (ref 'synopsis egg))
+(printf "synopsis = ~S\n"
+        (if (not synopsis)
+            ""
+            (car synopsis)))
+
+(printf "version = ~S\n" (env-var "EGG_VERSION"))
+(print)
diff --git a/pkgs/development/compilers/chicken/common/setup-hook.sh b/pkgs/development/compilers/chicken/common/setup-hook.sh
new file mode 100644
index 000000000000..834bffc1b6e7
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/setup-hook.sh
@@ -0,0 +1,6 @@
+addChickenRepositoryPath() {
+    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$1/lib/chicken/@binaryVersion@"
+    addToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share"
+}
+
+addEnvHooks "$targetOffset" addChickenRepositoryPath
diff --git a/pkgs/development/compilers/chicken/common/update.sh b/pkgs/development/compilers/chicken/common/update.sh
new file mode 100755
index 000000000000..5dfa547897a5
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken nix-prefetch-git jq
+
+# Regenerates the egg set of one CHICKEN release from upstream's list of latest
+# egg releases.  The metadata reader is version agnostic, so any csi will do.
+#
+#   usage: ./update.sh <chicken major version>
+
+if (len(ARGV) !== 1) {
+  echo "usage: $0 <chicken major version>" >&2
+  exit 2
+}
+
+var chicken_major_version = ARGV[0]
+var deps = "$_this_dir/../$chicken_major_version/deps.toml"
+
+setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/$chicken_major_version/"
+cd $(nix-prefetch-git --deepClone --quiet \
+       "https://code.call-cc.org/eggs-$chicken_major_version-latest" | jq --raw-output .path)
+
+echo "# THIS IS A GENERATED FILE.  DO NOT EDIT!" > $deps
+for i, item in */*/*.egg {
+  setglobal ENV.EGG_NAME=$(dirname $(dirname $item))
+  setglobal ENV.EGG_FILE=$(basename $item)
+  # Eggs may ship .egg files other than their own, which are not releases of
+  # their own and have no tarball to fetch.
+  if test $[ENV.EGG_FILE] != "$[ENV.EGG_NAME].egg" { continue }
+  setglobal ENV.EGG_VERSION=$(basename $(dirname $item))
+  setglobal ENV.EGG_URL="$[ENV.URL_PREFIX]$[ENV.EGG_NAME]/$[ENV.EGG_NAME]-$[ENV.EGG_VERSION].tar.gz"
+  setglobal ENV.EGG_SHA256=$(nix-prefetch-url $[ENV.EGG_URL])
+  csi -s $_this_dir/read-egg.scm < $item
+} >> $deps
