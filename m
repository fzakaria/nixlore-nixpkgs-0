From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] cygwin-dll-link: move from make-derivation to cross stdenv
Date: Fri, 02 Jan 2026 17:03:20 +0000
Message-ID: <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301/commits/a61e4dbb180c7dabcc932ac03fc6d4d724b9178e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/cygwin-dll-link.sh            | 77 -------------------
 .../cygwin-dll-link-hook/cygwin-dll-link.sh   | 77 +++++++++++++++++++
 .../cygwin/cygwin-dll-link-hook/default.nix   | 13 ++++
 pkgs/os-specific/cygwin/default.nix           |  2 +
 pkgs/stdenv/cross/default.nix                 |  5 +-
 pkgs/stdenv/generic/make-derivation.nix       |  1 -
 6 files changed, 96 insertions(+), 79 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/cygwin-dll-link.sh
 create mode 100644 pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
 create mode 100644 pkgs/os-specific/cygwin/cygwin-dll-link-hook/default.nix

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
deleted file mode 100644
index a9309925e658..000000000000
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ /dev/null
@@ -1,77 +0,0 @@
-# shellcheck shell=bash
-
-addLinkDLLPaths() {
-  addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
-  addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
-}
-
-# shellcheck disable=SC2154
-addEnvHooks "$targetOffset" addLinkDLLPaths
-
-addOutputDLLPaths() {
-  for output in $(getAllOutputNames); do
-    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/lib"
-    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/bin"
-  done
-}
-
-postInstallHooks+=(addOutputDLLPaths)
-
-_dllDeps() {
-  "$OBJDUMP" -p "$1" \
-    | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
-    | sort -u
-}
-
-_linkDeps() {
-  local target="$1" dir="$2" check="$3"
-  echo 'target:' "$target"
-  local dll
-  _dllDeps "$target" | while read -r dll; do
-    echo '  dll:' "$dll"
-    if [[ -e "$dir/$dll" ]]; then continue; fi
-    # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
-    local dllPath
-    if ! dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"; then
-      if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
-        continue
-      fi
-      echo unable to find "$dll" in "$LINK_DLL_FOLDERS" >&2
-      exit 1
-    fi
-    echo '    linking to:' "$dllPath"
-    CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
-    # That DLL might have its own (transitive) dependencies,
-    # so add also all DLLs from its directory to be sure.
-    _linkDeps "$dllPath" "$dir" ""
-  done
-}
-
-linkDLLs() {
-  # shellcheck disable=SC2154
-  if [ ! -d "$prefix" ]; then return; fi
-  (
-    set -e
-    shopt -s globstar nullglob
-
-    local -a allowedImpureDLLsArray
-    concatTo allowedImpureDLLsArray allowedImpureDLLs
-
-    local -A allowedImpureDLLsMap;
-
-    for dll in "${allowedImpureDLLsArray[@]}"; do
-      allowedImpureDLLsMap[$dll]=1
-    done
-
-    cd "$prefix"
-
-    # Iterate over any DLL that we depend on.
-    local target
-    for target in {bin,libexec}/**/*.{exe,dll}; do
-      [[ ! -f "$target" || ! -x "$target" ]] ||
-        _linkDeps "$target" "$(dirname "$target")" "1"
-    done
-  )
-}
-
-fixupOutputHooks+=(linkDLLs)
diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
new file mode 100644
index 000000000000..371ba633edc8
--- /dev/null
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
@@ -0,0 +1,77 @@
+# shellcheck shell=bash
+
+addLinkDLLPaths() {
+  addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
+  addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
+}
+
+# shellcheck disable=SC2154
+addEnvHooks "$targetOffset" addLinkDLLPaths
+
+addOutputDLLPaths() {
+  for output in $(getAllOutputNames); do
+    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/lib"
+    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/bin"
+  done
+}
+
+postInstallHooks+=(addOutputDLLPaths)
+
+_dllDeps() {
+  @objdump@ -p "$1" \
+    | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
+    | sort -u
+}
+
+_linkDeps() {
+  local target="$1" dir="$2" check="$3"
+  echo 'target:' "$target"
+  local dll
+  _dllDeps "$target" | while read -r dll; do
+    echo '  dll:' "$dll"
+    if [[ -e "$dir/$dll" ]]; then continue; fi
+    # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
+    local dllPath
+    if ! dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"; then
+      if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
+        continue
+      fi
+      echo unable to find "$dll" in "$LINK_DLL_FOLDERS" >&2
+      exit 1
+    fi
+    echo '    linking to:' "$dllPath"
+    CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
+    # That DLL might have its own (transitive) dependencies,
+    # so add also all DLLs from its directory to be sure.
+    _linkDeps "$dllPath" "$dir" ""
+  done
+}
+
+linkDLLs() {
+  # shellcheck disable=SC2154
+  if [ ! -d "$prefix" ]; then return; fi
+  (
+    set -e
+    shopt -s globstar nullglob
+
+    local -a allowedImpureDLLsArray
+    concatTo allowedImpureDLLsArray allowedImpureDLLs
+
+    local -A allowedImpureDLLsMap;
+
+    for dll in "${allowedImpureDLLsArray[@]}"; do
+      allowedImpureDLLsMap[$dll]=1
+    done
+
+    cd "$prefix"
+
+    # Iterate over any DLL that we depend on.
+    local target
+    for target in {bin,libexec}/**/*.{exe,dll}; do
+      [[ ! -f "$target" || ! -x "$target" ]] ||
+        _linkDeps "$target" "$(dirname "$target")" "1"
+    done
+  )
+}
+
+fixupOutputHooks+=(linkDLLs)
diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/default.nix b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/default.nix
new file mode 100644
index 000000000000..b3185140f2ea
--- /dev/null
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/default.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  makeSetupHook,
+  binutils-unwrapped,
+  stdenv,
+  callPackage,
+}:
+makeSetupHook {
+  name = "cygwin-dll-link-hook";
+  substitutions = {
+    objdump = "${lib.getBin binutils-unwrapped}/${stdenv.targetPlatform.config}/bin/objdump";
+  };
+} ./cygwin-dll-link.sh
diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
index 09f69ff9f9b2..d1217f7880c1 100644
--- a/pkgs/os-specific/cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/default.nix
@@ -21,5 +21,7 @@ makeScopeWithSplicing' {
       # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
       newlib-cygwin-nobin = callPackage ./newlib-cygwin/nobin.nix { };
       newlib-cygwin-headers = callPackage ./newlib-cygwin { headersOnly = true; };
+
+      cygwinDllLinkHook = callPackage ./cygwin-dll-link-hook { };
     };
 }
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cc53957eee0d..b194c780a319 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -83,7 +83,10 @@ lib.init bootStages
                   || p.isGenode;
               in
               f hostPlatform && !(f buildPlatform)
-            ) buildPackages.updateAutotoolsGnuConfigScriptsHook;
+            ) buildPackages.updateAutotoolsGnuConfigScriptsHook
+            ++ lib.optional (
+              hostPlatform.isCygwin && !buildPlatform.isCygwin
+            ) buildPackages.cygwin.cygwinDllLinkHook;
         })
       );
     in
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index cdfeb34a2411..d66fbf71035e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -475,7 +475,6 @@ let
           nativeBuildInputs
           ++ optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
           ++ optional isWindows ../../build-support/setup-hooks/win-dll-link.sh
-          ++ optional isCygwin ../../build-support/setup-hooks/cygwin-dll-link.sh
           ++ optionals doCheck nativeCheckInputs
           ++ optionals doInstallCheck nativeInstallCheckInputs;
 
