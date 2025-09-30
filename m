From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] cygwin-dll-link: make linkDLLs work on individual dirs/files
Date: Tue, 30 Sep 2025 16:24:29 +0000
Message-ID: <447520.patch.ab1e2895c4ce@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/ab1e2895c4ce57f8b32fcd49a6b2562c5a9458fd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix     |  20 ++--
 .../setup-hooks/cygwin-dll-link.sh            | 110 +++++++++++++-----
 .../compilers/gcc/common/builder.nix          |   7 ++
 3 files changed, 93 insertions(+), 44 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 99e40e5fa4ae..89cc7c4ce4fd 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -602,19 +602,13 @@ stdenvNoCC.mkDerivation {
       dontUnpack = true;
       installPhase =
         if targetPlatform.isCygwin then
-          (
-            ''
-              echo addToSearchPath "HOST_PATH" "${cc_bin}/lib" >> $out
-              # Work around build failure caused by the gnulib workaround for
-              # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
-              # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
-              echo appendToVar configureFlags gl_cv_clean_version_stddef=yes >> $out
-            ''
-            # in a cross-toolchain, cygstdc++-6.dll is in /lib, but otherwise it's in /bin
-            + lib.optionalString (targetPlatform == hostPlatform) ''
-              echo addToSearchPath "HOST_PATH" "${cc_bin}/bin" >> $out
-            ''
-          )
+          ''
+            echo addToSearchPath "HOST_PATH" "${cc_solib}/bin" >> $out
+            # Work around build failure caused by the gnulib workaround for
+            # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
+            # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
+            echo appendToVar configureFlags gl_cv_clean_version_stddef=yes >> $out
+          ''
         else
           ''
             echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index 136157853216..ccf9d9e617f8 100644
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -8,53 +8,90 @@ _moveDLLsToLib() {
 
 preFixupHooks+=(_moveDLLsToLib)
 
-addOutputDLLPaths() {
+_addOutputDLLPaths() {
   for output in $(getAllOutputNames); do
     addToSearchPath "HOST_PATH" "${!output}/bin"
   done
 }
 
-preFixupHooks+=(addOutputDLLPaths)
+preFixupHooks+=(_addOutputDLLPaths)
 
 _dllDeps() {
-  [ -z "${OBJDUMP:-}" ] && echo "_dllDeps: '\$OBJDUMP' variable is empty, skipping." 1>&2 && return
+  if [[ -z "${OBJDUMP:-}" ]]; then
+    echo "_dllDeps: '\$OBJDUMP' variable is empty, skipping." 1>&2
+    return
+  fi
   "$OBJDUMP" -p "$1" \
     | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
     | sort -u
 }
 
+declare -Ag _linkDeps_visited
+
 _linkDeps() {
-  local target="$1" dir="$2" check="$3"
-  [[ ! -x "$target" ]] && echo "_linkDeps: $target is not executable, skipping." 1>&2 && return
+  local target="$1" dir="$2"
+  if [[ -v _linkDeps_visited[$target] ]]; then
+    echo "_linkDeps: $target was already linked." 1>&2
+    return
+  fi
+  if [[ ! -f "$target" || ! -x "$target" ]]; then
+    echo "_linkDeps: $target is not an executable file, skipping." 1>&2
+    return
+  fi
+
+  local realTarget output inOutput
+  realTarget="$(readlink -f "$target")"
+  for output in $outputs ; do
+    if [[ $realTarget == "${!output}"* ]]; then
+      echo "_linkDeps: $target ($realTarget) is in $output (${!output})." 1>&2
+      inOutput=1
+      break
+    fi
+  done
+
   echo 'target:' "$target"
   local dll
-  _dllDeps "$target" | while read -r dll; do
+  while read -r dll; do
     echo '  dll:' "$dll"
-    if [[ -L "$dir/$dll" || -e "$dir/$dll" ]]; then continue; fi
-    if [[ $dll = cygwin1.dll ]]; then
-      CYGWIN+=\ winsymlinks:nativestrict ln -sr /bin/cygwin1.dll "$dir"
+    if [[ -v _linkDeps_visited[$dir/$dll] ]]; then
+      echo "_linkDeps: $dll was already linked into $dir." 1>&2
       continue
     fi
-    # Locate the DLL - it should be an *executable* file on $HOST_PATH.
-    local dllPath
-    if ! dllPath="$(PATH="$(dirname "$target"):$HOST_PATH" type -P "$dll")"; then
-      if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
-        continue
+    if [[ -L "$dir/$dll" || -e "$dir/$dll" ]]; then
+      echo '    already exists'
+      _linkDeps "$dir/$dll" "$dir"
+    else
+      local dllPath
+      if [[ $dll = cygwin1.dll ]]; then
+        dllPath=/bin/cygwin1.dll
+      else
+        # Locate the DLL - it should be an *executable* file on $HOST_PATH.
+        # This intentionally doesn't use $dir because we want to prefer dependencies
+        # that are already linked next to the target.
+        if ! dllPath="$(PATH="$(dirname "$target"):$HOST_PATH" type -P "$dll")"; then
+          if [[ -z "$inOutput" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
+            continue
+          fi
+          echo unable to find "$dll" in "$HOST_PATH" >&2
+          exit 1
+        fi
       fi
-      echo unable to find "$dll" in "$HOST_PATH" >&2
-      exit 1
+      echo '    linking to:' "$dllPath"
+      CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
+      _linkDeps "$dllPath" "$dir"
     fi
-    echo '    linking to:' "$dllPath"
-    CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
-    # That DLL might have its own (transitive) dependencies,
-    # so add also all DLLs from its directory to be sure.
-    _linkDeps "$dllPath" "$dir" ""
-  done
+    _linkDeps_visited[$dir/$dll]=1
+  done < <(_dllDeps "$target")
 }
 
+# linkDLLsDir can be used to override the destination path for links.  This is
+# useful if you're trying to link dependencies of libraries into the directory
+# containing an executable.
+#
+# Arguments can be a file or directory path. Directories are searched
+# recursively.
 linkDLLs() {
   # shellcheck disable=SC2154
-  if [ ! -d "$prefix" ]; then return; fi
   (
     set -e
     shopt -s globstar nullglob
@@ -68,15 +105,26 @@ linkDLLs() {
       allowedImpureDLLsMap[$dll]=1
     done
 
-    cd "$prefix"
-
-    # Iterate over any DLL that we depend on.
-    local target
-    for target in {bin,lib,libexec}/**/*.{exe,dll}; do
-      [[ ! -f "$target" || ! -x "$target" ]] ||
-        _linkDeps "$target" "$(dirname "$target")" "1"
+    local target file
+    for target in "$@"; do
+      # Iterate over any DLL that we depend on.
+      if [[ -f "$target" ]]; then
+        _linkDeps "$target" "${linkDLLsDir-$(dirname "$target")}"
+      elif [[ -d "$target" ]]; then
+        for file in "${target%/}"/**/*.{exe,dll}; do
+          _linkDeps "$file" "${linkDLLsDir-$(dirname "$file")}"
+        done
+      else
+        echo "linkDLLs: $target is not a file or directory, skipping." 1>&2
+      fi
     done
   )
 }
 
-fixupOutputHooks+=(linkDLLs)
+_linkDLLs() {
+  # shellcheck disable=SC2154
+  if [[ ! -d $prefix || ${dontLinkDLLs-} ]]; then return; fi
+  linkDLLs "$prefix"/{bin,lib,libexec}/
+}
+
+fixupOutputHooks+=(_linkDLLs)
diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index b1b5daeb00f1..1e90828a6643 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -363,6 +363,13 @@ originalAttrs:
           fi
       done
     ''
+    + lib.optionalString stdenv.targetPlatform.isCygwin ''
+      targetBinDir="''${targetConfig+$targetConfig/}bin"
+      for i in "''${!outputBin}/$targetLibDir"/cyg*.dll; do
+        mkdir -p "''${!outputLib}/$targetBinDir"
+        mv "$i" "''${!outputLib}/$targetBinDir"/
+      done
+    ''
     # if cross-compiling, link from $lib/lib to $lib/${targetConfig}.
     # since native-compiles have $lib/lib as a directory (not a
     # symlink), this ensures that in every case we can assume that
