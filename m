From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] cygwin-dll-link: move DLLs to $lib/bin by default
Date: Tue, 30 Sep 2025 16:24:28 +0000
Message-ID: <447520.patch.baac2c6a9d4c@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/baac2c6a9d4c177d113ba87cbd76eb6f3792ca17
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix     |  4 ++--
 .../setup-hooks/cygwin-dll-link.sh            | 21 +++++++++----------
 .../interpreters/perl/interpreter.nix         |  2 +-
 3 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 72b468c31ed7..99e40e5fa4ae 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -604,7 +604,7 @@ stdenvNoCC.mkDerivation {
         if targetPlatform.isCygwin then
           (
             ''
-              echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_bin}/lib" >> $out
+              echo addToSearchPath "HOST_PATH" "${cc_bin}/lib" >> $out
               # Work around build failure caused by the gnulib workaround for
               # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
               # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
@@ -612,7 +612,7 @@ stdenvNoCC.mkDerivation {
             ''
             # in a cross-toolchain, cygstdc++-6.dll is in /lib, but otherwise it's in /bin
             + lib.optionalString (targetPlatform == hostPlatform) ''
-              echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_bin}/bin" >> $out
+              echo addToSearchPath "HOST_PATH" "${cc_bin}/bin" >> $out
             ''
           )
         else
diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index 447d79461cdb..136157853216 100644
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -1,21 +1,20 @@
 # shellcheck shell=bash
 
-addLinkDLLPaths() {
-  addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
-  addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
+_moveDLLsToLib() {
+  if [[ "${dontMoveDLLsToLib-}" ]]; then return; fi
+  # shellcheck disable=SC2154
+  moveToOutput "bin/*.dll" "${!outputLib}"
 }
 
-# shellcheck disable=SC2154
-addEnvHooks "$targetOffset" addLinkDLLPaths
+preFixupHooks+=(_moveDLLsToLib)
 
 addOutputDLLPaths() {
   for output in $(getAllOutputNames); do
-    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/lib"
-    addToSearchPath "LINK_DLL_FOLDERS" "${!output}/bin"
+    addToSearchPath "HOST_PATH" "${!output}/bin"
   done
 }
 
-postInstallHooks+=(addOutputDLLPaths)
+preFixupHooks+=(addOutputDLLPaths)
 
 _dllDeps() {
   [ -z "${OBJDUMP:-}" ] && echo "_dllDeps: '\$OBJDUMP' variable is empty, skipping." 1>&2 && return
@@ -36,13 +35,13 @@ _linkDeps() {
       CYGWIN+=\ winsymlinks:nativestrict ln -sr /bin/cygwin1.dll "$dir"
       continue
     fi
-    # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
+    # Locate the DLL - it should be an *executable* file on $HOST_PATH.
     local dllPath
-    if ! dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"; then
+    if ! dllPath="$(PATH="$(dirname "$target"):$HOST_PATH" type -P "$dll")"; then
       if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
         continue
       fi
-      echo unable to find "$dll" in "$LINK_DLL_FOLDERS" >&2
+      echo unable to find "$dll" in "$HOST_PATH" >&2
       exit 1
     fi
     echo '    linking to:' "$dllPath"
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 88e9c54fec54..3839acfd6bcb 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -441,7 +441,7 @@ stdenv.mkDerivation (
     setupHook = ./setup-hook-cross.sh;
   }
   // lib.optionalAttrs (stdenv.hostPlatform.isCygwin) {
-    # in cygwin we need PATH and LINK_DLL_FOLDERS set up for these dependencies
+    # in cygwin we need PATH and HOST_PATH set up for these dependencies
     buildInputs = [ zlib ];
     nativeBuildInputs = lib.optional (!crossCompiling && enableCrypt) libxcrypt;
   }
