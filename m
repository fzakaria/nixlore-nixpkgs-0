From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chickenPackages.eggDerivation: use lib.extendMkDerivation and a dev output
Date: Fri, 09 Oct 2026 04:39:23 +0000
Message-ID: <571984.patch.c50b3c5d3db5@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984/commits/c50b3c5d3db5e2ee344e49cf998bf6debf852176
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency lists (nativeBuildInputs, buildInputs, etc.) are now
extended rather than replaced. Egg dependencies are now passed through
to propagatedBuildInputs instead.

Object and link files and egg-info files are only used at build time, so
they are moved into the `dev` output. We patch the egg-info file of each
egg since we need to point to the correct output when listing installed
files (used by, for example, chicken-status).
---
 doc/languages-frameworks/chicken.section.md   |   8 +-
 doc/release-notes/rl-2611.section.md          |   2 +
 .../compilers/chicken/common/default.nix      |   2 +-
 .../chicken/common/eggDerivation.nix          | 232 +++++++++++-------
 .../chicken/common/patch-egg-info.scm         |  31 +++
 5 files changed, 175 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/development/compilers/chicken/common/patch-egg-info.scm

diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
index e284b0c586e5..13a482e3906f 100644
--- a/doc/languages-frameworks/chicken.section.md
+++ b/doc/languages-frameworks/chicken.section.md
@@ -48,12 +48,8 @@ might write:
 Both `chicken` and its eggs have a setup hook which configures the environment
 variables `CHICKEN_INCLUDE_PATH` and `CHICKEN_REPOSITORY_PATH`.
 
-What compiled programs use at run time is kept apart from what is only used to
-build them, so that they can be deployed without the rest:
-
-* `chicken` puts `libchicken` and the repository of its core modules in its
-  `lib` output, which is all that programs refer to. Its tools and headers,
-  which refer to the C compiler, are in `out`.
+`chicken` puts its runtime in the `lib` output, and eggs put what is only used
+to build against them in `dev`.
 
 ## Updating Eggs {#sec-chicken-updating-eggs}
 
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 9cc6eb32f6d0..6398e8b0da2e 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -444,6 +444,8 @@
 
 - `qlcplus` has been updated to 5.2.2 and now uses its new Qt 6 based interface.
 
+- `chicken` and `eggDerivation` now produce multi-output derivations for storing runtime artifacts separate from build-time artifacts.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
index ae4fd513d9db..fd36cc2977d1 100644
--- a/pkgs/development/compilers/chicken/common/default.nix
+++ b/pkgs/development/compilers/chicken/common/default.nix
@@ -62,7 +62,7 @@ lib.makeScope newScope (self: {
         self.eggDerivation {
           inherit pname version;
           src = self.fetchegg (eggData // { inherit pname; });
-          buildInputs = map (x: eggself.${x}) (lib.subtractLists invalidDependencies dependencies);
+          propagatedBuildInputs = map (x: eggself.${x}) (lib.subtractLists invalidDependencies dependencies);
           meta.homepage = "https://wiki.call-cc.org/eggref/${majorVersion}/${pname}";
           meta.description = synopsis;
           meta.license =
diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index cf7b7ec97469..7e56a9a66241 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -8,101 +8,147 @@
   # Release-specific arguments, supplied by the per-release directory.
   overridesFile,
 }:
-{
-  src,
-  buildInputs ? [ ],
-  chickenInstallFlags ? [ ],
-  cscOptions ? [ ],
-  ...
-}@args:
 
 let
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
   overrides = callPackage overridesFile { };
-  override = if builtins.hasAttr pname overrides then builtins.getAttr pname overrides else lib.id;
+
+  binaryVersion = toString chicken.binaryVersion;
 in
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
-
-      # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
-      # when building an egg from the current directory, and the cache defaults
-      # to a location under HOME, which is not writable in the sandbox. The
-      # cache itself stays empty: with -cached, chicken-install builds the
-      # unpacked egg in place. The install phase runs in the same shell, so it
-      # inherits this.
-      export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
-      mkdir -p "$CHICKEN_EGG_CACHE"
-
-      chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
-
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
-      # Patching the generated .egg-info instead of the original .egg to work
-      # around https://bugs.call-cc.org/ticket/1855, which is unfixed as of
-      # CHICKEN 6.0.0: eggs whose .egg carries no version property are
-      # installed without one.
-      csi -e "(write (cons '(version \"${version}\") (read)))" < "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info" > "${pname}.egg-info.new"
-      mv "${pname}.egg-info.new" "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info"
-
-      for f in $out/bin/*
-      do
-        wrapProgram $f \
-          --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
-          --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
-          --prefix PATH : "$out/bin:${chicken}/bin"
-      done
-
-      runHook postInstall
-    '';
-
-    dontConfigure = true;
-
-    meta = (args.meta or { }) // {
-      inherit (chicken.meta) platforms;
-      maintainers = lib.lists.unique ((args.meta.maintainers or [ ]) ++ chicken.meta.maintainers);
-    };
-  }
-  // removeAttrs args [
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
     "name"
-    "pname"
-    "version"
-    "buildInputs"
-    "meta"
-  ]
-)).overrideAttrs
-  override
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      src,
+      chickenInstallFlags ? [ ],
+      cscOptions ? [ ],
+      ...
+    }@args:
+
+    let
+      nameVersionAssertion =
+        pred: lib.assertMsg pred "either name or both pname and version must be given";
+      pname =
+        if args ? pname then
+          assert nameVersionAssertion (!args ? name && args ? version);
+          args.pname
+        else
+          assert nameVersionAssertion (args ? name && !args ? version);
+          lib.getName args.name;
+      version = if args ? version then args.version else lib.getVersion args.name;
+    in
+    {
+      pname = "chicken-${pname}";
+      inherit version;
+      # Eggs are found in dev, which propagates out and the eggs they depend on.
+      outputs =
+        args.outputs or [
+          "out"
+          "dev"
+        ];
+      nativeBuildInputs = [
+        chicken
+        makeWrapper
+      ]
+      ++ args.nativeBuildInputs or [ ];
+      buildInputs = [ chicken ] ++ args.buildInputs or [ ];
+
+      strictDeps = args.strictDeps or true;
+
+      env = {
+        CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
+      }
+      // args.env or { };
+
+      buildPhase =
+        args.buildPhase or ''
+          runHook preBuild
+
+          # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
+          # when building an egg from the current directory, and the cache defaults
+          # to a location under HOME, which is not writable in the sandbox. The
+          # cache itself stays empty: with -cached, chicken-install builds the
+          # unpacked egg in place. The install phase runs in the same shell, so it
+          # inherits this.
+          export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
+          mkdir -p "$CHICKEN_EGG_CACHE"
+
+          chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
+
+          runHook postBuild
+        '';
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          repository=$out/lib/chicken/${binaryVersion}
+          export CHICKEN_INSTALL_PREFIX=$out
+          export CHICKEN_INSTALL_REPOSITORY=$repository
+          chicken-install -cached -host ${lib.escapeShellArgs chickenInstallFlags}
+
+          # What only the compiler and the egg tools use goes to dev, so that eggs
+          # loaded at run time do not bring it along: objects and link files, for
+          # linking statically, type and inlining information, and the .egg-info,
+          # by which chicken-install finds that the egg is installed.
+          devRepository=$dev/lib/chicken/${binaryVersion}
+          mkdir -p "$devRepository"
+          for file in "$repository"/*.{o,a,link,types,inline,egg-info}; do
+            if [[ -e "$file" ]]; then
+              mv "$file" "$devRepository/"
+            fi
+          done
+
+          # Patching the generated .egg-info instead of the original .egg; see the
+          # script for why.
+          csi -s ${./patch-egg-info.scm} ${lib.escapeShellArg version} "$devRepository" < "$devRepository/${pname}.egg-info" > "${pname}.egg-info.new"
+          mv "${pname}.egg-info.new" "$devRepository/${pname}.egg-info"
+
+          # Programs run with the repositories of the eggs they use, which are the
+          # ones holding extensions and import libraries, in the out outputs, and
+          # that of the runtime, with the core modules, as setting
+          # CHICKEN_REPOSITORY_PATH replaces it.
+          runtimeRepositories=$repository:${lib.getLib chicken}/lib/chicken/${binaryVersion}
+          IFS=: read -ra repositories <<< "''${CHICKEN_REPOSITORY_PATH-}"
+          for dependency in "''${repositories[@]}"; do
+            for library in "$dependency"/*.so; do
+              if [[ -e "$library" && ":$runtimeRepositories:" != *":$dependency:"* ]]; then
+                runtimeRepositories+=":$dependency"
+              fi
+              break
+            done
+          done
+
+          for f in $out/bin/*
+          do
+            wrapProgram $f \
+              --prefix CHICKEN_REPOSITORY_PATH : "$runtimeRepositories" \
+              --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
+              --prefix PATH : "$out/bin:${chicken}/bin"
+          done
+
+          runHook postInstall
+        '';
+
+      dontConfigure = args.dontConfigure or true;
+
+      passthru = {
+        eggName = pname;
+      }
+      // args.passthru or { };
+
+      meta = (args.meta or { }) // {
+        inherit (chicken.meta) platforms;
+        maintainers = lib.lists.unique ((args.meta.maintainers or [ ]) ++ chicken.meta.maintainers);
+      };
+    };
+
+  # Overrides are applied to the finished derivation, so that they see and
+  # extend its final attributes rather than the arguments.
+  transformDrv = drv: drv.overrideAttrs (overrides.${drv.eggName} or lib.id);
+}
diff --git a/pkgs/development/compilers/chicken/common/patch-egg-info.scm b/pkgs/development/compilers/chicken/common/patch-egg-info.scm
new file mode 100644
index 000000000000..b7b2b3d1dbd4
--- /dev/null
+++ b/pkgs/development/compilers/chicken/common/patch-egg-info.scm
@@ -0,0 +1,31 @@
+;; Reads the .egg-info of an installed egg from standard input and writes it
+;; back with the version given as the first argument, and with the installed
+;; files moved to the repository given as the second argument listed there.
+;;
+;; The version works around https://bugs.call-cc.org/ticket/1855, which is
+;; unfixed as of CHICKEN 6.0.0: eggs whose .egg carries no version property are
+;; installed without one. The installed files are shown by chicken-status; the
+;; .egg-info is in the dev output with the files moved there, so it may refer
+;; to both outputs.
+
+(import (chicken base) (chicken file) (chicken pathname)
+        (chicken process-context))
+
+(define version (car (command-line-arguments)))
+(define moved-to (cadr (command-line-arguments)))
+
+(define (installed files)
+  (if (null? files)
+      '()
+      (let ((moved (make-pathname moved-to (pathname-strip-directory (car files)))))
+        (cond ((file-exists? (car files)) (cons (car files) (installed (cdr files))))
+              ((file-exists? moved) (cons moved (installed (cdr files))))
+              (else (installed (cdr files)))))))
+
+(write
+ (cons (list 'version version)
+       (map (lambda (property)
+              (if (eq? (car property) 'installed-files)
+                  (cons 'installed-files (installed (cdr property)))
+                  property))
+            (read))))
