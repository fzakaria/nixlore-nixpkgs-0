From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: move some hooks to pkgs/by-name
Date: Mon, 15 Jun 2026 23:37:39 +0000
Message-ID: <532125.patch.258f97415d07@nixpkgs.nixlore.dev>
In-Reply-To: <532125@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125/commits/258f97415d07511f42f528208fcee49dbfd884ae
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   2 -
 .../setup-hooks/add-bin-to-path.sh            |  12 --
 .../setup-hooks/auto-patchelf.sh              | 104 ------------------
 pkgs/build-support/setup-hooks/autoreconf.sh  |  15 ---
 pkgs/build-support/setup-hooks/die.sh         |  21 ----
 .../setup-hooks/fix-darwin-dylib-names.sh     |  43 --------
 pkgs/build-support/setup-hooks/gog-unpack.sh  |  11 --
 .../setup-hooks/set-java-classpath.sh         |  13 ---
 .../setup-hooks/shorten-perl-shebang.sh       |   4 -
 .../setup-hooks/strip-java-archives.sh        |  16 ---
 .../ad/addBinToPathHook/add-bin-to-path.sh    |  12 ++
 pkgs/by-name/ad/addBinToPathHook/package.nix  |   9 ++
 pkgs/by-name/au/auto-patchelf/package.nix     |   5 +-
 .../au/autoPatchelfHook/auto-patchelf.sh      | 104 ++++++++++++++++++
 pkgs/by-name/au/autoPatchelfHook/package.nix  |  21 ++++
 pkgs/by-name/au/autoreconfHook/autoreconf.sh  |  15 +++
 pkgs/by-name/au/autoreconfHook/package.nix    |  18 +++
 pkgs/by-name/di/dieHook/die.sh                |  21 ++++
 pkgs/by-name/di/dieHook/package.nix           |   9 ++
 .../fix-darwin-dylib-names.sh                 |  43 ++++++++
 .../fi/fixDarwinDylibNames/package.nix        |  14 +++
 pkgs/by-name/go/gogUnpackHook/gog-unpack.sh   |  11 ++
 pkgs/by-name/go/gogUnpackHook/package.nix     |  15 +++
 pkgs/by-name/se/setJavaClassPath/package.nix  |   9 ++
 .../se/setJavaClassPath/set-java-classpath.sh |  13 +++
 .../by-name/sh/shortenPerlShebang/package.nix |  11 ++
 .../shorten-perl-shebang.sh                   |   4 +
 .../st/stripJavaArchivesHook/package.nix      |  11 ++
 .../strip-java-archives.sh                    |  16 +++
 pkgs/top-level/all-packages.nix               |  86 ---------------
 30 files changed, 360 insertions(+), 328 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/add-bin-to-path.sh
 delete mode 100644 pkgs/build-support/setup-hooks/auto-patchelf.sh
 delete mode 100644 pkgs/build-support/setup-hooks/autoreconf.sh
 delete mode 100644 pkgs/build-support/setup-hooks/die.sh
 delete mode 100644 pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
 delete mode 100644 pkgs/build-support/setup-hooks/gog-unpack.sh
 delete mode 100644 pkgs/build-support/setup-hooks/set-java-classpath.sh
 delete mode 100644 pkgs/build-support/setup-hooks/shorten-perl-shebang.sh
 delete mode 100644 pkgs/build-support/setup-hooks/strip-java-archives.sh
 create mode 100644 pkgs/by-name/ad/addBinToPathHook/add-bin-to-path.sh
 create mode 100644 pkgs/by-name/ad/addBinToPathHook/package.nix
 create mode 100644 pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
 create mode 100644 pkgs/by-name/au/autoPatchelfHook/package.nix
 create mode 100644 pkgs/by-name/au/autoreconfHook/autoreconf.sh
 create mode 100644 pkgs/by-name/au/autoreconfHook/package.nix
 create mode 100644 pkgs/by-name/di/dieHook/die.sh
 create mode 100644 pkgs/by-name/di/dieHook/package.nix
 create mode 100644 pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh
 create mode 100644 pkgs/by-name/fi/fixDarwinDylibNames/package.nix
 create mode 100644 pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
 create mode 100644 pkgs/by-name/go/gogUnpackHook/package.nix
 create mode 100644 pkgs/by-name/se/setJavaClassPath/package.nix
 create mode 100644 pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
 create mode 100644 pkgs/by-name/sh/shortenPerlShebang/package.nix
 create mode 100644 pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh
 create mode 100644 pkgs/by-name/st/stripJavaArchivesHook/package.nix
 create mode 100644 pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh

diff --git a/ci/OWNERS b/ci/OWNERS
index e08961b38210..43ef6f666651 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -74,8 +74,6 @@
 /pkgs/build-support/bintools-wrapper             @Ericson2314
 /pkgs/build-support/setup-hooks                  @Ericson2314
 /pkgs/build-support/setup-hooks/arrayUtilities   @ConnorBaker
-/pkgs/build-support/setup-hooks/auto-patchelf.sh @layus
-/pkgs/by-name/au/auto-patchelf                   @layus
 
 ## Format generators/serializers
 /pkgs/pkgs-lib                                   @Stunkymonkey @h7x4
diff --git a/pkgs/build-support/setup-hooks/add-bin-to-path.sh b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
deleted file mode 100644
index 08cd43bf2902..000000000000
--- a/pkgs/build-support/setup-hooks/add-bin-to-path.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-# shellcheck shell=bash
-# This setup hook add $out/bin to the PATH environment variable.
-
-export PATH
-
-addBinToPath () {
-    # shellcheck disable=SC2154
-    PATH="$out/bin:$PATH"
-    export PATH
-}
-
-postHooks+=(addBinToPath)
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
deleted file mode 100644
index 9f195ceead82..000000000000
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ /dev/null
@@ -1,104 +0,0 @@
-# shellcheck shell=bash
-
-declare -a autoPatchelfLibs
-declare -a extraAutoPatchelfLibs
-
-gatherLibraries() {
-    autoPatchelfLibs+=("$1/lib")
-}
-
-# shellcheck disable=SC2154
-# (targetOffset is referenced but not assigned.)
-addEnvHooks "$targetOffset" gatherLibraries
-
-# Can be used to manually add additional directories with shared object files
-# to be included for the next autoPatchelf invocation.
-addAutoPatchelfSearchPath() {
-    local -a findOpts=()
-
-    while [ $# -gt 0 ]; do
-        case "$1" in
-            --) shift; break;;
-            --no-recurse) shift; findOpts+=("-maxdepth" 1);;
-            --*)
-                echo "addAutoPatchelfSearchPath: ERROR: Invalid command line" \
-                     "argument: $1" >&2
-                return 1;;
-            *) break;;
-        esac
-    done
-
-    local dir=
-    while IFS= read -r -d '' dir; do
-        extraAutoPatchelfLibs+=("$dir")
-    done <  <(find "$@" "${findOpts[@]}" \! -type d \
-            \( -name '*.so' -o -name '*.so.*' \) -print0 \
-            | sed -z 's#/[^/]*$##' \
-            | uniq -z
-        )
-}
-
-
-autoPatchelf() {
-    local norecurse=
-    while [ $# -gt 0 ]; do
-        case "$1" in
-            --) shift; break;;
-            --no-recurse) shift; norecurse=1;;
-            --*)
-                echo "autoPatchelf: ERROR: Invalid command line" \
-                     "argument: $1" >&2
-                return 1;;
-            *) break;;
-        esac
-    done
-
-    concatTo ignoreMissingDepsArray autoPatchelfIgnoreMissingDeps
-    concatTo appendRunpathsArray appendRunpaths
-    concatTo runtimeDependenciesArray runtimeDependencies
-    concatTo patchelfFlagsArray patchelfFlags
-    concatTo autoPatchelfFlagsArray autoPatchelfFlags
-
-    # Check if ignoreMissingDepsArray contains "1" and if so, replace it with
-    # "*", printing a deprecation warning.
-    for dep in "${ignoreMissingDepsArray[@]}"; do
-        if [ "$dep" == "1" ]; then
-            echo "autoPatchelf: WARNING: setting 'autoPatchelfIgnoreMissingDeps" \
-                 "= true;' is deprecated and will be removed in a future release." \
-                 "Use 'autoPatchelfIgnoreMissingDeps = [ \"*\" ];' instead." >&2
-            ignoreMissingDepsArray=( "*" )
-            break
-        fi
-    done
-
-    auto-patchelf                                                       \
-        ${norecurse:+--no-recurse}                                      \
-        --ignore-missing "${ignoreMissingDepsArray[@]}"                 \
-        --paths "$@"                                                    \
-        --libs "${autoPatchelfLibs[@]}"                                 \
-               "${extraAutoPatchelfLibs[@]}"                            \
-        --runtime-dependencies "${runtimeDependenciesArray[@]/%//lib}"  \
-        --append-rpaths "${appendRunpathsArray[@]}"                     \
-        "${autoPatchelfFlagsArray[@]}"                                  \
-        --extra-args "${patchelfFlagsArray[@]}"
-}
-
-autoPatchelfPostFixup() {
-    # XXX: This should ultimately use fixupOutputHooks but we currently don't have
-    # a way to enforce the order. If we have $runtimeDependencies set, the setup
-    # hook of patchelf is going to ruin everything and strip out those additional
-    # RPATHs.
-    #
-    # So what we do here is basically run in postFixup and emulate the same
-    # behaviour as fixupOutputHooks because the setup hook for patchelf is run in
-    # fixupOutput and the postFixup hook runs later.
-    if [[ -z "${dontAutoPatchelf-}" ]]; then
-        autoPatchelf -- $(for output in $(getAllOutputNames); do
-            [ -e "${!output}" ] || continue
-            [ "${output}" = debug ] && continue
-            echo "${!output}"
-        done)
-    fi
-}
-
-postFixupHooks+=(autoPatchelfPostFixup)
diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
deleted file mode 100644
index 3d12a17b78c1..000000000000
--- a/pkgs/build-support/setup-hooks/autoreconf.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-appendToVar preConfigurePhases autoreconfPhase
-
-autoreconfPhase() {
-    runHook preAutoreconf
-
-    local flagsArray=()
-    if [[ -v autoreconfFlags ]]; then
-        concatTo flagsArray autoreconfFlags
-    else
-        flagsArray+=(--install --force --verbose)
-    fi
-
-    autoreconf "${flagsArray[@]}"
-    runHook postAutoreconf
-}
diff --git a/pkgs/build-support/setup-hooks/die.sh b/pkgs/build-support/setup-hooks/die.sh
deleted file mode 100644
index 0db41e030f4c..000000000000
--- a/pkgs/build-support/setup-hooks/die.sh
+++ /dev/null
@@ -1,21 +0,0 @@
-# Exit with backtrace and error message
-#
-# Usage: die "Error message"
-die() {
-    # Let us be a little sloppy with errors, because otherwise the final
-    # invocation of `caller` below will cause the script to exit.
-    set +e
-
-    # Print our error message
-    printf "\nBuilder called die: %b\n" "$*"
-    printf "Backtrace:\n"
-
-    # Print a backtrace.
-    local frame=0
-    while caller $frame; do
-        ((frame++));
-    done
-    printf "\n"
-
-    exit 1
-}
diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
deleted file mode 100644
index 0b03460eacb6..000000000000
--- a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-# On macOS, binaries refer to dynamic library dependencies using
-# either relative paths (e.g. "libicudata.dylib", searched relative to
-# $DYLD_LIBRARY_PATH) or absolute paths
-# (e.g. "/nix/store/.../lib/libicudata.dylib").  In Nix, the latter is
-# preferred since it allows programs to just work.  When linking
-# against a library (e.g. "-licudata"), the linker uses the install
-# name embedded in the dylib (which can be shown using "otool -D").
-# Most packages create dylibs with absolute install names, but some do
-# not.  This setup hook fixes dylibs by setting their install names to
-# their absolute path (using "install_name_tool -id").  It also
-# rewrites references in other dylibs to absolute paths.
-
-fixupOutputHooks+=('fixDarwinDylibNamesIn $prefix')
-
-fixDarwinDylibNames() {
-    local flags=()
-    local old_id
-
-    for fn in "$@"; do
-        flags+=(-change "$(basename "$fn")" "$fn")
-    done
-
-    for fn in "$@"; do
-        if [ -L "$fn" ]; then continue; fi
-        echo "$fn: fixing dylib"
-        set +e
-        int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
-        result=$?
-        set -e
-        if [ "$result" -ne 0 ] &&
-            ! grep -q -e "shared library stub file and can't be changed" \
-                      -e "is not a Mach-O file" <<< "$int_out"
-        then
-            echo "$int_out" >&2
-            exit "$result"
-        fi
-    done
-}
-
-fixDarwinDylibNamesIn() {
-    local dir="$1"
-    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so" -o -name "*.so.*")
-}
diff --git a/pkgs/build-support/setup-hooks/gog-unpack.sh b/pkgs/build-support/setup-hooks/gog-unpack.sh
deleted file mode 100644
index 559b543fadfc..000000000000
--- a/pkgs/build-support/setup-hooks/gog-unpack.sh
+++ /dev/null
@@ -1,11 +0,0 @@
-unpackPhase="unpackGog"
-
-unpackGog() {
-    runHook preUnpackGog
-
-    innoextract --silent --extract --exclude-temp "${src}"
-
-    find . -depth -print -execdir rename -f 'y/A-Z/a-z/' '{}' \;
-
-    runHook postUnpackGog
-}
diff --git a/pkgs/build-support/setup-hooks/set-java-classpath.sh b/pkgs/build-support/setup-hooks/set-java-classpath.sh
deleted file mode 100644
index 445fa56d61de..000000000000
--- a/pkgs/build-support/setup-hooks/set-java-classpath.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-# This setup hook adds every JAR in the share/java subdirectories of
-# the build inputs to $CLASSPATH.
-
-export CLASSPATH
-
-addPkgToClassPath () {
-    local jar
-    for jar in $1/share/java/*.jar; do
-        export CLASSPATH=''${CLASSPATH-}''${CLASSPATH:+:}''${jar}
-    done
-}
-
-addEnvHooks "$targetOffset" addPkgToClassPath
diff --git a/pkgs/build-support/setup-hooks/shorten-perl-shebang.sh b/pkgs/build-support/setup-hooks/shorten-perl-shebang.sh
deleted file mode 100644
index e573ba0b13db..000000000000
--- a/pkgs/build-support/setup-hooks/shorten-perl-shebang.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-# Deprecated. Invocation in derivations can be safely removed.
-shortenPerlShebang() {
-  :
-}
diff --git a/pkgs/build-support/setup-hooks/strip-java-archives.sh b/pkgs/build-support/setup-hooks/strip-java-archives.sh
deleted file mode 100644
index 22322468f76d..000000000000
--- a/pkgs/build-support/setup-hooks/strip-java-archives.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-# This setup hook makes the fixup phase to repack all java archives in a
-# deterministic fashion. The most important change being done is the resetting
-# of the modification times of the archive entries
-
-fixupOutputHooks+=('stripJavaArchivesIn $prefix')
-
-stripJavaArchivesIn() {
-    local dir="$1"
-    echo "stripping java archives in $dir"
-    find $dir -type f -regextype posix-egrep -regex ".*\.(jar|war|hpi|apk)$" -print0 |
-    while IFS= read -rd '' f; do
-        echo "stripping java archive $f"
-        strip-nondeterminism --type jar "$f"
-    done
-}
-
diff --git a/pkgs/by-name/ad/addBinToPathHook/add-bin-to-path.sh b/pkgs/by-name/ad/addBinToPathHook/add-bin-to-path.sh
new file mode 100644
index 000000000000..08cd43bf2902
--- /dev/null
+++ b/pkgs/by-name/ad/addBinToPathHook/add-bin-to-path.sh
@@ -0,0 +1,12 @@
+# shellcheck shell=bash
+# This setup hook add $out/bin to the PATH environment variable.
+
+export PATH
+
+addBinToPath () {
+    # shellcheck disable=SC2154
+    PATH="$out/bin:$PATH"
+    export PATH
+}
+
+postHooks+=(addBinToPath)
diff --git a/pkgs/by-name/ad/addBinToPathHook/package.nix b/pkgs/by-name/ad/addBinToPathHook/package.nix
new file mode 100644
index 000000000000..e8a208611c52
--- /dev/null
+++ b/pkgs/by-name/ad/addBinToPathHook/package.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "add-bin-to-path-hook";
+  meta.license = lib.licenses.mit;
+} ./add-bin-to-path.sh
diff --git a/pkgs/by-name/au/auto-patchelf/package.nix b/pkgs/by-name/au/auto-patchelf/package.nix
index adff3a5e40c0..7823a55c72e5 100644
--- a/pkgs/by-name/au/auto-patchelf/package.nix
+++ b/pkgs/by-name/au/auto-patchelf/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation {
     mainProgram = "auto-patchelf";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      layus
+    ];
   };
 }
diff --git a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
new file mode 100644
index 000000000000..9f195ceead82
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
@@ -0,0 +1,104 @@
+# shellcheck shell=bash
+
+declare -a autoPatchelfLibs
+declare -a extraAutoPatchelfLibs
+
+gatherLibraries() {
+    autoPatchelfLibs+=("$1/lib")
+}
+
+# shellcheck disable=SC2154
+# (targetOffset is referenced but not assigned.)
+addEnvHooks "$targetOffset" gatherLibraries
+
+# Can be used to manually add additional directories with shared object files
+# to be included for the next autoPatchelf invocation.
+addAutoPatchelfSearchPath() {
+    local -a findOpts=()
+
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --) shift; break;;
+            --no-recurse) shift; findOpts+=("-maxdepth" 1);;
+            --*)
+                echo "addAutoPatchelfSearchPath: ERROR: Invalid command line" \
+                     "argument: $1" >&2
+                return 1;;
+            *) break;;
+        esac
+    done
+
+    local dir=
+    while IFS= read -r -d '' dir; do
+        extraAutoPatchelfLibs+=("$dir")
+    done <  <(find "$@" "${findOpts[@]}" \! -type d \
+            \( -name '*.so' -o -name '*.so.*' \) -print0 \
+            | sed -z 's#/[^/]*$##' \
+            | uniq -z
+        )
+}
+
+
+autoPatchelf() {
+    local norecurse=
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --) shift; break;;
+            --no-recurse) shift; norecurse=1;;
+            --*)
+                echo "autoPatchelf: ERROR: Invalid command line" \
+                     "argument: $1" >&2
+                return 1;;
+            *) break;;
+        esac
+    done
+
+    concatTo ignoreMissingDepsArray autoPatchelfIgnoreMissingDeps
+    concatTo appendRunpathsArray appendRunpaths
+    concatTo runtimeDependenciesArray runtimeDependencies
+    concatTo patchelfFlagsArray patchelfFlags
+    concatTo autoPatchelfFlagsArray autoPatchelfFlags
+
+    # Check if ignoreMissingDepsArray contains "1" and if so, replace it with
+    # "*", printing a deprecation warning.
+    for dep in "${ignoreMissingDepsArray[@]}"; do
+        if [ "$dep" == "1" ]; then
+            echo "autoPatchelf: WARNING: setting 'autoPatchelfIgnoreMissingDeps" \
+                 "= true;' is deprecated and will be removed in a future release." \
+                 "Use 'autoPatchelfIgnoreMissingDeps = [ \"*\" ];' instead." >&2
+            ignoreMissingDepsArray=( "*" )
+            break
+        fi
+    done
+
+    auto-patchelf                                                       \
+        ${norecurse:+--no-recurse}                                      \
+        --ignore-missing "${ignoreMissingDepsArray[@]}"                 \
+        --paths "$@"                                                    \
+        --libs "${autoPatchelfLibs[@]}"                                 \
+               "${extraAutoPatchelfLibs[@]}"                            \
+        --runtime-dependencies "${runtimeDependenciesArray[@]/%//lib}"  \
+        --append-rpaths "${appendRunpathsArray[@]}"                     \
+        "${autoPatchelfFlagsArray[@]}"                                  \
+        --extra-args "${patchelfFlagsArray[@]}"
+}
+
+autoPatchelfPostFixup() {
+    # XXX: This should ultimately use fixupOutputHooks but we currently don't have
+    # a way to enforce the order. If we have $runtimeDependencies set, the setup
+    # hook of patchelf is going to ruin everything and strip out those additional
+    # RPATHs.
+    #
+    # So what we do here is basically run in postFixup and emulate the same
+    # behaviour as fixupOutputHooks because the setup hook for patchelf is run in
+    # fixupOutput and the postFixup hook runs later.
+    if [[ -z "${dontAutoPatchelf-}" ]]; then
+        autoPatchelf -- $(for output in $(getAllOutputNames); do
+            [ -e "${!output}" ] || continue
+            [ "${output}" = debug ] && continue
+            echo "${!output}"
+        done)
+    fi
+}
+
+postFixupHooks+=(autoPatchelfPostFixup)
diff --git a/pkgs/by-name/au/autoPatchelfHook/package.nix b/pkgs/by-name/au/autoPatchelfHook/package.nix
new file mode 100644
index 000000000000..c537f113afcf
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchelfHook/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  makeSetupHook,
+  auto-patchelf,
+  bintools,
+  stdenv,
+}:
+
+makeSetupHook {
+  name = "auto-patchelf-hook";
+  propagatedBuildInputs = [
+    auto-patchelf
+    bintools
+  ];
+  substitutions = {
+    hostPlatform = stdenv.hostPlatform.config;
+  };
+  meta = {
+    maintainers = with lib.maintainers; [ layus ];
+  };
+} ./auto-patchelf.sh
diff --git a/pkgs/by-name/au/autoreconfHook/autoreconf.sh b/pkgs/by-name/au/autoreconfHook/autoreconf.sh
new file mode 100644
index 000000000000..3d12a17b78c1
--- /dev/null
+++ b/pkgs/by-name/au/autoreconfHook/autoreconf.sh
@@ -0,0 +1,15 @@
+appendToVar preConfigurePhases autoreconfPhase
+
+autoreconfPhase() {
+    runHook preAutoreconf
+
+    local flagsArray=()
+    if [[ -v autoreconfFlags ]]; then
+        concatTo flagsArray autoreconfFlags
+    else
+        flagsArray+=(--install --force --verbose)
+    fi
+
+    autoreconf "${flagsArray[@]}"
+    runHook postAutoreconf
+}
diff --git a/pkgs/by-name/au/autoreconfHook/package.nix b/pkgs/by-name/au/autoreconfHook/package.nix
new file mode 100644
index 000000000000..b3f1eefbb247
--- /dev/null
+++ b/pkgs/by-name/au/autoreconfHook/package.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  makeSetupHook,
+  autoconf,
+  automake,
+  gettext,
+  libtool,
+}:
+makeSetupHook {
+  name = "autoreconf-hook";
+  propagatedBuildInputs = [
+    autoconf
+    automake
+    gettext
+    libtool
+  ];
+  meta.license = lib.licenses.mit;
+} ./autoreconf.sh
diff --git a/pkgs/by-name/di/dieHook/die.sh b/pkgs/by-name/di/dieHook/die.sh
new file mode 100644
index 000000000000..0db41e030f4c
--- /dev/null
+++ b/pkgs/by-name/di/dieHook/die.sh
@@ -0,0 +1,21 @@
+# Exit with backtrace and error message
+#
+# Usage: die "Error message"
+die() {
+    # Let us be a little sloppy with errors, because otherwise the final
+    # invocation of `caller` below will cause the script to exit.
+    set +e
+
+    # Print our error message
+    printf "\nBuilder called die: %b\n" "$*"
+    printf "Backtrace:\n"
+
+    # Print a backtrace.
+    local frame=0
+    while caller $frame; do
+        ((frame++));
+    done
+    printf "\n"
+
+    exit 1
+}
diff --git a/pkgs/by-name/di/dieHook/package.nix b/pkgs/by-name/di/dieHook/package.nix
new file mode 100644
index 000000000000..e5bb76370426
--- /dev/null
+++ b/pkgs/by-name/di/dieHook/package.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "die-hook";
+  meta.license = lib.licenses.mit;
+} ./die.sh
diff --git a/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh b/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh
new file mode 100644
index 000000000000..0b03460eacb6
--- /dev/null
+++ b/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh
@@ -0,0 +1,43 @@
+# On macOS, binaries refer to dynamic library dependencies using
+# either relative paths (e.g. "libicudata.dylib", searched relative to
+# $DYLD_LIBRARY_PATH) or absolute paths
+# (e.g. "/nix/store/.../lib/libicudata.dylib").  In Nix, the latter is
+# preferred since it allows programs to just work.  When linking
+# against a library (e.g. "-licudata"), the linker uses the install
+# name embedded in the dylib (which can be shown using "otool -D").
+# Most packages create dylibs with absolute install names, but some do
+# not.  This setup hook fixes dylibs by setting their install names to
+# their absolute path (using "install_name_tool -id").  It also
+# rewrites references in other dylibs to absolute paths.
+
+fixupOutputHooks+=('fixDarwinDylibNamesIn $prefix')
+
+fixDarwinDylibNames() {
+    local flags=()
+    local old_id
+
+    for fn in "$@"; do
+        flags+=(-change "$(basename "$fn")" "$fn")
+    done
+
+    for fn in "$@"; do
+        if [ -L "$fn" ]; then continue; fi
+        echo "$fn: fixing dylib"
+        set +e
+        int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
+        result=$?
+        set -e
+        if [ "$result" -ne 0 ] &&
+            ! grep -q -e "shared library stub file and can't be changed" \
+                      -e "is not a Mach-O file" <<< "$int_out"
+        then
+            echo "$int_out" >&2
+            exit "$result"
+        fi
+    done
+}
+
+fixDarwinDylibNamesIn() {
+    local dir="$1"
+    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so" -o -name "*.so.*")
+}
diff --git a/pkgs/by-name/fi/fixDarwinDylibNames/package.nix b/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
new file mode 100644
index 000000000000..3caba19ec6da
--- /dev/null
+++ b/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
@@ -0,0 +1,14 @@
+{
+  lib,
+  targetPackages,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "fix-darwin-dylib-names-hook";
+  substitutions = { inherit (targetPackages.stdenv.cc) targetPrefix; };
+  meta = {
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.mit;
+  };
+} ./fix-darwin-dylib-names.sh
diff --git a/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh b/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
new file mode 100644
index 000000000000..559b543fadfc
--- /dev/null
+++ b/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
@@ -0,0 +1,11 @@
+unpackPhase="unpackGog"
+
+unpackGog() {
+    runHook preUnpackGog
+
+    innoextract --silent --extract --exclude-temp "${src}"
+
+    find . -depth -print -execdir rename -f 'y/A-Z/a-z/' '{}' \;
+
+    runHook postUnpackGog
+}
diff --git a/pkgs/by-name/go/gogUnpackHook/package.nix b/pkgs/by-name/go/gogUnpackHook/package.nix
new file mode 100644
index 000000000000..d47a750ad961
--- /dev/null
+++ b/pkgs/by-name/go/gogUnpackHook/package.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  makeSetupHook,
+  innoextract,
+  file-rename,
+}:
+
+makeSetupHook {
+  name = "gog-unpack-hook";
+  propagatedBuildInputs = [
+    innoextract
+    file-rename
+  ];
+  meta.license = lib.licenses.mit;
+} ./gog-unpack.sh
diff --git a/pkgs/by-name/se/setJavaClassPath/package.nix b/pkgs/by-name/se/setJavaClassPath/package.nix
new file mode 100644
index 000000000000..f02a40c4f225
--- /dev/null
+++ b/pkgs/by-name/se/setJavaClassPath/package.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "set-java-classpath-hook";
+  meta.license = lib.licenses.mit;
+} ./set-java-classpath.sh
diff --git a/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh b/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
new file mode 100644
index 000000000000..445fa56d61de
--- /dev/null
+++ b/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
@@ -0,0 +1,13 @@
+# This setup hook adds every JAR in the share/java subdirectories of
+# the build inputs to $CLASSPATH.
+
+export CLASSPATH
+
+addPkgToClassPath () {
+    local jar
+    for jar in $1/share/java/*.jar; do
+        export CLASSPATH=''${CLASSPATH-}''${CLASSPATH:+:}''${jar}
+    done
+}
+
+addEnvHooks "$targetOffset" addPkgToClassPath
diff --git a/pkgs/by-name/sh/shortenPerlShebang/package.nix b/pkgs/by-name/sh/shortenPerlShebang/package.nix
new file mode 100644
index 000000000000..7b8037a44709
--- /dev/null
+++ b/pkgs/by-name/sh/shortenPerlShebang/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  makeSetupHook,
+  dieHook,
+}:
+
+makeSetupHook {
+  name = "shorten-perl-shebang-hook";
+  propagatedBuildInputs = [ dieHook ];
+  meta.license = lib.licenses.mit;
+} ./shorten-perl-shebang.sh
diff --git a/pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh b/pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh
new file mode 100644
index 000000000000..e573ba0b13db
--- /dev/null
+++ b/pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh
@@ -0,0 +1,4 @@
+# Deprecated. Invocation in derivations can be safely removed.
+shortenPerlShebang() {
+  :
+}
diff --git a/pkgs/by-name/st/stripJavaArchivesHook/package.nix b/pkgs/by-name/st/stripJavaArchivesHook/package.nix
new file mode 100644
index 000000000000..699fd78e73bd
--- /dev/null
+++ b/pkgs/by-name/st/stripJavaArchivesHook/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  makeSetupHook,
+  strip-nondeterminism,
+}:
+
+makeSetupHook {
+  name = "strip-java-archives-hook";
+  propagatedBuildInputs = [ strip-nondeterminism ];
+  meta.license = lib.licenses.mit;
+} ./strip-java-archives.sh
diff --git a/pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh b/pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh
new file mode 100644
index 000000000000..22322468f76d
--- /dev/null
+++ b/pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh
@@ -0,0 +1,16 @@
+# This setup hook makes the fixup phase to repack all java archives in a
+# deterministic fashion. The most important change being done is the resetting
+# of the modification times of the archive entries
+
+fixupOutputHooks+=('stripJavaArchivesIn $prefix')
+
+stripJavaArchivesIn() {
+    local dir="$1"
+    echo "stripping java archives in $dir"
+    find $dir -type f -regextype posix-egrep -regex ".*\.(jar|war|hpi|apk)$" -print0 |
+    while IFS= read -rd '' f; do
+        echo "stripping java archive $f"
+        strip-nondeterminism --type jar "$f"
+    done
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc448d0e2a6e..439e0435a6cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -243,14 +243,6 @@ with pkgs;
     in
     recurseIntoAttrs arrayUtilitiesPackages;
 
-  addBinToPathHook = callPackage (
-    { makeSetupHook }:
-    makeSetupHook {
-      name = "add-bin-to-path-hook";
-      meta.license = lib.licenses.mit;
-    } ../build-support/setup-hooks/add-bin-to-path.sh
-  ) { };
-
   aider-chat-with-playwright = aider-chat.withOptional { withPlaywright = true; };
 
   aider-chat-with-browser = aider-chat.withOptional { withBrowser = true; };
@@ -261,51 +253,14 @@ with pkgs;
 
   aider-chat-full = aider-chat.withOptional { withAll = true; };
 
-  autoreconfHook = callPackage (
-    {
-      makeSetupHook,
-      autoconf,
-      automake,
-      gettext,
-      libtool,
-    }:
-    makeSetupHook {
-      name = "autoreconf-hook";
-      propagatedBuildInputs = [
-        autoconf
-        automake
-        gettext
-        libtool
-      ];
-      meta.license = lib.licenses.mit;
-    } ../build-support/setup-hooks/autoreconf.sh
-  ) { };
-
   autoreconfHook269 = autoreconfHook.override {
     autoconf = autoconf269;
   };
 
-  autoPatchelfHook = makeSetupHook {
-    name = "auto-patchelf-hook";
-    propagatedBuildInputs = [
-      auto-patchelf
-      bintools
-    ];
-    substitutions = {
-      hostPlatform = stdenv.hostPlatform.config;
-    };
-  } ../build-support/setup-hooks/auto-patchelf.sh;
-
   appimageTools = callPackage ../build-support/appimage { };
 
   appimageupdate-qt = appimageupdate.override { withQtUI = true; };
 
-  stripJavaArchivesHook = makeSetupHook {
-    name = "strip-java-archives-hook";
-    propagatedBuildInputs = [ strip-nondeterminism ];
-    meta.license = lib.licenses.mit;
-  } ../build-support/setup-hooks/strip-java-archives.sh;
-
   ensureNewerSourcesHook =
     { year }:
     makeSetupHook
@@ -352,15 +307,6 @@ with pkgs;
     meta.license = lib.licenses.mit;
   } ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
 
-  gogUnpackHook = makeSetupHook {
-    name = "gog-unpack-hook";
-    propagatedBuildInputs = [
-      innoextract
-      file-rename
-    ];
-    meta.license = lib.licenses.mit;
-  } ../build-support/setup-hooks/gog-unpack.sh;
-
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   buildFHSEnv = buildFHSEnvBubblewrap;
@@ -434,11 +380,6 @@ with pkgs;
 
   diffPlugins = (callPackage ../build-support/plugins.nix { }).diffPlugins;
 
-  dieHook = makeSetupHook {
-    name = "die-hook";
-    meta.license = lib.licenses.mit;
-  } ../build-support/setup-hooks/die.sh;
-
   devShellTools = callPackage ../build-support/dev-shell-tools { };
 
   dockerTools = callPackage ../build-support/docker {
@@ -855,12 +796,6 @@ with pkgs;
 
   setupSystemdUnits = callPackage ../build-support/setup-systemd-units.nix { };
 
-  shortenPerlShebang = makeSetupHook {
-    name = "shorten-perl-shebang-hook";
-    propagatedBuildInputs = [ dieHook ];
-    meta.license = lib.licenses.mit;
-  } ../build-support/setup-hooks/shorten-perl-shebang.sh;
-
   singularity-tools = callPackage ../build-support/singularity-tools { };
 
   srcOnly = callPackage ../build-support/src-only { };
@@ -913,27 +848,6 @@ with pkgs;
 
   inherit (lib.systems) platforms;
 
-  setJavaClassPath = makeSetupHook {
-    name = "set-java-classpath-hook";
-    meta.license = lib.licenses.mit;
-  } ../build-support/setup-hooks/set-java-classpath.sh;
-
-  fixDarwinDylibNames = callPackage (
-    {
-      lib,
-      targetPackages,
-      makeSetupHook,
-    }:
-    makeSetupHook {
-      name = "fix-darwin-dylib-names-hook";
-      substitutions = { inherit (targetPackages.stdenv.cc) targetPrefix; };
-      meta = {
-        platforms = lib.platforms.darwin;
-        license = lib.licenses.mit;
-      };
-    } ../build-support/setup-hooks/fix-darwin-dylib-names.sh
-  ) { };
-
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
   desktopToDarwinBundle = makeSetupHook {
