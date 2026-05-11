From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] cc-wrapper: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:53 +0000
Message-ID: <519141.patch.ed3ba008d4d5@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/ed3ba008d4d55718d107714d62794c461dd03f1b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d926d85425a3..9ee833e30cf9 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -92,6 +92,8 @@ let
     escapeShellArgs
     getBin
     getDev
+    getExe
+    getExe'
     getLib
     getName
     getVersion
@@ -145,7 +147,7 @@ let
   # unstable implementation detail, however.
   suffixSalt =
     replaceStrings [ "-" "." ] [ "_" "_" ] targetPlatform.config
-    + lib.optionalString (targetPlatform.isDarwin && targetPlatform.isStatic) "_static";
+    + optionalString (targetPlatform.isDarwin && targetPlatform.isStatic) "_static";
 
   useGccForLibs =
     useCcForLibs
@@ -514,7 +516,7 @@ stdenvNoCC.mkDerivation {
 
     include() {
       printf -- '%s %s\n' "$1" "$2"
-      ${lib.optionalString useMacroPrefixMap ''
+      ${optionalString useMacroPrefixMap ''
         local scrubbed="$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-''${2#"$NIX_STORE"/*-}"
         printf -- '-fmacro-prefix-map=%s=%s\n' "$2" "$scrubbed"
       ''}
@@ -754,7 +756,7 @@ stdenvNoCC.mkDerivation {
         done
       ''
       + optionalString (libc.w32api or null != null) ''
-        include "${systemIncludeFlag}" "${lib.getDev libc.w32api}${
+        include "${systemIncludeFlag}" "${getDev libc.w32api}${
           libc.incdir or "/include/w32api"
         }" >> $out/nix-support/libc-cflags
       ''
@@ -916,7 +918,7 @@ stdenvNoCC.mkDerivation {
 
     # For clang, this is handled in add-clang-cc-cflags-before.sh
     + optionalString (!isClang && machineFlags != [ ]) ''
-      printf "%s\n" ${lib.escapeShellArgs machineFlags} >> $out/nix-support/cc-cflags-before
+      printf "%s\n" ${escapeShellArgs machineFlags} >> $out/nix-support/cc-cflags-before
     ''
 
     # TODO: categorize these and figure out a better place for them
@@ -1018,14 +1020,14 @@ stdenvNoCC.mkDerivation {
 
     # for substitution in utils.bash
     # TODO(@sternenseemann): invent something cleaner than passing in "" in case of absence
-    expandResponseParams = lib.optionalString (expand-response-params != "") (
-      lib.getExe expand-response-params
+    expandResponseParams = optionalString (expand-response-params != "") (
+      getExe expand-response-params
     );
     # TODO(@sternenseemann): rename env var via stdenv rebuild
     shell = getBin runtimeShell + runtimeShell.shellPath or "";
     gnugrep_bin = optionalString (!nativeTools) gnugrep;
-    rm = if nativeTools then "rm" else lib.getExe' coreutils "rm";
-    mktemp = if nativeTools then "mktemp" else lib.getExe' coreutils "mktemp";
+    rm = if nativeTools then "rm" else getExe' coreutils "rm";
+    mktemp = if nativeTools then "mktemp" else getExe' coreutils "mktemp";
     # stdenv.cc.cc should not be null and we have nothing better for now.
     # if the native impure bootstrap is gotten rid of this can become `inherit cc;` again.
     cc = optionalString (!nativeTools) cc;
@@ -1036,8 +1038,8 @@ stdenvNoCC.mkDerivation {
     default_hardening_flags_str = toString defaultHardeningFlags;
     inherit useMacroPrefixMap;
     # These will become empty strings when not targeting Darwin.
-    darwinMinVersion = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
-    darwinMinVersionVariable = lib.optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
+    darwinMinVersion = optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersion;
+    darwinMinVersionVariable = optionalString targetPlatform.isDarwin targetPlatform.darwinMinVersionVariable;
     # Wrapped compilers should do something useful even when no SDK is provided at `DEVELOPER_DIR`.
     ${if stdenvNoCC.targetPlatform.isDarwin && apple-sdk != null then "fallback_sdk" else null} =
       apple-sdk.__spliced.buildTarget or apple-sdk;
