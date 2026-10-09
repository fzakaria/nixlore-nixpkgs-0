From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chickenPackages: support cross-compilation
Date: Fri, 09 Oct 2026 04:39:25 +0000
Message-ID: <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984/commits/93db0da9bf95560a3c98208978e4bd428e01a5c6
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chicken derivation can now build a cross chicken. ARCH is set for
the host platform, as it is otherwise detected from the machine building
it. csc is changed to find the object files of eggs, to support static
cross-compilation.

Static builds are fixed as well: the static cc-wrapper links everything
with -static, so libchicken.so cannot be linked. STATICBUILD has CHICKEN
build only its static library, and link its programs against it. The
test suite builds shared libraries, so it is skipped.

With a cross chicken, chicken-install would build every egg for the
build platform as well as for the target. It is given -target, to build
only for the target, and the cross chicken is patched so that it then
installs where CHICKEN_INSTALL_PREFIX and CHICKEN_INSTALL_REPOSITORY
say, and finds dependencies among the eggs the setup hook finds. The
generated scripts also did not use the .target suffix of objects
consistently, which upstream commit 53b5a8d84c41 fixes. We vendor that
patch until a release is made that includes this.

The build of an egg for the build platform, taken from the egg set for
the build platform, is propagated in propagatedNativeBuildInputs once
the egg is built, for the cross chicken to load when compiling what
imports it, and linked into the build directory for eggs that load
their own modules while being compiled. The C toolchain and pkg-config
are made available by their plain names to the build scripts of eggs,
which often call them by those names.

Programs are wrapped with the eggs that compiled code runs with, which
differ from CHICKEN_REPOSITORY_PATH when cross-compiling. The -host flag
is dropped from the chicken-install calls, as it only matters to a cross
chicken, which is given -target instead.

overrideScope of chickenPackages and chickenEggs applies the overrides
to the package sets for the other platforms, too, which
lib.makeScopeWithSplicing' does not do, so that they hold when
cross-compiling. Those sets are made anew with the overrides rather than
extended, so that overrides they already have, as from an overlay, are
not applied twice; egg2nix is added through an argument rather than
overrideScope for that reason. The cross chicken takes the runtime it
compiles against and the chicken compiling it from the package set, so
that they are overridden along with it.
---
 doc/languages-frameworks/chicken.section.md   |  44 +++-
 doc/redirects.json                            |   3 +
 .../compilers/chicken/5/default.nix           |  17 +-
 .../compilers/chicken/common/chicken.nix      | 216 +++++++++++++++-
 .../common/cross-chicken-install-5.patch      | 132 ++++++++++
 .../common/cross-chicken-install-6.patch      | 132 ++++++++++
 .../compilers/chicken/common/default.nix      | 240 ++++++++++--------
 .../chicken/common/eggDerivation.nix          | 108 ++++++--
 .../chicken/common/ensure-target-marker.patch |  44 ++++
 .../compilers/chicken/common/setup-hook.sh    |  10 +-
 10 files changed, 802 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/development/compilers/chicken/common/cross-chicken-install-5.patch
 create mode 100644 pkgs/development/compilers/chicken/common/cross-chicken-install-6.patch
 create mode 100644 pkgs/development/compilers/chicken/common/ensure-target-marker.patch

diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index 13a482e3906f..0eca95802e1e 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -38,19 +38,56 @@ might write:
 
 ```nix
 {
+  stdenv,
+  chicken,
+  chickenPackages,
+}:
+
+stdenv.mkDerivation {
+  pname = "hello";
+  version = "1.0";
+
+  src = ./.;
+
+  nativeBuildInputs = [ chicken ];
   buildInputs = [
     chicken
     chickenPackages.chickenEggs.srfi-189
   ];
+
+  buildPhase = ''
+    runHook preBuild
+    csc hello.scm -o hello
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 hello -t $out/bin
+    runHook postInstall
+  '';
 }
 ```
 
-Both `chicken` and its eggs have a setup hook which configures the environment
-variables `CHICKEN_INCLUDE_PATH` and `CHICKEN_REPOSITORY_PATH`.
+`chicken` has a setup hook which configures the environment variables
+`CHICKEN_INCLUDE_PATH` and `CHICKEN_REPOSITORY_PATH` from the eggs among the
+inputs. Put `chicken` in `nativeBuildInputs` for `csc`, and in `buildInputs`
+for its runtime.
+
+Compile with `csc -static` to link the eggs into the program. Otherwise, the
+program loads them at run time and needs `CHICKEN_REPOSITORY_PATH` to find them.
 
 `chicken` puts its runtime in the `lib` output, and eggs put what is only used
 to build against them in `dev`.
 
+## Cross-Compilation {#sec-chicken-cross}
+
+The example above and the eggs of CHICKEN 5 and 6 cross-compile, for example
+`pkgsCross.aarch64-multiplatform.chickenPackages_5.chickenEggs.base64`. List
+eggs in `buildInputs` only, as for a native build. Compiling `(import foo)`
+loads the import library of `foo` into the compiler, so the cross CHICKEN needs
+`foo` built for the build platform, which each egg propagates.
+
 ## Updating Eggs {#sec-chicken-updating-eggs}
 
 For CHICKEN 5 and 6, the egg set is generated from upstream's list of latest
@@ -123,3 +160,6 @@ let
 in
 <...>
 ```
+
+The overrides also apply to the packages built for the build platform when
+cross-compiling.
diff --git a/doc/redirects.json b/doc/redirects.json
index 6b595ba8beb0..379d31cef17a 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3357,6 +3357,9 @@
   "sec-chicken-using": [
     "index.html#sec-chicken-using"
   ],
+  "sec-chicken-cross": [
+    "index.html#sec-chicken-cross"
+  ],
   "sec-chicken-updating-eggs": [
     "index.html#sec-chicken-updating-eggs"
   ],
diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index 1590ea796a66..c41288f30986 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
-(callPackage ../common {
+callPackage ../common {
   version = "5.4.0";
   hash = "sha256-PF1KphwRZ79tm/nq+JHadjC6n188Fb8JUVpwOb/N7F8=";
   binaryVersion = 11;
@@ -22,11 +22,10 @@
     "cond-expand"
     "http-curl"
   ];
-}).overrideScope
-  (
-    final: prev: {
-      # egg2nix generates the hand-curated CHICKEN 4 egg set, but is itself a
-      # CHICKEN 5 program.
-      egg2nix = final.callPackage ./egg2nix.nix { };
-    }
-  )
+
+  # egg2nix generates the hand-curated CHICKEN 4 egg set, but is itself a
+  # CHICKEN 5 program.
+  extraPackages = self: {
+    egg2nix = self.callPackage ./egg2nix.nix { };
+  };
+}
diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
index 87383eaaae71..a86960c0cea6 100644
--- a/pkgs/development/compilers/chicken/common/chicken.nix
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -14,9 +14,83 @@
   # repository directory.
   binaryVersion,
   postPatch ? "",
+  # When this is a cross chicken, the runtime it compiles against, and the
+  # chicken that compiles its tools anew. Supplied by the package set, so that
+  # they are overridden along with it.
+  targetChicken,
+  buildChicken,
 }:
 
 let
+  # A "cross chicken" runs on the host platform but compiles code for the
+  # target platform, against a CHICKEN runtime built for the target. See the
+  # "Cross development" chapter of the manual.
+  isCrossChicken = !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform;
+
+  # The features CHICKEN derives from the machine it runs on, which a cross
+  # chicken has to trade for the target's when compiling for it.
+  machineFeatures = platform: [
+    (
+      if platform.isx86_64 then
+        "x86-64"
+      else if platform.isx86_32 then
+        "x86"
+      else if platform.isAarch64 then
+        "arm64"
+      else if platform.isAarch32 then
+        "arm"
+      else if platform.isRiscV64 then
+        "riscv64"
+      else if platform.isRiscV then
+        "riscv"
+      else if platform.isPower64 then
+        "ppc64"
+      else if platform.isPower then
+        "ppc"
+      else if platform.isMips then
+        "mips"
+      else
+        "unknown"
+    )
+    "${toString platform.parsed.cpu.bits}bit"
+    (if platform.isLittleEndian then "little-endian" else "big-endian")
+  ];
+  targetFeatures = lib.concatStringsSep " " (
+    lib.concatLists (
+      lib.zipListsWith (
+        hostFeature: targetFeature:
+        lib.optionals (hostFeature != targetFeature) [
+          "-no-feature"
+          hostFeature
+          "-feature"
+          targetFeature
+        ]
+      ) (machineFeatures stdenv.hostPlatform) (machineFeatures stdenv.targetPlatform)
+    )
+  );
+
+  # What (software-version) evaluates to on the target platform.
+  targetSoftwareVersion =
+    with stdenv.targetPlatform;
+    if isDarwin then
+      "macosx"
+    else if isLinux then
+      "linux"
+    else if isFreeBSD then
+      "freebsd"
+    else if isOpenBSD then
+      "openbsd"
+    else if isNetBSD then
+      "netbsd"
+    else if isCygwin then
+      "cygwin"
+    else if isMinGW then
+      (if lib.versionAtLeast version "6" then "mingw" else "mingw32")
+    else if isSunOS then
+      "solaris"
+    else
+      "unknown";
+
   # CHICKEN 5 is R5RS with extensions; CHICKEN 6 targets R7RS.
   standard = if lib.versionAtLeast version "6" then "R7RS" else "R5RS";
 
@@ -35,7 +109,51 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "chicken";
-  inherit version binaryVersion postPatch;
+  inherit version binaryVersion;
+
+  # Lets chicken-install -target build eggs into Nix outputs:
+  # - CHICKEN_INSTALL_PREFIX and CHICKEN_INSTALL_REPOSITORY are honored for the
+  #   target, as for the host, instead of installing into the target's runtime.
+  # - Dependencies are looked for among those the setup hook finds, not only
+  #   in the repository of the target's runtime.
+  # The programs using these files are compiled anew below.
+  ${if isCrossChicken then "patches" else null} = [
+    # Objects built for the target get their .target suffix before the
+    # extension, so csc still takes them for objects, and are passed to ar
+    # with it. Upstream 53b5a8d84c414c9b61c47e3877e5d465bcf8c285.
+    ./ensure-target-marker.patch
+    ./cross-chicken-install-${lib.versions.major version}.patch
+  ];
+
+  # The target's libraries and data are assumed to be under TARGET_PREFIX, but
+  # are in the lib output of the target's runtime, apart from its headers.
+  postPatch =
+    postPatch
+    + lib.optionalString isCrossChicken ''
+      substituteInPlace defaults.make \
+        --replace-fail '$(TARGET_PREFIX)/lib' '$(TARGET_LIBDIR)' \
+        --replace-fail '$(TARGET_PREFIX)/share/chicken' '$(TARGET_DATADIR)'
+
+      # When linking statically for the target, csc looks for the objects of
+      # eggs only in the repository of the target's runtime, where they are
+      # not. It is made to look in those the setup hook finds among the
+      # dependencies, too, and is then compiled anew by the native chicken.
+      substituteInPlace csc.scm --replace-fail \
+        "(destination-repository 'target)))" \
+        "(cons (destination-repository 'target) (##sys#split-path (or (get-environment-variable \"NIX_CHICKEN_TARGET_REPOSITORY_PATH\") \"\")))))"
+
+      # csc chooses how to compile and link, such as whether to make Mach-O
+      # bundles or ELF objects with an rpath, by the system it runs on, which
+      # is only right when compiling for the host.
+      substituteInPlace csc.scm \
+        --replace-fail "(software-version)" "(csc-software-version)" \
+        --replace-fail "(define windows" "(define (csc-software-version)
+        (if (or (not (feature? #:cross-chicken)) (member \"-host\" (command-line-arguments)))
+            (software-version)
+            '${targetSoftwareVersion}))
+      (define windows"
+      rm csc.c chicken-install.c chicken-uninstall.c chicken-status.c
+    '';
 
   src = fetchurl {
     url = "https://code.call-cc.org/releases/${finalAttrs.version}/chicken-${finalAttrs.version}.tar.gz";
@@ -44,6 +162,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = replaceVars ./setup-hook.sh {
     binaryVersion = toString binaryVersion;
+    # The compiler itself loads the eggs it compiles against, so a cross
+    # chicken needs those built for the platform it runs on.
+    compileTimeOffset = if isCrossChicken then "$hostOffset" else "$targetOffset";
   };
 
   # CHICKEN 5 has no configure script at all, and the one CHICKEN 6 ships is
@@ -72,23 +193,95 @@ stdenv.mkDerivation (finalAttrs: {
     "C_COMPILER=$(CC)"
     "CXX_COMPILER=$(CXX)"
   ]
+  # Otherwise libchicken.so is linked with -static, which cannot work.
+  ++ lib.optional stdenv.hostPlatform.isStatic "STATICBUILD=1"
   ++ (lib.optionals stdenv.hostPlatform.isDarwin [
     "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
-    "LINKER_OPTIONS=-headerpad_max_install_names"
+    # libchicken is given an @rpath install name below, which csc links eggs
+    # against, so they need an rpath to find it.
+    "LINKER_OPTIONS=-headerpad_max_install_names -Wl,-rpath,$(lib)/lib"
     "POSTINSTALL_PROGRAM=install_name_tool"
   ])
-  ++ (lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+  ++ (lib.optionals (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) [
     "HOSTSYSTEM=${stdenv.hostPlatform.config}"
-    "TARGET_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
-    "TARGET_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
-  ]);
+    # Otherwise detected from the machine building it. The value is what
+    # config-arch.sh reports on the host platform.
+    "ARCH=${
+      with stdenv.hostPlatform;
+      if isx86_64 then
+        "x86-64"
+      else if isx86_32 then
+        "x86"
+      else if isPower && !isPower64 then
+        (if isDarwin then "ppc.darwin" else "ppc.sysv")
+      else if isRiscV then
+        "riscv"
+      else
+        ""
+    }"
+  ])
+  ++ (
+    # The cross chicken is not given a PROGRAM_PREFIX, unlike in the manual,
+    # as it loads the eggs it compiles against from the build platform's egg
+    # set, which link to libchicken by its unprefixed soname (on Darwin, its
+    # @rpath install name; see postInstall): a prefix would
+    # have them bring in a second runtime. Being alone in nativeBuildInputs, it
+    # does not need one to set it apart from a native chicken.
+    if isCrossChicken then
+      [
+        # Chosen from PATH when compiling, like the native C_COMPILER.
+        "TARGETSYSTEM=${stdenv.targetPlatform.config}"
+        "TARGET_C_COMPILER=${stdenv.targetPlatform.config}-cc"
+        "TARGET_CXX_COMPILER=${stdenv.targetPlatform.config}-c++"
+        "TARGET_LIBRARIAN=${stdenv.targetPlatform.config}-ar"
+        "TARGET_PREFIX=${targetChicken}"
+        "TARGET_LIBDIR=${lib.getLib targetChicken}/lib"
+        "TARGET_DATADIR=${lib.getLib targetChicken}/share/chicken"
+        # Where programs for the target find libchicken at run time.
+        "TARGET_RUN_PREFIX=${lib.getLib targetChicken}"
+        "TARGET_FEATURES=${targetFeatures}"
+        # Otherwise the LINKER_OPTIONS for the host, which on Darwin the GNU
+        # linker would take -headerpad_max_install_names from as a soname.
+        "TARGET_LINKER_OPTIONS=${lib.optionalString stdenv.targetPlatform.isDarwin "-headerpad_max_install_names -Wl,-rpath,${lib.getLib targetChicken}/lib"}"
+      ]
+    else
+      lib.optionals (!lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform) [
+        "TARGET_C_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+        "TARGET_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
+      ]
+  );
 
   nativeBuildInputs = [
     makeWrapper
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.autoSignDarwinBinariesHook
-  ];
+  # To compile csc anew, which must be done by the same version of CHICKEN.
+  ++ lib.optionals isCrossChicken [ buildChicken ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
+
+  # The libraries to link programs for the target with depend on the target's
+  # PLATFORM, so they are taken from the runtime built with it rather than
+  # from the cross chicken's own, as the manual does for Windows.
+  ${if isCrossChicken then "preBuild" else null} = ''
+    makeFlags+=("TARGET_LIBRARIES=$(sed -n 's/^# define C_INSTALL_MORE_LIBS "\(.*\)"$/\1/p' \
+      ${targetChicken}/include/chicken/chicken-config.h)")
+  '';
+
+  # Darwin has no sonames: a library linked by absolute path is loaded again if
+  # another library with the same name is already loaded from elsewhere. A
+  # cross chicken loads eggs built for the build platform, which link to the
+  # native chicken's libchicken, and a second runtime, never initialized,
+  # panics as soon as it runs. dyld does reuse an already loaded library whose
+  # install name is the one asked for, so libchicken is referred to by
+  # @rpath/libchicken.dylib everywhere instead.
+  ${if stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isStatic then "postInstall" else null} =
+    ''
+      install_name_tool -id @rpath/libchicken.dylib "$lib/lib/libchicken.dylib"
+      for f in "$out"/bin/* "$lib"/lib/chicken/*/*.so; do
+        if otool -L "$f" | grep -qF "$lib/lib/libchicken.dylib"; then
+          install_name_tool -change "$lib/lib/libchicken.dylib" @rpath/libchicken.dylib "$f"
+        fi
+      done
+    '';
 
   __structuredAttrs = true;
   enableParallelBuilding = true;
@@ -101,7 +294,10 @@ stdenv.mkDerivation (finalAttrs: {
   # /usr/bin/env, which the sandbox denies, and CHICKEN 6's csc tests run
   # binaries whose install name install_name_tool has already rewritten to
   # $out/lib/libchicken.dylib, which does not exist until the install phase.
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  # A cross chicken's test suite builds programs for the target, which cannot
+  # run here. A static chicken's test suite builds shared libraries, which it
+  # cannot.
+  doCheck = !stdenv.hostPlatform.isDarwin && !isCrossChicken && !stdenv.hostPlatform.isStatic;
 
   # The generic check phase probes for a target with a bare `make check`, which
   # fails here because PLATFORM is only given in makeFlags, so the test suite
diff --git a/pkgs/development/compilers/chicken/common/cross-chicken-install-5.patch b/pkgs/development/compilers/chicken/common/cross-chicken-install-5.patch
new file mode 100644
index 000000000000..80035572893b
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/cross-chicken-install-5.patch
@@ -0,0 +1,132 @@
+--- a/egg-environment.scm
++++ b/egg-environment.scm
+@@ -110,9 +110,9 @@
+       (error "CHICKEN_INSTALL_PREFIX must be an absolute pathname" var2))))
+ 
+ (define (destination-repository mode #!optional run)
+-  (if (eq? 'target mode)
+-      (if run target-run-repo target-repo)
+-      (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
++  (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
++      (if (eq? 'target mode)
++          (if run target-run-repo target-repo)
+           host-repo)))
+ 
+ (define (probe-dir dir)           
+--- a/chicken-install.scm
++++ b/chicken-install.scm
+@@ -111,7 +111,8 @@
+ 
+ (define (repo-path)
+   (if (and cross-chicken (not host-extension))
+-      (##sys#split-path (destination-repository 'target))
++      (append (##sys#split-path (destination-repository 'target))
++              (##sys#split-path (or (get-environment-variable "NIX_CHICKEN_TARGET_REPOSITORY_PATH") "")))
+       (repository-path)))
+ 
+ (define (install-path)
+--- a/egg-compile.scm
++++ b/egg-compile.scm
+@@ -121,10 +121,10 @@
+ ;; this one overrides "destination-repository" in egg-environment to allow use of
+ ;; CHICKEN_INSTALL_PREFIX (via "override-prefix")
+ (define (effective-destination-repository mode #!optional run)
+-   (if (eq? 'target mode)
+-       (if run target-run-repo target-repo)
+-       (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
+-           (override-prefix (string-append "/lib/chicken/" (number->string binary-version))
++   (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
++       (override-prefix (string-append "/lib/chicken/" (number->string binary-version))
++                        (if (eq? 'target mode)
++                            (if run target-run-repo target-repo)
+                             host-repo))))
+ 
+ ;;; topological sort with cycle check
+@@ -155,9 +155,7 @@
+     (if (irregex-search '(: bos ".." ("\\/")) dest*)
+         (error "destination must be relative to CHICKEN install prefix" dest)
+         (normalize-pathname
+-         (make-pathname (if (eq? mode 'target)
+-                            default-prefix
+-                            (override-prefix "/" host-prefix))
++         (make-pathname (override-prefix "/" (if (eq? mode 'target) default-prefix host-prefix))
+                         dest*)))))
+ 
+ 
+@@ -298,9 +296,7 @@
+                       (files '()))
+             (for-each compile-data/include (cddr info))
+             (let* ((dest (or (and dest (normalize-destination dest mode))
+-                             (if (eq? mode 'target)
+-                                 default-sharedir
+-                                 (override-prefix "/share" host-sharedir))))
++                             (override-prefix "/share" (if (eq? mode 'target) default-sharedir host-sharedir))))
+                    (dest (normalize-pathname (conc dest "/"))))
+               (addfiles (map (cut conc dest <>) files)))
+             (set! data
+@@ -327,9 +323,7 @@
+                       (files '()))
+             (for-each compile-data/include (cddr info))
+             (let* ((dest (or (and dest (normalize-destination dest mode))
+-                             (if (eq? mode 'target)
+-                                 default-incdir
+-                                 (override-prefix "/include" host-incdir))))
++                             (override-prefix "/include" (if (eq? mode 'target) default-incdir host-incdir))))
+                    (dest (normalize-pathname (conc dest "/"))))
+               (addfiles (map (cut conc dest <>) files)))
+             (set! cinc
+@@ -342,9 +336,7 @@
+                       (files '()))
+             (for-each compile-data/include (cddr info))
+             (let* ((dest (or (and dest (normalize-destination dest mode))
+-                             (if (eq? mode 'target)
+-                                 default-sharedir
+-                                 (override-prefix "/share" host-sharedir))))
++                             (override-prefix "/share" (if (eq? mode 'target) default-sharedir host-sharedir))))
+                    (dest (normalize-pathname (conc dest "/"))))
+               (addfiles (map (cut conc dest <>) files)))
+             (set! scminc 
+@@ -363,9 +355,7 @@
+                       (oname #f)
+                       (opts opts))
+             (for-each compile-extension/program (cddr info))
+-            (let ((dest (if (eq? mode 'target) 
+-                            default-bindir
+-                            (override-prefix "/bin" host-bindir)))
++            (let ((dest (override-prefix "/bin" (if (eq? mode 'target) default-bindir host-bindir)))
+                   ;; Respect install-name if specified
+                   (rtarget (or oname target)))
+               (addfiles (list (conc dest "/" rtarget exeext)))
+@@ -999,9 +989,7 @@
+          (ext (executable-extension platform))
+          (sname (prefix srcdir name))
+          (out (qs* (target-file (conc sname ext) mode) platform #t))
+-         (dest (if (eq? mode 'target)
+-                   default-bindir
+-                   (override-prefix "/bin" host-bindir)))
++         (dest (override-prefix "/bin" (if (eq? mode 'target) default-bindir host-bindir)))
+          (dfile (qs* dest platform #t))
+          (ddir (shell-variable "DESTDIR" platform))
+          (destf (qs* (conc dest "/" output-file ext) platform #t)))
+@@ -1052,19 +1040,13 @@
+ (define ((install-data name #!key files destination mode)
+          srcdir platform)
+   (install-random-files (or destination
+-                            (if (eq? mode 'target)
+-                                default-sharedir
+-                                (override-prefix "/share"
+-                                                 host-sharedir)))
++                            (override-prefix "/share" (if (eq? mode 'target) default-sharedir host-sharedir)))
+                         files mode srcdir platform))
+ 
+ (define ((install-c-include name #!key deps files destination mode) 
+          srcdir platform)
+   (install-random-files (or destination
+-                            (if (eq? mode 'target)
+-                                default-incdir
+-                                (override-prefix "/include"
+-                                                 host-incdir)))
++                            (override-prefix "/include" (if (eq? mode 'target) default-incdir host-incdir)))
+                         files mode srcdir platform))
+ 
+ ;; manage dependency-targets
diff --git a/pkgs/development/compilers/chicken/common/cross-chicken-install-6.patch b/pkgs/development/compilers/chicken/common/cross-chicken-install-6.patch
new file mode 100644
index 000000000000..5f94cdcdd51e
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/cross-chicken-install-6.patch
@@ -0,0 +1,132 @@
+--- a/egg-environment.scm
++++ b/egg-environment.scm
+@@ -110,9 +110,9 @@
+       (error "CHICKEN_INSTALL_PREFIX must be an absolute pathname" var2))))
+ 
+ (define (destination-repository mode #!optional run)
+-  (if (eq? 'target mode)
+-      (if run target-run-repo target-repo)
+-      (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
++  (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
++      (if (eq? 'target mode)
++          (if run target-run-repo target-repo)
+           host-repo)))
+ 
+ (define (probe-dir dir)           
+--- a/chicken-install.scm
++++ b/chicken-install.scm
+@@ -116,7 +116,8 @@
+ 
+ (define (repo-path)
+   (if (and cross-chicken (not host-extension))
+-      (##sys#split-path (destination-repository 'target))
++      (append (##sys#split-path (destination-repository 'target))
++              (##sys#split-path (or (get-environment-variable "NIX_CHICKEN_TARGET_REPOSITORY_PATH") "")))
+       (repository-path)))
+ 
+ (define (install-path)
+--- a/egg-compile.scm
++++ b/egg-compile.scm
+@@ -105,10 +105,10 @@
+ ;; this one overrides "destination-repository" in egg-environment to allow use of
+ ;; CHICKEN_INSTALL_PREFIX (via "override-prefix")
+ (define (effective-destination-repository mode #!optional run)
+-   (if (eq? 'target mode)
+-       (if run target-run-repo target-repo)
+-       (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
+-           (override-prefix (string-append "/lib/chicken/" (number->string binary-version))
++   (or (get-environment-variable "CHICKEN_INSTALL_REPOSITORY")
++       (override-prefix (string-append "/lib/chicken/" (number->string binary-version))
++                        (if (eq? 'target mode)
++                            (if run target-run-repo target-repo)
+                             host-repo))))
+ 
+ ;;; topological sort with cycle check
+@@ -139,9 +139,7 @@
+     (if (irregex-search '(: bos ".." ("\\/")) dest*)
+         (error "destination must be relative to CHICKEN install prefix" dest)
+         (normalize-pathname
+-         (make-pathname (if (eq? mode 'target)
+-                            default-prefix
+-                            (override-prefix "/" host-prefix))
++         (make-pathname (override-prefix "/" (if (eq? mode 'target) default-prefix host-prefix))
+                         dest*)))))
+ 
+ 
+@@ -314,9 +312,7 @@
+             (for-each compile-data/include (cddr info))
+             (checkfiles files target)
+             (let* ((dest (or (and dest (normalize-destination dest mode))
+-                             (if (eq? mode 'target)
+-                                 default-sharedir
+-                                 (override-prefix "/share" host-sharedir))))
++                             (override-prefix "/share" (if (eq? mode 'target) default-sharedir host-sharedir))))
+                    (dest (normalize-pathname (conc dest "/"))))
+               (addfiles (map (cut conc dest <>) files)))
+             (set! data
+@@ -344,9 +340,7 @@
+             (for-each compile-data/include (cddr info))
+             (checkfiles files target)
+             (let* ((dest (or (and dest (normalize-destination dest mode))
+-                             (if (eq? mode 'target)
+-                                 default-incdir
+-                                 (override-prefix "/include" host-incdir))))
++                             (override-prefix "/include" (if (eq? mode 'target) default-incdir host-incdir))))
+                    (dest (normalize-pathname (conc dest "/"))))
+               (addfiles (map (cut conc dest <>) files)))
+             (set! cinc
+@@ -360,9 +354,7 @@
+             (for-each compile-data/include (cddr info))
+             (checkfiles files target)
+             (let* ((dest (or (and dest (normalize-destination dest mode))
+-                             (if (eq? mode 'target)
+-                                 default-sharedir
+-                                 (override-prefix "/share" host-sharedir))))
++                             (override-prefix "/share" (if (eq? mode 'target) default-sharedir host-sharedir))))
+                    (dest (normalize-pathname (conc dest "/"))))
+               (addfiles (map (cut conc dest <>) files)))
+             (set! scminc
+@@ -381,9 +373,7 @@
+                       (oname #f)
+                       (opts opts))
+             (for-each compile-extension/program (cddr info))
+-            (let ((dest (if (eq? mode 'target)
+-                            default-bindir
+-                            (override-prefix "/bin" host-bindir)))
++            (let ((dest (override-prefix "/bin" (if (eq? mode 'target) default-bindir host-bindir)))
+                   ;; Respect install-name if specified
+                   (rtarget (or oname target)))
+               (addfiles (list (conc dest "/" rtarget exeext)))
+@@ -1029,9 +1019,7 @@
+          (ext (executable-extension platform))
+          (sname (prefix srcdir name))
+          (out (qs* (target-file (conc sname ext) mode)))
+-         (dest (if (eq? mode 'target)
+-                   default-bindir
+-                   (override-prefix "/bin" host-bindir)))
++         (dest (override-prefix "/bin" (if (eq? mode 'target) default-bindir host-bindir)))
+          (dfile (qs* dest))
+          (ddir (shell-variable "DESTDIR"))
+          (destf (qs* (conc dest "/" output-file ext))))
+@@ -1096,19 +1084,13 @@
+ (define ((install-data name #!key files destination mode)
+          srcdir platform)
+   (install-random-files (or destination
+-                            (if (eq? mode 'target)
+-                                default-sharedir
+-                                (override-prefix "/share"
+-                                                 host-sharedir)))
++                            (override-prefix "/share" (if (eq? mode 'target) default-sharedir host-sharedir)))
+                         files mode srcdir platform))
+ 
+ (define ((install-c-include name #!key deps files destination mode)
+          srcdir platform)
+   (install-random-files (or destination
+-                            (if (eq? mode 'target)
+-                                default-incdir
+-                                (override-prefix "/include"
+-                                                 host-incdir)))
++                            (override-prefix "/include" (if (eq? mode 'target) default-incdir host-incdir)))
+                         files mode srcdir platform))
+ 
+ ;; manage dependency-targets
diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
index f74235fec8b5..5c37d51e15ec 100644
--- a/pkgs/development/compilers/chicken/common/default.nix
+++ b/pkgs/development/compilers/chicken/common/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
-  makeScopeWithSplicing',
+  stdenv,
+  newScope,
   generateSplicesForMkScope,
   splicePackages,
   fetchurl,
@@ -21,115 +22,150 @@
   # removed from the dependency lists instead of marking those eggs as broken.
   # Which modules are built in changes between releases, hence the argument.
   invalidDependencies,
+  # Packages to add to the set, such as tools written in CHICKEN.
+  extraPackages ? (_self: { }),
 }:
 let
   # Upstream serves eggs per major release, so the major version selects both
   # the egg channel and the documentation it is described in.
   majorVersion = lib.versions.major version;
-in
-makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope attrPath;
-  f = self: {
-
-    fetchegg =
-      {
-        pname,
-        version,
-        sha256,
-        ...
-      }:
-      fetchurl {
-        inherit sha256;
-        url = "https://code.call-cc.org/egg-tarballs/${majorVersion}/${pname}/${pname}-${version}.tar.gz";
-      };
-
-    eggDerivation = self.callPackage ./eggDerivation.nix { inherit overridesFile; };
 
-    chicken = self.callPackage ./chicken.nix {
-      inherit
-        version
-        hash
-        binaryVersion
-        postPatch
-        ;
-    };
+  isCross = !lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform;
 
-    chickenEggs = lib.recurseIntoAttrs (
-      lib.makeScopeWithSplicing'
-        {
-          inherit splicePackages;
-          inherit (self) newScope;
+  # Makes a package set as lib.makeScopeWithSplicing' does, with packages
+  # taking the sets for the other platforms and returning f. Unlike there,
+  # overrideScope applies to the sets for the other platforms, too, so that
+  # overrides hold when cross-compiling. Those sets are made anew with the
+  # extension rather than extended, so that an extension they already have,
+  # such as from an overlay, is not applied twice.
+  makeScope =
+    {
+      newScope,
+      otherSplices,
+      packages,
+    }:
+    let
+      withExtension =
+        extension:
+        let
+          splices =
+            if extension == null then
+              otherSplices
+            else
+              # selfTargetTarget is empty where there are no target packages.
+              lib.mapAttrs (
+                _: splice: if splice ? __withExtension then splice.__withExtension extension else splice
+              ) otherSplices;
+          f = packages splices;
+        in
+        lib.makeScopeWithSplicing' { inherit splicePackages newScope; } {
+          otherSplices = splices;
+          f = if extension == null then f else lib.extends extension f;
         }
+        // {
+          overrideScope =
+            g: withExtension (if extension == null then g else lib.composeExtensions extension g);
+          __withExtension = withExtension;
+        };
+    in
+    withExtension null;
+in
+makeScope {
+  inherit newScope;
+  otherSplices = generateSplicesForMkScope attrPath;
+  packages =
+    otherSplices: self:
+    {
+      fetchegg =
         {
-          otherSplices = generateSplicesForMkScope [
-            attrPath
-            "chickenEggs"
-          ];
-          f =
-            eggself:
-            (lib.mapAttrs (
-              pname:
-              eggData@{
-                version,
-                synopsis,
-                dependencies,
-                license,
-                ...
-              }:
-              let
-                eggDependencies = lib.subtractLists invalidDependencies dependencies;
-              in
-              # Taking the dependencies through callPackage gets them spliced, so
-              # eggDerivation can use them both on the build platform (to compile
-              # against) and on the host platform (to run with).
-              eggself.callPackage (lib.setFunctionArgs (
-                deps:
-                self.eggDerivation {
-                  inherit pname version;
-                  src = self.fetchegg (eggData // { inherit pname; });
-                  propagatedBuildInputs = map (x: deps.${x}) eggDependencies;
-                  meta.homepage = "https://wiki.call-cc.org/eggref/${majorVersion}/${pname}";
-                  meta.description = synopsis;
-                  meta.license =
-                    (
-                      lib.licenses
-                      // {
-                        "agpl" = lib.licenses.agpl3Only;
-                        "artistic" = lib.licenses.artistic2;
-                        "bsd" = lib.licenses.bsd3;
-                        "bsd-0-clause" = lib.licenses.bsd0;
-                        "bsd-1-clause" = lib.licenses.bsd1;
-                        "bsd-2" = lib.licenses.bsd2;
-                        "bsd-2-clause" = lib.licenses.bsd2;
-                        "bsd-3" = lib.licenses.bsd3;
-                        "bsd-3-clause" = lib.licenses.bsd3;
-                        "gpl" = lib.licenses.gpl3Only;
-                        "gpl-2" = lib.licenses.gpl2Only;
-                        "gplv2" = lib.licenses.gpl2Only;
-                        "gpl-3" = lib.licenses.gpl3Only;
-                        "gpl-3.0" = lib.licenses.gpl3Only;
-                        "gplv3" = lib.licenses.gpl3Only;
-                        "lgpl" = lib.licenses.lgpl3Only;
-                        "lgpl-2" = lib.licenses.lgpl2Only;
-                        "lgpl-2.0+" = lib.licenses.lgpl2Plus;
-                        "lgpl-2.1" = lib.licenses.lgpl21Only;
-                        "lgpl-2.1-or-later" = lib.licenses.lgpl21Plus;
-                        "lgpl-3" = lib.licenses.lgpl3Only;
-                        "lgplv3" = lib.licenses.lgpl3Only;
-                        "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
-                        "licenseref-owl-0.9.4" = lib.licenses.owl094;
-                        "public-domain" = lib.licenses.publicDomain;
-                        "srfi" = lib.licenses.bsd3;
-                        "unicode" = lib.licenses.ucd;
-                        "unknown" = lib.licenses.free;
-                        "zlib-acknowledgement" = lib.licenses.zlib;
-                      }
-                    ).${license} or license;
-                }
-              ) (lib.genAttrs eggDependencies (_: true))) { }
-            ) (lib.importTOML depsFile));
-        }
-    );
+          pname,
+          version,
+          sha256,
+          ...
+        }:
+        fetchurl {
+          inherit sha256;
+          url = "https://code.call-cc.org/egg-tarballs/${majorVersion}/${pname}/${pname}-${version}.tar.gz";
+        };
+
+      eggDerivation = self.callPackage ./eggDerivation.nix { inherit overridesFile; };
+
+      chicken = self.callPackage ./chicken.nix {
+        inherit
+          version
+          hash
+          binaryVersion
+          postPatch
+          ;
+        # When it is a cross chicken, the runtime it compiles against, and the
+        # chicken that compiles its tools anew.
+        targetChicken = otherSplices.selfTargetTarget.chicken;
+        buildChicken = otherSplices.selfBuildHost.chicken;
+      };
 
-  };
+      chickenEggs = lib.recurseIntoAttrs (makeScope {
+        inherit (self) newScope;
+        otherSplices = lib.mapAttrs (_: splice: splice.chickenEggs or { }) otherSplices;
+        packages =
+          eggSplices: eggself:
+          lib.mapAttrs (
+            pname:
+            eggData@{
+              version,
+              synopsis,
+              dependencies,
+              license,
+              ...
+            }:
+            let
+              eggDependencies = lib.subtractLists invalidDependencies dependencies;
+            in
+            self.eggDerivation {
+              inherit pname version;
+              src = self.fetchegg (eggData // { inherit pname; });
+              propagatedBuildInputs = map (x: eggself.${x}) eggDependencies;
+              # When cross-compiling, this egg built for the build platform.
+              buildPlatformEgg = if isCross then eggSplices.selfBuildHost.${pname} else null;
+              meta.homepage = "https://wiki.call-cc.org/eggref/${majorVersion}/${pname}";
+              meta.description = synopsis;
+              meta.license =
+                (
+                  lib.licenses
+                  // {
+                    "agpl" = lib.licenses.agpl3Only;
+                    "artistic" = lib.licenses.artistic2;
+                    "bsd" = lib.licenses.bsd3;
+                    "bsd-0-clause" = lib.licenses.bsd0;
+                    "bsd-1-clause" = lib.licenses.bsd1;
+                    "bsd-2" = lib.licenses.bsd2;
+                    "bsd-2-clause" = lib.licenses.bsd2;
+                    "bsd-3" = lib.licenses.bsd3;
+                    "bsd-3-clause" = lib.licenses.bsd3;
+                    "gpl" = lib.licenses.gpl3Only;
+                    "gpl-2" = lib.licenses.gpl2Only;
+                    "gplv2" = lib.licenses.gpl2Only;
+                    "gpl-3" = lib.licenses.gpl3Only;
+                    "gpl-3.0" = lib.licenses.gpl3Only;
+                    "gplv3" = lib.licenses.gpl3Only;
+                    "lgpl" = lib.licenses.lgpl3Only;
+                    "lgpl-2" = lib.licenses.lgpl2Only;
+                    "lgpl-2.0+" = lib.licenses.lgpl2Plus;
+                    "lgpl-2.1" = lib.licenses.lgpl21Only;
+                    "lgpl-2.1-or-later" = lib.licenses.lgpl21Plus;
+                    "lgpl-3" = lib.licenses.lgpl3Only;
+                    "lgplv3" = lib.licenses.lgpl3Only;
+                    "lgpl-3.0-or-later" = lib.licenses.lgpl3Plus;
+                    "licenseref-owl-0.9.4" = lib.licenses.owl094;
+                    "public-domain" = lib.licenses.publicDomain;
+                    "srfi" = lib.licenses.bsd3;
+                    "unicode" = lib.licenses.ucd;
+                    "unknown" = lib.licenses.free;
+                    "zlib-acknowledgement" = lib.licenses.zlib;
+                  }
+                ).${license} or license;
+            }
+          ) (lib.importTOML depsFile);
+      });
+    }
+    // extraPackages self;
 }
diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index 604cbc231c74..34bedbdaa5e0 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -15,13 +15,25 @@ let
   # dependencies is built for the platform that list is for.
   overrides = callPackage overridesFile { pkgs = __splicedPackages; };
 
+  # When cross-compiling, the chicken in nativeBuildInputs is a cross chicken.
+  # Its chicken-install would build every egg twice: once for the build
+  # platform, which the build platform's egg set provides already, and once for
+  # the target. -target has it build only the latter.
+  isCross = !lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform;
   binaryVersion = toString chicken.binaryVersion;
+
+  # The chicken that runs where the egg does, which the egg links to and its
+  # programs run with. Spliced, chicken alone is the one compiling for the
+  # target platform, which is a cross chicken in the build platform's egg set
+  # of a cross-compiled one, as that set's target is the host platform.
+  hostChicken = chicken.__spliced.hostHost or chicken;
 in
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
 
   excludeDrvArgNames = [
     "name"
+    "buildPlatformEgg"
   ];
 
   extendDrvArgs =
@@ -30,6 +42,10 @@ lib.extendMkDerivation {
       src,
       chickenInstallFlags ? [ ],
       cscOptions ? [ ],
+      # When cross-compiling, this egg built for the build platform, for
+      # compiling what imports it and for eggs which load parts of themselves
+      # while being compiled.
+      buildPlatformEgg ? null,
       ...
     }@args:
 
@@ -44,6 +60,7 @@ lib.extendMkDerivation {
           assert nameVersionAssertion (args ? name && !args ? version);
           lib.getName args.name;
       version = if args ? version then args.version else lib.getVersion args.name;
+      allChickenInstallFlags = chickenInstallFlags ++ lib.optional isCross "-target";
     in
     {
       pname = "chicken-${pname}";
@@ -59,7 +76,10 @@ lib.extendMkDerivation {
         makeWrapper
       ]
       ++ args.nativeBuildInputs or [ ];
-      buildInputs = [ chicken ] ++ args.buildInputs or [ ];
+      # The runtime the egg is compiled against and links to, which, with
+      # strictDeps, the chicken in nativeBuildInputs does not provide when
+      # cross-compiling.
+      buildInputs = [ hostChicken ] ++ args.buildInputs or [ ];
 
       strictDeps = args.strictDeps or true;
 
@@ -69,22 +89,36 @@ lib.extendMkDerivation {
       // args.env or { };
 
       buildPhase =
-        args.buildPhase or ''
-          runHook preBuild
+        args.buildPhase or (
+          ''
+            runHook preBuild
+
+            # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
+            # when building an egg from the current directory, and the cache defaults
+            # to a location under HOME, which is not writable in the sandbox. The
+            # cache itself stays empty: with -cached, chicken-install builds the
+            # unpacked egg in place. The install phase runs in the same shell, so it
+            # inherits this.
+            export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
+            mkdir -p "$CHICKEN_EGG_CACHE"
+
+          ''
+          + lib.optionalString (buildPlatformEgg != null) ''
+            # Eggs whose modules are needed while compiling others, such as for
+            # their macros, rely on those built for the build platform being in
+            # the build directory, where the compiler looks first. Those are the
+            # ones the egg installs.
+            for file in ${buildPlatformEgg}/lib/chicken/${binaryVersion}/*.so; do
+              [[ -e "''${file##*/}" ]] || ln -s "$file" .
+            done
 
-          # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
-          # when building an egg from the current directory, and the cache defaults
-          # to a location under HOME, which is not writable in the sandbox. The
-          # cache itself stays empty: with -cached, chicken-install builds the
-          # unpacked egg in place. The install phase runs in the same shell, so it
-          # inherits this.
-          export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
-          mkdir -p "$CHICKEN_EGG_CACHE"
+          ''
+          + ''
+            chicken-install -cached -no-install ${lib.escapeShellArgs allChickenInstallFlags}
 
-          chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
-
-          runHook postBuild
-        '';
+            runHook postBuild
+          ''
+        );
 
       installPhase =
         args.installPhase or ''
@@ -93,7 +127,7 @@ lib.extendMkDerivation {
           repository=$out/lib/chicken/${binaryVersion}
           export CHICKEN_INSTALL_PREFIX=$out
           export CHICKEN_INSTALL_REPOSITORY=$repository
-          chicken-install -cached -host ${lib.escapeShellArgs chickenInstallFlags}
+          chicken-install -cached ${lib.escapeShellArgs allChickenInstallFlags}
 
           # What only the compiler and the egg tools use goes to dev, so that eggs
           # loaded at run time do not bring it along: objects and link files, for
@@ -116,8 +150,8 @@ lib.extendMkDerivation {
           # ones holding extensions and import libraries, in the out outputs, and
           # that of the runtime, with the core modules, as setting
           # CHICKEN_REPOSITORY_PATH replaces it.
-          runtimeRepositories=$repository:${lib.getLib chicken}/lib/chicken/${binaryVersion}
-          IFS=: read -ra repositories <<< "''${CHICKEN_REPOSITORY_PATH-}"
+          runtimeRepositories=$repository:${lib.getLib hostChicken}/lib/chicken/${binaryVersion}
+          IFS=: read -ra repositories <<< "''${NIX_CHICKEN_TARGET_REPOSITORY_PATH-}"
           for dependency in "''${repositories[@]}"; do
             for library in "$dependency"/*.so; do
               if [[ -e "$library" && ":$runtimeRepositories:" != *":$dependency:"* ]]; then
@@ -131,8 +165,8 @@ lib.extendMkDerivation {
           do
             wrapProgram $f \
               --prefix CHICKEN_REPOSITORY_PATH : "$runtimeRepositories" \
-              --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
-              --prefix PATH : "$out/bin:${chicken}/bin"
+              --prefix CHICKEN_INCLUDE_PATH : "$NIX_CHICKEN_TARGET_INCLUDE_PATH:$out/share" \
+              --prefix PATH : "$out/bin:${hostChicken}/bin"
           done
 
           runHook postInstall
@@ -140,6 +174,40 @@ lib.extendMkDerivation {
 
       dontConfigure = args.dontConfigure or true;
 
+      # Custom build scripts of eggs, and the helpers they use to probe for
+      # libraries, call the C toolchain and pkg-config by their plain names,
+      # which do not exist when cross-compiling. As only code for the target is
+      # built, they are made to mean the target's tools.
+      ${if isCross then "preBuildPhases" else null} = [ "chickenCrossToolsPhase" ];
+      ${if isCross then "chickenCrossToolsPhase" else null} = ''
+        mkdir -p "$NIX_BUILD_TOP/chicken-cross-tools"
+        for tool in cc:CC gcc:CC c++:CXX g++:CXX ar:AR pkg-config:PKG_CONFIG; do
+          name=''${tool%:*}
+          var=''${tool#*:}
+          if [[ -n "''${!var-}" ]]; then
+            ln -s "$(command -v "''${!var}")" "$NIX_BUILD_TOP/chicken-cross-tools/$name"
+          fi
+        done
+        export PATH="$NIX_BUILD_TOP/chicken-cross-tools:$PATH"
+      '';
+
+      # Compiling code that imports an egg loads the egg, so the cross chicken
+      # needs it built for the build platform. Propagating that build puts it,
+      # along with the eggs it depends on, in the nativeBuildInputs of whatever
+      # takes this egg as a build input. It is only added once the egg is
+      # built, as the egg must not see its own declarations while compiling
+      # itself, which propagatedNativeBuildInputs would also give it.
+      # buildPlatformEgg is this egg spliced, so only values may look at it;
+      # attribute names depending on it would recurse infinitely.
+      ${if isCross then "preFixupPhases" else null} = lib.optional (
+        buildPlatformEgg != null
+      ) "chickenPropagateBuildPlatformEggPhase";
+      ${if isCross then "chickenPropagateBuildPlatformEggPhase" else null} =
+        lib.optionalString (buildPlatformEgg != null)
+          ''
+            appendToVar propagatedNativeBuildInputs ${lib.getDev buildPlatformEgg}
+          '';
+
       passthru = {
         eggName = pname;
       }
diff --git a/pkgs/development/compilers/chicken/common/ensure-target-marker.patch b/pkgs/development/compilers/chicken/common/ensure-target-marker.patch
new file mode 100644
index 000000000000..aa0956268323
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/ensure-target-marker.patch
@@ -0,0 +1,44 @@
+From 53b5a8d84c414c9b61c47e3877e5d465bcf8c285 Mon Sep 17 00:00:00 2001
+From: felix <felix@call-with-current-continuation.org>
+Date: Thu, 22 Oct 2026 21:29:44 +0200
+Subject: [PATCH] ensure target marker is properly applied for cross builds
+
+(thanks to Jared Baur)
+
+Upstream: https://code.call-cc.org/githtml/chicken-core/master/commits/53b5a8d84c414c9b61c47e3877e5d465bcf8c285.html
+(manual/Acknowledgements change dropped: release tarballs do not ship manual/)
+---
+ egg-compile.scm | 13 ++++++++++---
+ 1 file changed, 10 insertions(+), 3 deletions(-)
+
+diff --git a/egg-compile.scm b/egg-compile.scm
+index 80e59363..56d367a0 100644
+--- a/egg-compile.scm
++++ b/egg-compile.scm
+@@ -686,8 +686,10 @@
+ 			 platform)
+     (when (pair? link-objects)
+       (let ((lobjs (filelist srcdir
+-                             (map (cut conc <> ".static" (object-extension platform))
+-                               link-objects))))
++                             (map (lambda (lo)
++                                    (target-file (conc lo ".static" (object-extension platform))
++                                                 mode))
++                              link-objects))))
+ 	(print-build-command (list out3)
+ 			     `(,out2 ,@lobjs)
+ 			     `(,target-librarian ,target-librarian-options ,out3 ,out2 ,@lobjs)
+@@ -1208,7 +1210,12 @@ EOF
+ 	      str)))
+ 
+ (define (target-file fname mode)
+-  (if (eq? mode 'target) (string-append fname ".target") fname))
++  (if (eq? mode 'target)
++      (make-pathname
++        (pathname-directory fname)
++        (string-append (pathname-file fname) ".target")
++        (pathname-extension fname))
++      fname))
+ 
+ (define (joins strs platform)
+   (string-intersperse (map qs* strs) " "))
diff --git a/pkgs/development/compilers/chicken/common/setup-hook.sh b/pkgs/development/compilers/chicken/common/setup-hook.sh
index 834bffc1b6e7..13b93ffcd7db 100644
--- a/pkgs/development/compilers/chicken/common/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/common/setup-hook.sh
@@ -3,4 +3,12 @@ addChickenRepositoryPath() {
     addToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share"
 }
 
-addEnvHooks "$targetOffset" addChickenRepositoryPath
+# The eggs that compiled code runs with. They differ from the ones above only
+# when cross-compiling, and serve for linking and wrapping programs.
+addChickenTargetRepositoryPath() {
+    addToSearchPathWithCustomDelimiter : NIX_CHICKEN_TARGET_REPOSITORY_PATH "$1/lib/chicken/@binaryVersion@"
+    addToSearchPathWithCustomDelimiter : NIX_CHICKEN_TARGET_INCLUDE_PATH "$1/share"
+}
+
+addEnvHooks "@compileTimeOffset@" addChickenRepositoryPath
+addEnvHooks "$targetOffset" addChickenTargetRepositoryPath
