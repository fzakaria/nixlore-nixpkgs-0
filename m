From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nuke-references: replace perl with sed
Date: Wed, 05 Aug 2026 10:33:46 +0000
Message-ID: <549486.patch.c1efe4fb0bc4@nixpkgs.nixlore.dev>
In-Reply-To: <549486@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486/commits/c1efe4fb0bc486ae27da2ba2b99bbeee1a080ff6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/nuke-references/default.nix |  8 ++++---
 pkgs/build-support/nuke-references/nuke-refs  | 23 +++++++++++++++----
 2 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index 6eab2ecb7144..af84842aea62 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -6,7 +6,7 @@
 {
   lib,
   replaceVarsWith,
-  perl,
+  gnused,
   signingUtils,
   stdenvNoCC,
   shell ? stdenvNoCC.shell,
@@ -14,8 +14,10 @@
 replaceVarsWith {
   src = ./nuke-refs;
   replacements = {
-    inherit perl; # FIXME: get rid of perl dependency.
-    inherit (builtins) storeDir;
+    sed = lib.getExe gnused;
+    # `,` is used as the delimiter in multiple sed expressions
+    storeDir = lib.escape [ "," ] builtins.storeDir;
+    storeDirEscaped = lib.escape [ "," ] (lib.escapeRegex builtins.storeDir);
     shell = lib.getBin shell + (shell.shellPath or "");
     signingUtils = lib.optionalString (
       stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
diff --git a/pkgs/build-support/nuke-references/nuke-refs b/pkgs/build-support/nuke-references/nuke-refs
index 8a5a65973fca..bac4819b475c 100644
--- a/pkgs/build-support/nuke-references/nuke-refs
+++ b/pkgs/build-support/nuke-references/nuke-refs
@@ -6,23 +6,36 @@ if [[ -n "@signingUtils@" ]]; then
     source "@signingUtils@"
 fi
 
-excludes=""
+declare -a excludeHashes=()
 while getopts e: o; do
     case "$o" in
-        e) storeId=$(echo "$OPTARG" | @perl@/bin/perl -ne "print \"\$1\" if m|^\Q@storeDir@\E/([a-z0-9]{32})-.*|")
-           if [ -z "$storeId" ]; then
+        e) if [[ "$OPTARG" =~ ^@storeDirEscaped@/([a-z0-9]{32})- ]]; then
+               excludeHashes+=("${BASH_REMATCH[1]}")
+           else
                echo "-e argument must be a Nix store path"
                exit 1
            fi
-           excludes="$excludes(?!$storeId)"
         ;;
     esac
 done
 shift $(($OPTIND-1))
 
+declare -a sedArgs=()
+if [[ "${#excludeHashes[@]}" -gt 0 ]]; then
+    declare excludeAlternation oldIFS="$IFS"
+    IFS='|'
+    excludeAlternation="${excludeHashes[*]}"
+    IFS="$oldIFS"
+    sedArgs+=(-e "s,@storeDirEscaped@/($excludeAlternation)-,@storeDir@/#\1-,g")
+fi
+sedArgs+=(-e "s,@storeDirEscaped@/[a-z0-9]{32}-,@storeDir@/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-,g")
+if [[ "${#excludeHashes[@]}" -gt 0 ]]; then
+    sedArgs+=(-e "s,@storeDirEscaped@/#([a-z0-9]{32})-,@storeDir@/\1-,g")
+fi
+
 for i in "$@"; do
     if test ! -L "$i" -a -f "$i"; then
-        cat "$i" | @perl@/bin/perl -pe "s|\Q@storeDir@\E/$excludes[a-z0-9]{32}-|@storeDir@/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" > "$i.tmp"
+        @sed@ -E "${sedArgs[@]}" "$i" > "$i.tmp"
         if test -x "$i"; then chmod +x "$i.tmp"; fi
         mv "$i.tmp" "$i"
         if [[ -n "@signingUtils@" ]]; then
