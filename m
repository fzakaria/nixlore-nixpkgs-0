From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] stdenv: preserve package stages and compiler resource roles
Date: Fri, 24 Jul 2026 02:02:47 +0000
Message-ID: <545092.patch.071b0513a2c9@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/071b0513a2c97030669d81568b2b278803c5d9e4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain originating stages when selecting companion package graphs and replay compiler constructors with the corresponding resource providers. Preserve declared output collections and distinguish Meson HOST and TARGET machines.

Assisted-by: Codex
---
 doc/hooks/cmake.section.md                    |   3 +-
 doc/stdenv/cross-compilation.chapter.md       |  29 ++
 pkgs/build-support/lib/meson.nix              |  67 +++--
 .../setup-hooks/multiple-outputs.sh           |   8 +-
 pkgs/stdenv/adapters.nix                      |  17 +-
 pkgs/stdenv/booter.nix                        | 257 ++++++++++++------
 pkgs/stdenv/cross/adapt-stdenv.nix            |  43 +++
 pkgs/stdenv/cross/default.nix                 |  57 ++--
 pkgs/stdenv/generic/default.nix               |   7 +-
 pkgs/test/default.nix                         |   2 +
 pkgs/test/meson/default.nix                   |  71 +++++
 pkgs/test/stdenv/hooks.nix                    |  47 +++-
 pkgs/test/top-level/default.nix               |   3 +
 .../test/top-level/spliced-package-graphs.nix |  52 ++++
 pkgs/test/top-level/stage-projection.nix      | 186 +++++++++++++
 pkgs/top-level/default.nix                    |  51 +++-
 pkgs/top-level/splice.nix                     |   7 +-
 pkgs/top-level/stage.nix                      |   5 +
 18 files changed, 751 insertions(+), 161 deletions(-)
 create mode 100644 pkgs/stdenv/cross/adapt-stdenv.nix
 create mode 100644 pkgs/test/meson/default.nix
 create mode 100644 pkgs/test/top-level/spliced-package-graphs.nix
 create mode 100644 pkgs/test/top-level/stage-projection.nix

diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index afaa5b21bcf1..22c85463481c 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -5,7 +5,8 @@ Overrides the default configure phase to run the CMake command.
 By default, we use the Make generator of CMake.
 But when Ninja is also available as a `nativeBuildInput`, this setup hook will detect that and use the ninja generator.
 
-Dependencies are added automatically to `CMAKE_PREFIX_PATH` so that packages are correctly detected by CMake.
+Dependencies are added automatically to `NIXPKGS_CMAKE_PREFIX_PATH` for package, header, and library discovery.
+Nixpkgs patches CMake to exclude this variable from program searches, keeping library discovery separate from BUILD tools found through `PATH`.
 Some additional flags are passed in to give similar behavior to configure-based packages.
 
 By default, parallel building is enabled as CMake supports parallel building almost everywhere.
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index ea707ceba677..0fcb700ba6a6 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -131,6 +131,30 @@ software floating point emulation.  `libgcc` would be a "target→ *" dependency
 
 * If `g++` itself linked against `libgccjit.so` (for example, to allow compile-time-evaluated C++ expressions), then the `libgccjit` package used to provide this functionality would be a "host→ host" dependency of `g++`: it is code which runs on the `host` and emits code for execution on the `host`.
 
+Build-system integration must preserve these distinctions for each use of a tool.
+A single build can compile and execute a BUILD generator, then compile a HOST library using its generated files.
+The platform on which `make`, CMake, or Meson executes does not determine the platform of every artifact it builds.
+Likewise, a `pkg-config` executable can run on BUILD while describing HOST libraries; its execution platform does not determine which dependencies it should query.
+
+The build system or project must express those uses before an adapter can select their tools and dependencies.
+Meson cross configurations provide separate BUILD and HOST compiler/dependency contexts through `native: true` and `native: false`; native configurations combine them.
+Machine files express those contexts even when their platforms are equal. Distinct TARGET machine metadata requires a declared `target_machine`; it does not provide a third compiler/dependency context.
+CMake fixes one compiler per language for a build tree; native generators must be supplied separately or built through a project-supported native build, as LLVM does with its BUILD TableGen dependency.
+`CMAKE_<LANG>_COMPILER_TARGET` describes the code being compiled for that project (Nix HOST), not the future target of a compiler produced by the project.
+GNU make and bmake execute project-defined rules: `CC_FOR_BUILD`, `BUILD_CC`, and `HOST_CC` are not interchangeable conventions.
+For example, libgrapheme uses `BUILD_CC` for its generators, whereas QEmacs calls its generator compiler `HOST_CC`.
+An adapter must follow that project's contract, including its override precedence, rather than project one compiler role over the entire build process.
+Existing configuration choices determine the available contexts; inherited `*_FOR_BUILD` variables alone do not request a different configuration mode.
+An adapter cannot promise independent contexts when the selected build-system configuration combines them.
+Selecting distinct build-system contexts does not by itself isolate an executable's inherited flags; see the [CC Wrapper](#cc-wrapper) for its handling of multiple roles.
+Collectors can also merge contexts before any tool runs: CMake's setup hook appends every registered role to one `NIXPKGS_CMAKE_PREFIX_PATH`, and Swift's module collector appends to unsuffixed `NIX_SWIFTFLAGS_COMPILE` and `NIX_LDFLAGS`.
+With both BUILD and HOST roles registered, `strictDeps` restricts which dependencies reach each callback but does not separate these resulting variables.
+Selecting a compiler for one role cannot recover dependency provenance already discarded by these collectors.
+
+Execution of generated programs is a separate requirement from selecting their compiler.
+Providing an emulator only enables commands that actually use it; arbitrary recipe commands do not acquire an execution wrapper automatically.
+Keep BUILD tools available independently of HOST library search paths, and supply headers and libraries through their declared interfaces rather than requiring a common filesystem prefix.
+
 ### Cross packaging cookbook {#ssec-cross-cookbook}
 
 Some frequently encountered problems when packaging for cross-compilation should be answered here. Ideally, the information above is exhaustive, so this section cannot provide any new information, but it is ludicrous and cruel to expect everyone to spend effort working through the interaction of many features just to figure out the same answer to the same common problem. Feel free to add to this list!
@@ -203,6 +227,11 @@ Add the following to your `mkDerivation` invocation.
 { depsBuildBuild = [ buildPackages.stdenv.cc ]; }
 ```
 
+This makes a BUILD compiler available through `CC_FOR_BUILD` and `CXX_FOR_BUILD`.
+The project must use it for the generator, including when linking that generator.
+For a Makefile following libgrapheme's convention, pass `makeFlags = [ "BUILD_CC=$(CC_FOR_BUILD)" ];`.
+Meson projects instead declare such executables with `native: true`.
+
 #### My package’s testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}
 
 Add the following to your `mkDerivation` invocation.
diff --git a/pkgs/build-support/lib/meson.nix b/pkgs/build-support/lib/meson.nix
index e6ae12392eec..59390c62ffa7 100644
--- a/pkgs/build-support/lib/meson.nix
+++ b/pkgs/build-support/lib/meson.nix
@@ -1,7 +1,13 @@
 { stdenv, lib }:
 
 let
-  inherit (lib) boolToString optionals;
+  inherit (lib)
+    boolToString
+    elem
+    optionalString
+    optionals
+    ;
+  inherit (lib.systems) equals;
 
   # See https://mesonbuild.com/Reference-tables.html#cpu-families
   cpuFamily =
@@ -18,38 +24,51 @@ let
     else
       platform.uname.processor;
 
-  crossFile = builtins.toFile "cross-file.conf" ''
-    [properties]
-    bindgen_clang_arguments = ['-target', '${stdenv.targetPlatform.config}']
-    needs_exe_wrapper = ${boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
-
-    [host_machine]
-    system = '${stdenv.targetPlatform.parsed.kernel.name}'
-    cpu_family = '${cpuFamily stdenv.targetPlatform}'
-    cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
-    endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
-
-    [binaries]
-    llvm-config = 'llvm-config-native'
-    rust = ['rustc', '-C', 'target-feature=${
-      if stdenv.targetPlatform.isStatic then "+" else "-"
-    }crt-static', '--target', '${stdenv.targetPlatform.rust.rustcTargetSpec}']
-    # Meson refuses to consider any CMake binary during cross compilation if it's
-    # not explicitly specified here, in the cross file.
-    # https://github.com/mesonbuild/meson/blob/0ed78cf6fa6d87c0738f67ae43525e661b50a8a2/mesonbuild/cmake/executor.py#L72
-    cmake = 'cmake'
+  machine = name: platform: ''
+    [${name}_machine]
+    system = '${platform.parsed.kernel.name}'
+    cpu_family = '${cpuFamily platform}'
+    cpu = '${platform.parsed.cpu.name}'
+    endian = ${if platform.isLittleEndian then "'little'" else "'big'"}
   '';
 
-  crossFlags = optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "--cross-file=${crossFile}"
+  crossFile =
+    withTarget:
+    builtins.toFile "cross-file.conf" ''
+      [properties]
+      bindgen_clang_arguments = ['-target', '${stdenv.hostPlatform.config}']
+      needs_exe_wrapper = ${boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
+
+      ${machine "host" stdenv.hostPlatform}${optionalString withTarget "\n${machine "target" stdenv.targetPlatform}"}
+      [binaries]
+      llvm-config = 'llvm-config-native'
+      rust = ['rustc', '-C', 'target-feature=${
+        if stdenv.hostPlatform.isStatic then "+" else "-"
+      }crt-static', '--target', '${stdenv.hostPlatform.rust.rustcTargetSpec}']
+      # Meson refuses to consider any CMake binary during cross compilation if it's
+      # not explicitly specified here, in the cross file.
+      # https://github.com/mesonbuild/meson/blob/0ed78cf6fa6d87c0738f67ae43525e661b50a8a2/mesonbuild/cmake/executor.py#L72
+      cmake = 'cmake'
+    '';
+
+  hostFlags = optionals (!equals stdenv.hostPlatform stdenv.buildPlatform) [
+    "--cross-file=${crossFile false}"
   ];
+  targetFlags =
+    if equals stdenv.hostPlatform stdenv.targetPlatform then
+      hostFlags
+    else
+      [ "--cross-file=${crossFile true}" ];
 
   makeMesonFlags =
     {
       mesonFlags ? [ ],
+      configurePlatforms ? [ ],
       ...
     }:
-    crossFlags ++ mesonFlags;
+    # As with configure scripts, TARGET is relevant only when requested by
+    # the package. Ordinary BUILD tools must retain Meson's native mode.
+    (if elem "target" configurePlatforms then targetFlags else hostFlags) ++ mesonFlags;
 
 in
 {
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index b744550ea350..b8c557367581 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -193,13 +193,15 @@ _multioutPropagateDev() {
     fi
 
     local outputsToPropagate=()
-    if declare -p propagatedBuildOutputs &>/dev/null; then
+    # An unassigned scalar uses defaults; a declared empty array disables propagation.
+    if [[ -n "${propagatedBuildOutputs+1}" ]] ||
+        [[ $(declare -p propagatedBuildOutputs 2>/dev/null) == "declare -"[aA]* ]]; then
         concatTo outputsToPropagate propagatedBuildOutputs
     else
         local po_dirty="$outputBin $outputInclude $outputLib"
         set +o pipefail
         readarray -t outputsToPropagate < <(echo "$po_dirty" \
-            | tr -s ' ' '\n' | grep -v -F "$propagaterOutput" \
+            | tr -s ' ' '\n' | grep -v -Fx "$propagaterOutput" \
             | sort -u )
         set -o pipefail
     fi
@@ -210,7 +212,9 @@ _multioutPropagateDev() {
     fi
 
     mkdir -p "${!propagaterOutput}"/nix-support
+    local output
     for output in "${outputsToPropagate[@]}"; do
+        [[ $output != "$propagaterOutput" ]] || continue
         echo -n " ${!output}" >> "${!propagaterOutput}"/nix-support/propagated-build-inputs
     done
 }
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 8ba82d608b24..6ad3b54110d0 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -129,10 +129,19 @@ rec {
             )
         );
       }
-      // lib.optionalAttrs (stdenv0.hostPlatform.libc == "glibc") {
-        extraBuildInputs = (old.extraBuildInputs or [ ]) ++ [
-          pkgs.glibc.static
-        ];
+      // {
+        extraBuildInputsFromStdenv =
+          stdenv:
+          (old.extraBuildInputsFromStdenv or (_: [ ])) stdenv
+          ++
+            lib.optional
+              (stdenv.hostPlatform.libc == "glibc" && stdenv.hasCC && stdenv.cc ? libc && stdenv.cc.libc != null)
+              (
+                assert lib.assertMsg (
+                  stdenv.cc.libc ? static
+                ) "makeStaticBinaries requires the selected libc to expose its static output";
+                stdenv.cc.libc.static
+              );
       }
     );
 
diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 052e01834986..ab0d28250680 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -17,7 +17,7 @@
 # stages. The latter is used for cross compiling and custom
 # stdenvs. Additionally, certain options should by default apply only to the
 # last stage, whatever it may be. By delaying the creation of stage package sets
-# until the final fold, we prevent these options from inhibiting composition.
+# until the stage graph is constructed, we prevent these options from inhibiting composition.
 #
 # The fourth and final goal is debugging. Normal packages should only source
 # their dependencies from the current stage. But for the sake of debugging, it
@@ -29,73 +29,29 @@
 
 # Type:
 #   [ pkgset -> (args to stage/default.nix) or ({ __raw = true; } // pkgs) ]
-#   -> pkgset
+#   -> [ pkgset ]
 #
 # In English: This takes a list of function from the previous stage pkgset and
-# returns the final pkgset. Each of those functions returns, if `__raw` is
+# returns the stage package sets, final stage first. Each stage returns, if `__raw` is
 # undefined or false, args for this stage's pkgset (the most complex and
 # important arg is the stdenv), or, if `__raw = true`, simply this stage's
 # pkgset itself.
 #
-# The list takes stages in order, so the final stage is last in the list. In
-# other words, this does a foldr not foldl.
+# The input lists stages in bootstrap order; the final stage comes last.
 stageFuns:
 let
 
-  /*
-    "dfold" a ternary function `op' between successive elements of `list' as if
-    it was a doubly-linked list with `lnul' and `rnul` base cases at either
-    end. In precise terms, `dfold op lnul rnul [x_0 x_1 x_2 ... x_n-1]` is the
-    same as
-
-      let
-        f_-1  = lnul f_0;
-        f_0   = op f_-1   x_0  f_1;
-        f_1   = op f_0    x_1  f_2;
-        f_2   = op f_1    x_2  f_3;
-        ...
-        f_n   = op f_n-1  x_n  f_n+1;
-        f_n+1 = rnul f_n;
-      in
-        f_0
-  */
-  dfold =
-    op: lnul: rnul: list:
-    let
-      len = builtins.length list;
-      go =
-        pred: n:
-        if n == len then
-          rnul pred
-        else
-          let
-            # Note the cycle -- call-by-need ensures finite fold.
-            cur = op pred (builtins.elemAt list n) succ;
-            succ = go cur (n + 1);
-          in
-          cur;
-      lapp = lnul cur;
-      cur = go lapp 0;
-    in
-    cur;
-
-  # Take the list and disallow custom overrides in all but the final stage,
-  # and allow it in the final flag. Only defaults this boolean field if it
-  # isn't already set.
-  withAllowCustomOverrides = lib.lists.imap1 (
-    index: stageFun: prevStage:
-    # So true by default for only the first element because one
-    # 1-indexing. Since we reverse the list, this means this is true
-    # for the final stage.
-    { allowCustomOverrides = index == 1; } // (stageFun prevStage)
-  ) (lib.lists.reverseList stageFuns);
-
-  # Adds the stdenv to the arguments, and sticks in it the previous stage for
-  # debugging purposes.
-  folder =
-    nextStage: stageFun: prevStage:
+  # Construct one stage with its neighboring package sets. Positions count
+  # backward from the final stage, which defaults to allowing custom overrides.
+  bootStage =
+    index: stageFun:
     let
-      args = stageFun prevStage;
+      nextStage = if index == 1 then postStage pkgs else builtins.elemAt bootedStages (index - 2);
+      prevStage = if index == builtins.length stageFuns then { } else builtins.elemAt bootedStages index;
+      args = {
+        allowCustomOverrides = index == 1;
+      }
+      // (stageFun prevStage);
       args' = args // {
         stdenv = args.stdenv // {
           # For debugging
@@ -107,7 +63,7 @@ let
         if args.__raw or false then
           args'
         else
-          allPackages (
+          allPackages index (
             (removeAttrs args' [ "selfBuild" ])
             // {
               adjacentPackages =
@@ -136,24 +92,172 @@ let
     in
     thisStage;
 
-  # This is a hack for resolving cross-compiled compilers' run-time
-  # deps. (That is, compilers that are themselves cross-compiled, as
-  # opposed to used to cross-compile packages.)
+  # Compiler recipes use this final companion for TARGET runtime and linker
+  # dependencies. For GNU/Clang it also provides the selected HOST frontend;
+  # other toolchains retain the existing GNU resource-provider fallback.
   postStage = buildPackages: {
     __raw = true;
     stdenv.cc =
       if buildPackages.stdenv.hasCC then
-        if
-          buildPackages.stdenv.cc.isClang or false
-        # buildPackages.clang checks targetPackages.stdenv.cc (i. e. this
-        # attribute) to get a sense of the its set's default compiler and
-        # chooses between libc++ and libstdc++ based on that. If we hit this
-        # code here, we'll cause an infinite recursion. Since a set with
-        # clang as its default compiler always means libc++, we can infer this
-        # decision statically.
-        then
-          buildPackages.pkgsBuildTarget.llvmPackages.libcxxClang
+        let
+          cc = buildPackages.stdenv.cc;
+          isClang = cc.isClang or false;
+          isGNU = cc.isGNU or false;
+          # The selected constructor was called in (B,B,H). Retain its
+          # selections while supplying the corresponding (B,H,H) role table.
+          # Only derivations carry this internal table; ordinary option sets
+          # (and explicit unspliced dependency pins) are not reinterpreted.
+          project =
+            value:
+            if lib.isDerivation value && value ? __spliced then
+              let
+                s = value.__spliced;
+              in
+              (buildPackages.splicePackages {
+                pkgsBuildBuild.value = s.buildBuild;
+                pkgsBuildHost.value = s.buildTarget;
+                pkgsBuildTarget.value = s.buildTarget;
+                pkgsHostHost.value = s.targetTarget;
+                pkgsHostTarget.value = s.targetTarget;
+                pkgsTargetTarget.value = s.targetTarget;
+              }).value
+            else
+              value;
+          # Package graph references denote contexts, while unspliced explicit
+          # inputs remain caller selections. Re-call each original constructor.
+          adaptStdenv = import ./cross/adapt-stdenv.nix {
+            inherit lib;
+            buildPackages = buildPackages.buildPackages;
+            inherit (buildPackages.stdenv) hostPlatform targetPlatform;
+          };
+          projectStdenv =
+            value:
+            let
+              # These defaults are serialized directly into stdenv's setup;
+              # mkDerivation does not splice them when consuming that setup.
+              # Retain explicit pins, but transport role-indexed selections.
+              projected = value.override (old: {
+                extraBuildInputs = map project (old.extraBuildInputs or [ ]);
+                extraNativeBuildInputs = map (
+                  input:
+                  let
+                    selected = project input;
+                  in
+                  selected.__spliced.buildHost or selected
+                ) (old.extraNativeBuildInputs or [ ]);
+              });
+            in
+            adaptStdenv (
+              if projected.hasCC then
+                let
+                  original = projected.cc;
+                  selected =
+                    if
+                      original ? stdenv
+                      && lib.systems.equals original.stdenv.hostPlatform buildPackages.stdenv.buildPlatform
+                      && lib.systems.equals original.stdenv.targetPlatform buildPackages.stdenv.hostPlatform
+                    then
+                      original
+                    else
+                      cc;
+                in
+                buildPackages.overrideCC projected selected
+              else
+                projected
+            );
+          context = {
+            inherit (buildPackages)
+              buildPackages
+              pkgsBuildTarget
+              targetPackages
+              callPackage
+              ;
+            _systemInfo = {
+              buildIsHost = lib.systems.equals buildPackages.stdenv.buildPlatform buildPackages.stdenv.hostPlatform;
+              hostIsTarget = lib.systems.equals buildPackages.stdenv.hostPlatform buildPackages.stdenv.targetPlatform;
+            };
+          };
+          recall =
+            package: f:
+            let
+              args = lib.functionArgs package.override;
+            in
+            package.override (
+              original:
+              # Defaults absent from captured constructor values cannot be
+              # transported without replaying their defining closure.
+              assert lib.assertMsg (lib.all
+                (name: !(builtins.hasAttr name args) || builtins.hasAttr name original)
+                [
+                  "stdenv"
+                  "stdenvNoCC"
+                ]
+              ) "stdenv compiler projection requires explicitly captured stdenv/stdenvNoCC constructor arguments";
+              lib.mapAttrs (
+                name: value: if name == "stdenv" || name == "stdenvNoCC" then projectStdenv value else project value
+              ) original
+              // lib.intersectAttrs args context
+              // f original
+            );
+          wrapperShell =
+            original:
+            lib.optionalAttrs
+              (
+                original ? runtimeShell
+                && original ? stdenvNoCC
+                && original.runtimeShell == original.stdenvNoCC.shell
+              )
+              {
+                inherit (buildPackages) runtimeShell;
+              };
+          raw = recall cc.cc (_: { });
+          linkerRaw = recall cc.bintools.bintools (_: { });
+          linker = recall cc.bintools (
+            original:
+            wrapperShell original
+            // {
+              bintools = linkerRaw;
+              inherit (cc) libc;
+            }
+          );
+          useGccForLibs =
+            cc.useGccForLibs or (import ../build-support/cc-wrapper/use-gcc-for-libs.nix (
+              cc
+              // {
+                targetPlatform = cc.stdenv.targetPlatform;
+              }
+            ));
+        in
+        if lib.systems.equals cc.stdenv.hostPlatform buildPackages.stdenv.hostPlatform then
+          cc
+        else if isGNU || isClang then
+          assert lib.assertMsg (
+            lib.systems.equals cc.stdenv.buildPlatform buildPackages.stdenv.buildPlatform
+            && lib.systems.equals cc.stdenv.hostPlatform buildPackages.stdenv.buildPlatform
+            && lib.systems.equals cc.stdenv.targetPlatform buildPackages.stdenv.hostPlatform
+            && lib.systems.equals buildPackages.stdenv.hostPlatform buildPackages.stdenv.targetPlatform
+          ) "stdenv compiler projection requires (BUILD,BUILD,HOST) -> (BUILD,HOST,HOST) contexts";
+          recall cc (
+            original:
+            wrapperShell original
+            // {
+              cc = raw;
+              bintools = linker;
+              inherit (cc)
+                libc
+                libcxx
+                gccForLibs
+                useCcForLibs
+                ;
+            }
+            // lib.optionalAttrs (isGNU && cc.libcxx == null && !useGccForLibs) {
+              gccForLibs = cc.cc;
+              useCcForLibs = true;
+            }
+          )
         else
+          # This supplies runtime resources, not the selected toolchain's HOST
+          # executable. Its constructors need not support the projection above.
           buildPackages.gcc
       else
         # This will blow up if anything uses it, but that's OK. The `if
@@ -162,9 +266,10 @@ let
         buildPackages.stdenv.cc;
   };
 
-  pkgs = dfold folder postStage (_: { }) withAllowCustomOverrides;
+  # The list is ordered from the final stage back through bootstrap stages.
+  # Bind it recursively so both adjacent stages share these same lazy values.
+  bootedStages = lib.lists.imap1 bootStage (lib.lists.reverseList stageFuns);
+  pkgs = builtins.head bootedStages;
 
 in
-# Return the spliced package set, so that consumers of the nixpkgs top-level
-# attributes, like NixOS, don't break when cross-compiling.
-pkgs.__splicedPackages
+bootedStages
diff --git a/pkgs/stdenv/cross/adapt-stdenv.nix b/pkgs/stdenv/cross/adapt-stdenv.nix
new file mode 100644
index 000000000000..9f0d3727581c
--- /dev/null
+++ b/pkgs/stdenv/cross/adapt-stdenv.nix
@@ -0,0 +1,43 @@
+# Change the HOST/TARGET context of an existing stdenv constructor value.
+# Whole-stage bootstrap clearing (package overrides, HOST default inputs) and
+# compiler selection belong to the caller.
+{
+  lib,
+  buildPackages,
+  hostPlatform,
+  targetPlatform ? hostPlatform,
+}:
+stdenv:
+let
+  inherit (stdenv) buildPlatform;
+  adapt = if hostPlatform.isStatic then buildPackages.stdenvAdapters.makeStatic else lib.id;
+in
+adapt (
+  stdenv.override (old: {
+    inherit hostPlatform targetPlatform;
+    # The original allowlist describes the original bootstrap closure; it
+    # cannot admit the BUILD hooks added below.
+    allowedRequisites = null;
+    extraNativeBuildInputs =
+      (old.extraNativeBuildInputs or [ ])
+      ++ lib.optionals (hostPlatform.isLinux && !buildPlatform.isLinux) [ buildPackages.patchelf ]
+      ++ lib.optional (
+        let
+          needsUpdate =
+            p:
+            !p.isx86
+            || builtins.elem p.libc [
+              "musl"
+              "wasilibc"
+              "relibc"
+            ]
+            || p.isiOS
+            || p.isGenode;
+        in
+        needsUpdate hostPlatform && !(needsUpdate buildPlatform)
+      ) buildPackages.updateAutotoolsGnuConfigScriptsHook
+      ++ lib.optional (
+        hostPlatform.isCygwin && !buildPlatform.isCygwin
+      ) buildPackages.cygwin.cygwinDllLinkHook;
+  })
+)
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index b9084cdd0cb2..1d99d6fe7ef4 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -38,61 +38,39 @@ lib.init bootStages
   (
     buildPackages:
     let
-      adaptStdenv = if crossSystem.isStatic then buildPackages.stdenvAdapters.makeStatic else lib.id;
-      stdenvNoCC = adaptStdenv (
-        buildPackages.stdenv.override (old: rec {
-          buildPlatform = localSystem;
-          hostPlatform = crossSystem;
-          targetPlatform = crossSystem;
-
-          # Prior overrides are surely not valid as packages built with this run on
-          # a different platform, and so are disabled.
+      # Stage-specific overlays can introduce a stage without changing platforms.
+      # Reuse native defaults, including cycle-breaking bootstrap overrides.
+      isNative = lib.systems.equals localSystem crossSystem;
+      adaptStdenv = import ./adapt-stdenv.nix {
+        inherit lib buildPackages;
+        hostPlatform = crossSystem;
+      };
+      crossStdenvNoCC = adaptStdenv (
+        buildPackages.stdenv.override {
+          # New package stages must discard prior bootstrap package overrides
+          # and HOST defaults; adapting an explicit compiler constructor does not.
           overrides = _: _: { };
-          extraBuildInputs = [ ]; # Old ones run on wrong platform
-          allowedRequisites = null;
-
+          extraBuildInputs = [ ];
           cc = null;
           hasCC = false;
-
-          extraNativeBuildInputs =
-            old.extraNativeBuildInputs
-            ++ lib.optionals (hostPlatform.isLinux && !buildPlatform.isLinux) [ buildPackages.patchelf ]
-            ++ lib.optional (
-              let
-                f =
-                  p:
-                  !p.isx86
-                  || builtins.elem p.libc [
-                    "musl"
-                    "wasilibc"
-                    "relibc"
-                  ]
-                  || p.isiOS
-                  || p.isGenode;
-              in
-              f hostPlatform && !(f buildPlatform)
-            ) buildPackages.updateAutotoolsGnuConfigScriptsHook
-            ++ lib.optional (
-              hostPlatform.isCygwin && !buildPlatform.isCygwin
-            ) buildPackages.cygwin.cygwinDllLinkHook;
-        })
+        }
       );
     in
     {
       inherit config;
       overlays = overlays ++ crossOverlays;
       selfBuild = false;
-      inherit stdenvNoCC;
+      stdenvNoCC = if isNative then buildPackages.stdenvNoCC else crossStdenvNoCC;
       stdenv =
         let
-          inherit (stdenvNoCC) hostPlatform targetPlatform;
-          baseStdenv = stdenvNoCC.override {
+          inherit (crossStdenvNoCC) hostPlatform targetPlatform;
+          crossStdenv = crossStdenvNoCC.override {
             # Old ones run on wrong platform
             extraBuildInputs = lib.optionals hostPlatform.isDarwin [
               buildPackages.targetPackages.apple-sdk
             ];
 
-            hasCC = !stdenvNoCC.targetPlatform.isGhcjs;
+            hasCC = !crossStdenvNoCC.targetPlatform.isGhcjs;
 
             cc =
               if crossSystem.useiOSPrebuilt or false then
@@ -121,6 +99,7 @@ lib.init bootStages
                 buildPackages.gcc;
 
           };
+          baseStdenv = if isNative then buildPackages.stdenv else crossStdenv;
         in
         if config ? replaceCrossStdenv then
           config.replaceCrossStdenv { inherit buildPackages baseStdenv; }
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 6d78cc0f0c14..6037725b871f 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -64,6 +64,9 @@ let
 
       extraNativeBuildInputs ? [ ],
       extraBuildInputs ? [ ],
+      # Bind default resources against the final constructor, after overrides
+      # such as overrideCC have selected its compiler and target libc.
+      extraBuildInputsFromStdenv ? (_: [ ]),
       __stdenvImpureHostDeps ? [ ],
       __extraImpureHostDeps ? [ ],
       stdenvSandboxProfile ? "",
@@ -107,7 +110,7 @@ let
       defaultNativeBuildInputs =
         extraNativeBuildInputs ++ defaultNativeBuildInputs0 ++ lib.optionals hasCC [ cc ];
 
-      defaultBuildInputs = extraBuildInputs;
+      defaultBuildInputs = extraBuildInputs ++ extraBuildInputsFromStdenv stdenv;
 
       stdenv = (stdenv-overridable argsStdenv);
 
@@ -193,10 +196,10 @@ let
         };
 
       inherit buildPlatform hostPlatform targetPlatform;
+      extraBuildInputs = defaultBuildInputs;
 
       inherit
         extraNativeBuildInputs
-        extraBuildInputs
         __extraImpureHostDeps
         extraSandboxProfile
         ;
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index c0a3e635cd36..831364febb92 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -18,6 +18,8 @@ let
   inherit (pkgs.lib.strings) toJSON;
 in
 {
+  meson = callPackage ./meson { };
+
   cc-wrapper =
     let
       pkgNames = (attrNames pkgs);
diff --git a/pkgs/test/meson/default.nix b/pkgs/test/meson/default.nix
new file mode 100644
index 000000000000..2de58a2ab184
--- /dev/null
+++ b/pkgs/test/meson/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  writeText,
+}:
+let
+  inherit (lib.systems) elaborate;
+  native = stdenv.buildPlatform.system;
+  platforms = build: host: target: {
+    # Elaborate independently to exercise equality without object identity.
+    buildPlatform = elaborate build;
+    hostPlatform = elaborate host;
+    targetPlatform = elaborate target;
+  };
+  # The five equality partitions of BUILD, HOST and TARGET.
+  compilerPlatforms = platforms native native (
+    if native == "riscv64-linux" then "x86_64-linux" else "riscv64-linux"
+  );
+  cases = {
+    native = platforms native native native;
+    cross = platforms "x86_64-linux" "aarch64-linux" "aarch64-linux";
+    compiler = compilerPlatforms;
+    nativeTool = compilerPlatforms;
+    canadian = platforms "x86_64-linux" "aarch64-linux" "riscv64-linux";
+    targetIsBuild = platforms "x86_64-linux" "aarch64-linux" "x86_64-linux";
+  };
+  check =
+    name: platforms:
+    let
+      inherit (platforms) hostPlatform;
+      nativeTool = name == "nativeTool";
+      targetPlatform = if nativeTool then hostPlatform else platforms.targetPlatform;
+      flags =
+        (import ../../build-support/lib/meson.nix {
+          inherit lib;
+          stdenv = platforms;
+        }).makeMesonFlags
+          {
+            configurePlatforms = lib.optionals (!nativeTool) [ "target" ];
+          };
+      project = writeText "meson.build" ''
+        project('machine-roles', ${lib.optionalString (name == "compiler") "'c',"} meson_version: '>=1.0')
+        assert(host_machine.cpu() == '${hostPlatform.parsed.cpu.name}')
+        assert(target_machine.cpu() == '${targetPlatform.parsed.cpu.name}')
+        assert(meson.is_cross_build() == ${lib.boolToString (name != "native" && !nativeTool)})
+        if meson.is_cross_build()
+          assert(meson.get_external_property('bindgen_clang_arguments') == ['-target', '${hostPlatform.config}'])
+        endif
+        ${lib.optionalString (name == "compiler") ''
+          # Distinct TARGET metadata must not retarget HOST compilation or execution.
+          assert(meson.can_run_host_binaries())
+          result = meson.get_compiler('c').run('int main(void) { return 0; }')
+          assert(result.compiled() and result.returncode() == 0)
+        ''}
+      '';
+    in
+    ''
+      mkdir ${name}
+      cp ${project} ${name}/meson.build
+      meson setup --backend=none ${name}-build ${name} ${lib.escapeShellArgs flags}
+    '';
+in
+buildPackages.runCommandCC "meson-machine-roles"
+  {
+    nativeBuildInputs = [ buildPackages.meson ];
+  }
+  ''
+    ${lib.concatStringsSep "\n" (lib.mapAttrsToList check cases)}
+    touch "$out"
+  ''
diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index 38e17095f8fa..3fc2495ae736 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -131,7 +131,52 @@
       [[ -e $out/bin/foo ]]
     '';
   };
-  # TODO: add multiple-outputs
+  multiple-outputs = stdenv.mkDerivation {
+    name = "test-multiple-outputs-propagation";
+    buildCommand = ''
+      checkPropagation() (
+        local form=$1 expected=$2 output
+        unset outputs
+        if [[ -n $__structuredAttrs ]]; then
+          declare -A outputs=()
+        else
+          outputs="out dev bin include lib"
+        fi
+        for output in out dev bin include lib; do
+          export "$output=$TMPDIR/$form/$output"
+          if [[ -n $__structuredAttrs ]]; then outputs[$output]="''${!output}"; fi
+        done
+        outputDev=dev outputBin=bin outputInclude=include outputLib=lib
+        unset propagatedBuildOutputs
+        case "$form" in
+          unset) ;;
+          declared-unset) declare propagatedBuildOutputs ;;
+          scalar) propagatedBuildOutputs="lib include" ;;
+          scalar-empty) propagatedBuildOutputs="" ;;
+          array) propagatedBuildOutputs=(lib include) ;;
+          array-empty) propagatedBuildOutputs=() ;;
+          self) propagatedBuildOutputs=(dev lib include) ;;
+        esac
+        _multioutPropagateDev
+        local actual=""
+        local -a actualPaths=() expectedPaths=()
+        if [[ -f $dev/nix-support/propagated-build-inputs ]]; then
+          actual="$(< "$dev/nix-support/propagated-build-inputs")"
+        fi
+        concatTo actualPaths actual
+        for output in $expected; do expectedPaths+=("''${!output}"); done
+        [[ "''${actualPaths[*]}" == "''${expectedPaths[*]}" ]]
+      )
+      checkPropagation unset "bin include lib"
+      checkPropagation declared-unset "bin include lib"
+      checkPropagation scalar "lib include"
+      checkPropagation scalar-empty ""
+      checkPropagation array "lib include"
+      checkPropagation array-empty ""
+      checkPropagation self "lib include"
+      touch "$out"
+    '';
+  };
   patch-shebangs = import ./patch-shebangs.nix { inherit stdenv lib pkgs; };
   prune-libtool-files =
     let
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index cba4ad12a364..4d39f21d6d82 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -3,6 +3,9 @@ let
   nixpkgsFun = import ../../top-level;
 in
 lib.recurseIntoAttrs {
+  stageProjection = import ./stage-projection.nix { inherit lib pkgs nixpkgsFun; };
+  splicedPackageGraphs = import ./spliced-package-graphs.nix { inherit lib pkgs nixpkgsFun; };
+
   platformEquality =
     let
       configsLocal = [
diff --git a/pkgs/test/top-level/spliced-package-graphs.nix b/pkgs/test/top-level/spliced-package-graphs.nix
new file mode 100644
index 000000000000..d12c40bddf17
--- /dev/null
+++ b/pkgs/test/top-level/spliced-package-graphs.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  pkgs,
+  nixpkgsFun,
+}:
+let
+  check =
+    crossSystem:
+    let
+      p = nixpkgsFun {
+        localSystem = "x86_64-linux";
+        inherit crossSystem;
+        overlays = [
+          (final: _: {
+            graphMarker = "original";
+            rawGraph = final;
+            rawShallow = final // {
+              graphMarker = "override";
+            };
+            completedGraph = final.pkgs;
+            completedShallow = final.pkgs // {
+              graphMarker = "override";
+              # A shallow override is explicit; the completed graph does not
+              # automatically splice newly inserted raw derivations.
+              extra = final.hello;
+            };
+            completedWithoutHello = builtins.removeAttrs final.pkgs [ "hello" ];
+          })
+        ];
+      };
+      nativeInput =
+        input:
+        builtins.head
+          (p.stdenv.mkDerivation {
+            name = "nested-package-graph-consumer";
+            nativeBuildInputs = [ input ];
+            buildCommand = "touch $out";
+          }).nativeBuildInputs;
+    in
+    assert (nativeInput p.rawGraph.hello).drvPath == p.pkgsBuildHost.hello.drvPath;
+    assert (nativeInput p.completedGraph.pkgsBuildHost.hello).drvPath == p.pkgsBuildHost.hello.drvPath;
+    assert (nativeInput p.completedGraph.pkgsBuildHost.gcc14).drvPath == p.pkgsBuildHost.gcc14.drvPath;
+    assert p.rawShallow.graphMarker == "override";
+    assert p.completedShallow.graphMarker == "override";
+    assert p.completedShallow.extra.drvPath == p.pkgsHostTarget.hello.drvPath;
+    assert !(p.completedShallow.extra ? __spliced);
+    assert !(p.completedWithoutHello ? hello);
+    true;
+in
+assert check null;
+assert check "aarch64-linux";
+pkgs.emptyFile
diff --git a/pkgs/test/top-level/stage-projection.nix b/pkgs/test/top-level/stage-projection.nix
new file mode 100644
index 000000000000..20851c2b42c7
--- /dev/null
+++ b/pkgs/test/top-level/stage-projection.nix
@@ -0,0 +1,186 @@
+{
+  lib,
+  pkgs,
+  nixpkgsFun,
+}:
+let
+  extendAt = stage: overlay: stage.__stage.select (stage.__stage.extendGraph overlay);
+  original = nixpkgsFun {
+    localSystem = {
+      system = "x86_64-linux";
+    };
+    crossSystem = {
+      system = "aarch64-linux";
+    };
+    config =
+      { pkgs, ... }:
+      {
+        packageOverrides = _: { configStageTrace = pkgs.stageTrace; };
+      };
+    overlays = [
+      (final: _: {
+        stageTrace = [ ];
+        variantValue = "original";
+        transitiveValue = final.variantValue;
+      })
+    ];
+    crossOverlays = [ (_: prev: { stageTrace = prev.stageTrace ++ [ "HOST" ]; }) ];
+  };
+  build = original.pkgsBuildHost;
+  extended = extendAt build (_: _: { variantValue = "extended"; });
+  repeated = extendAt extended (_: _: { secondValue = true; });
+  laterCross = extended.pkgsCross.riscv64;
+  ordinary = extended.extend (_: _: { ordinaryValue = true; });
+  samePlatforms =
+    left: right:
+    lib.all (role: lib.systems.equals left.stdenv.${role} right.stdenv.${role}) [
+      "buildPlatform"
+      "hostPlatform"
+      "targetPlatform"
+    ];
+  native = nixpkgsFun {
+    localSystem = {
+      system = "x86_64-linux";
+    };
+  };
+  nativeWithCrossOverlay = nixpkgsFun {
+    localSystem.system = "x86_64-linux";
+    crossOverlays = [ (_: _: { runStageOnly = true; }) ];
+  };
+  nativeSelections =
+    p:
+    map (name: p.${name}.drvPath) [
+      "stdenv"
+      "stdenvNoCC"
+      "hello"
+      "libc"
+      "libiconv"
+      "libidn2"
+    ];
+  nativeWithInputs = nixpkgsFun {
+    localSystem.system = "x86_64-linux";
+    crossOverlays = [ (_: _: { }) ];
+    stdenvStages =
+      args:
+      let
+        stages = import ../../stdenv args;
+      in
+      lib.imap0 (
+        index: makeStage: previous:
+        let
+          stage = makeStage previous;
+        in
+        if index == builtins.length stages - 3 then
+          stage
+          // {
+            stdenv = stage.stdenv.override { extraBuildInputs = [ previous.zlib ]; };
+          }
+        else
+          stage
+      ) stages;
+  };
+  nativeReplaced = nixpkgsFun {
+    localSystem.system = "x86_64-linux";
+    crossOverlays = [ (_: _: { }) ];
+    config.replaceCrossStdenv = { baseStdenv, ... }: baseStdenv // { replacedCross = true; };
+  };
+  sameSystemCompilers =
+    map
+      (
+        compiler:
+        nixpkgsFun {
+          localSystem.system = "x86_64-linux";
+          crossSystem = {
+            system = "x86_64-linux";
+            ${compiler} = true;
+          };
+        }
+      )
+      [
+        "useLLVM"
+        "useGccNG"
+      ];
+  filtered = nixpkgsFun {
+    localSystem = {
+      system = "x86_64-linux";
+    };
+    crossSystem = {
+      system = "aarch64-linux";
+    };
+    config.attrPathsDisallowedForInternalUse = [
+      {
+        attrPath = [ "hello" ];
+        reason = "stage-selection regression";
+      }
+    ];
+  };
+  changingLayout = nixpkgsFun {
+    localSystem.system = "x86_64-linux";
+    crossSystem.system = "aarch64-linux";
+    stdenvStages =
+      args:
+      import ../../stdenv args
+      ++ lib.optional (args.overlays != [ ]) (prev: {
+        inherit (args) config overlays;
+        stdenv = prev.stdenv;
+      });
+  };
+  custom = nixpkgsFun {
+    localSystem = {
+      system = "x86_64-linux";
+    };
+    config.replaceStdenv =
+      { pkgs }:
+      pkgs.stdenv
+      // {
+        customStage = true;
+        previous = extendAt pkgs (_: _: { previousExtended = true; });
+      };
+  };
+in
+# A stage-only overlay retains native bootstrap libraries and selected inputs.
+assert nativeSelections nativeWithCrossOverlay == nativeSelections native;
+assert samePlatforms nativeWithCrossOverlay native;
+assert nativeWithCrossOverlay.runStageOnly;
+assert !(nativeWithCrossOverlay.pkgsBuildHost ? runStageOnly);
+assert nativeWithInputs.stdenv.extraBuildInputs != [ ];
+assert
+  map (x: x.drvPath) nativeWithInputs.stdenv.extraBuildInputs
+  == map (x: x.drvPath) nativeWithInputs.pkgsBuildHost.stdenv.extraBuildInputs;
+assert nativeReplaced.stdenv.replacedCross;
+# Equal CPU/kernel names do not erase explicit compiler selection.
+assert lib.all (
+  p: !(lib.systems.equals p.stdenv.buildPlatform p.stdenv.hostPlatform)
+) sameSystemCompilers;
+assert (builtins.elemAt sameSystemCompilers 0).stdenv.cc.isClang;
+assert
+  (builtins.elemAt sameSystemCompilers 1).stdenv.cc.drvPath == (builtins.elemAt sameSystemCompilers 1)
+  .buildPackages.gccNGPackages.gcc.drvPath;
+assert !(builtins.tryEval (extendAt changingLayout.pkgsBuildHost (_: _: { }))).success;
+# A projected view retains the original graph, including later stages.
+assert samePlatforms (builtins.head extended.__stage.stages) original;
+assert (builtins.head extended.__stage.stages).variantValue == "extended";
+assert custom.stdenv.previous.previousExtended;
+assert !(custom.stdenv.previous.stdenv.customStage or false);
+assert samePlatforms extended build;
+assert samePlatforms repeated build;
+assert repeated.secondValue;
+assert extended.transitiveValue == "extended";
+assert extended.stageTrace == [ ];
+# Returning BUILD must not change the final-stage package set seen by config.
+assert extended.configStageTrace == build.configStageTrace;
+assert extended.configStageTrace == [ "HOST" ];
+assert extended.pkgsTargetTarget.stageTrace == [ "HOST" ];
+assert extended.pkgsTargetTarget.variantValue == "extended";
+# Stage selection is per operation: ordinary variants still return their final stage.
+assert samePlatforms ordinary original;
+assert ordinary.ordinaryValue;
+assert laterCross.stdenv.hostPlatform.system == "riscv64-linux";
+assert laterCross.stdenv.targetPlatform.system == "riscv64-linux";
+assert laterCross.transitiveValue == "extended";
+assert samePlatforms extended.pkgsStatic build.pkgsStatic;
+assert samePlatforms (extendAt native (_: _: { })) native;
+assert (extendAt custom (_: _: { })).stdenv.customStage;
+assert !(filtered ? hello);
+assert !((extendAt filtered.pkgsBuildHost (_: _: { })) ? hello);
+pkgs.emptyFile
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index c00efe313abd..2351175061be 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -197,10 +197,27 @@ let
   # Partially apply some arguments for building bootstrapping stage pkgs
   # sets. Only apply arguments which no stdenv would want to override.
   allPackages =
-    newArgs:
+    stageIndex: newArgs:
     import ./stage.nix (
       {
         inherit lib nixpkgsFun;
+        __stage = {
+          # These operations belong to the import, not accumulated stage overlays.
+          inherit extendGraph;
+          stages = graph;
+          # Projection requires corresponding stage positions. A custom stage
+          # constructor must preserve its layout when overlays change.
+          select =
+            packages:
+            let
+              selected = builtins.elemAt packages.__stage.stages (stageIndex - 1);
+            in
+            assert lib.assertMsg (
+              builtins.length graph == builtins.length packages.__stage.stages
+            ) "Nixpkgs: cannot project between graphs with different stage counts";
+            assert lib.assertMsg (selected != null) "Nixpkgs: a raw bootstrap stage has no spliced package set";
+            selected;
+        };
       }
       // newArgs
     );
@@ -218,7 +235,12 @@ let
       ;
   };
 
-  fixedPoint = boot stages;
+  # Map once so all projections share each stage's public, spliced view.
+  # Raw bootstrap stages have no public view. Preserve their positions.
+  graph = map (
+    stage: if stage ? __splicedPackages then publicPackages stage.__splicedPackages else null
+  ) (boot stages);
+  extendGraph = overlay: nixpkgsFun { overlays = overlays ++ [ overlay ]; };
 
   removeInternallyDisallowedAttrPaths =
     let
@@ -242,15 +264,22 @@ let
     in
     removeAttrPaths (map (x: x.attrPath) config.attrPathsDisallowedForInternalUse);
 
-  pkgs =
-    # Generally only set by CI, don't want to cause a performance hit for users
-    if config.attrPathsDisallowedForInternalUse == [ ] then
-      fixedPoint
-    else
-      # See ./stage.nix, which replaced config.attrPathsDisallowedForInternalUse with aborts.
-      # To prevent these attributes from causing CI failures we remove them entirely.
-      # These attrs are still evaluated but in a different way, see ci/eval/default.nix
-      removeInternallyDisallowedAttrPaths fixedPoint;
+  publicPackages =
+    packages:
+    (
+      # Generally only set by CI, don't want to cause a performance hit for users
+      if config.attrPathsDisallowedForInternalUse == [ ] then
+        packages
+      else
+        # See ./stage.nix, which replaced config.attrPathsDisallowedForInternalUse with aborts.
+        # To prevent these attributes from causing CI failures we remove them entirely.
+        # These attrs are still evaluated but in a different way, see ci/eval/default.nix
+        removeInternallyDisallowedAttrPaths packages
+    );
 
+  # Function-valued configuration always sees the final package set.
+  pkgs =
+    assert builtins.head graph != null;
+    builtins.head graph;
 in
 checked pkgs
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..f2c4717c378f 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -62,7 +62,10 @@ let
         if lib.isDerivation defaultValue then
           augmentedValue // lib.genAttrs outputNames (out: outputSplice.${out})
         else if lib.isAttrs defaultValue then
-          spliceReal value'
+          # A completed package graph already assigns its dependency roles.
+          # Nesting it must not shift explicit pkgsBuildHost selections again.
+          # Raw package fixed points still need recursive splicing.
+          if defaultValue.__isSplicedPackages or false then defaultValue else spliceReal value'
         else
           # Don't be fancy about non-derivations. But we could have used used
           # `__functor__` for functions instead.
@@ -93,6 +96,8 @@ let
         ;
     }
     // {
+      __isSplicedPackages = true;
+
       # These should never be spliced under any circumstances
       inherit (pkgs)
         pkgsBuildBuild
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e42a77c8a111..107dc47f32a5 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -28,6 +28,9 @@ in
   # Use to reevaluate Nixpkgs
   nixpkgsFun,
 
+  # Internal operations on the originating import and its corresponding stage.
+  __stage,
+
   ## Other parameters
   ##
 
@@ -280,6 +283,8 @@ let
     # Prefer appendOverlays if used repeatedly.
     extend = f: self.appendOverlays [ f ];
 
+    inherit __stage;
+
     # Fully static packages.
     # Currently uses Musl on Linux (couldn’t get static glibc to work).
     pkgsStatic = nixpkgsFun {
