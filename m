From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] cygwin-dll-link: fix shellcheck warnings
Date: Sun, 08 Feb 2026 21:46:40 +0000
Message-ID: <488500.patch.208e7dd03b5c@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/208e7dd03b5c4e2527ee45ded59fbf1028d6ba0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/cygwin-dll-link.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index 8a409a8a488c..a9309925e658 100644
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
@@ -24,16 +27,16 @@ _linkDeps() {
   local target="$1" dir="$2" check="$3"
   echo 'target:' "$target"
   local dll
-  _dllDeps "$target" | while read dll; do
+  _dllDeps "$target" | while read -r dll; do
     echo '  dll:' "$dll"
     if [[ -e "$dir/$dll" ]]; then continue; fi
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
@@ -45,6 +48,7 @@ _linkDeps() {
 }
 
 linkDLLs() {
+  # shellcheck disable=SC2154
   if [ ! -d "$prefix" ]; then return; fi
   (
     set -e
