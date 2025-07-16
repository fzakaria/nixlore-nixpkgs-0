From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] autoPatchelfHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:26 +0000
Message-ID: <425903.patch.206d17b7f4bd@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/206d17b7f4bd09dcb582b5b62e80c7d52833211d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   2 +-
 .../setup-hooks/auto-patchelf.sh              | 104 ------------------
 pkgs/by-name/au/autoPatchelfHook/hook.sh      | 104 ++++++++++++++++++
 pkgs/by-name/au/autoPatchelfHook/package.nix  |  16 +++
 pkgs/top-level/all-packages.nix               |  11 --
 5 files changed, 121 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/auto-patchelf.sh
 create mode 100644 pkgs/by-name/au/autoPatchelfHook/hook.sh
 create mode 100644 pkgs/by-name/au/autoPatchelfHook/package.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 7866a8e36e65..b5681d10dd10 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -63,7 +63,7 @@
 /pkgs/build-support/bintools-wrapper             @Ericson2314
 /pkgs/build-support/setup-hooks                  @Ericson2314
 /pkgs/build-support/setup-hooks/arrayUtilities   @ConnorBaker
-/pkgs/build-support/setup-hooks/auto-patchelf.sh @layus
+/pkgs/by-name/au/autoPatchelfHook                @layus
 /pkgs/by-name/au/auto-patchelf                   @layus
 
 ## Format generators/serializers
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
diff --git a/pkgs/by-name/au/autoPatchelfHook/hook.sh b/pkgs/by-name/au/autoPatchelfHook/hook.sh
new file mode 100644
index 000000000000..9f195ceead82
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchelfHook/hook.sh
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
index 000000000000..e7d097ce99ed
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchelfHook/package.nix
@@ -0,0 +1,16 @@
+{
+  stdenv,
+  makeSetupHook,
+  auto-patchelf,
+  bintools,
+}:
+makeSetupHook {
+  name = "auto-patchelf-hook";
+  propagatedBuildInputs = [
+    auto-patchelf
+    bintools
+  ];
+  substitutions = {
+    hostPlatform = stdenv.hostPlatform.config;
+  };
+} ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbd115cfa5f2..a6386b892362 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -216,17 +216,6 @@ with pkgs;
     autoconf = autoconf271;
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
