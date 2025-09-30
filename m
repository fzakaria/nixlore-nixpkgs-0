From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] cygwin-dll-link: fix shellcheck warnings
Date: Tue, 30 Sep 2025 16:24:26 +0000
Message-ID: <447520.patch.c84e6fd9b1b4@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/c84e6fd9b1b49caac1ba2e3bebefb145ddbfed28
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/cygwin-dll-link.sh | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index 2daf6cd8dd39..221f71a62809 100644
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -1,8 +1,11 @@
+# shellcheck shell=bash
+
 addLinkDLLPaths() {
   addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
   addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" addLinkDLLPaths
 
 addOutputDLLPaths() {
@@ -23,9 +26,10 @@ _dllDeps() {
 
 _linkDeps() {
   local target="$1" dir="$2" check="$3"
+  [[ ! -x "$target" ]] && echo "_linkDeps: $target is not executable, skipping." 1>&2 && return
   echo 'target:' "$target"
   local dll
-  _dllDeps "$target" | while read dll; do
+  _dllDeps "$target" | while read -r dll; do
     echo '  dll:' "$dll"
     if [[ -L "$dir/$dll" || -e "$dir/$dll" ]]; then continue; fi
     if [[ $dll = cygwin1.dll ]]; then
@@ -33,12 +37,12 @@ _linkDeps() {
       continue
     fi
     # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
-    local dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"
-    if [[ -z "$dllPath" ]]; then
+    local dllPath
+    if ! dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"; then
       if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
         continue
       fi
-      echo unable to find $dll in $LINK_DLL_FOLDERS >&2
+      echo unable to find "$dll" in "$LINK_DLL_FOLDERS" >&2
       exit 1
     fi
     echo '    linking to:' "$dllPath"
@@ -50,6 +54,7 @@ _linkDeps() {
 }
 
 linkDLLs() {
+  # shellcheck disable=SC2154
   if [ ! -d "$prefix" ]; then return; fi
   (
     set -e
