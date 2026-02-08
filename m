From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] cygwin-dll-link: fix indentation
Date: Sun, 08 Feb 2026 21:45:57 +0000
Message-ID: <488500.patch.b23c8ab81697@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/b23c8ab816970e41fc982334896e1fc0fa0dffa5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/cygwin-dll-link.sh            | 52 +++++++++----------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index d5724794921d..8a409a8a488c 100644
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -1,6 +1,6 @@
 addLinkDLLPaths() {
-    addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
-    addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
+  addToSearchPath "LINK_DLL_FOLDERS" "$1/lib"
+  addToSearchPath "LINK_DLL_FOLDERS" "$1/bin"
 }
 
 addEnvHooks "$targetOffset" addLinkDLLPaths
@@ -15,33 +15,33 @@ addOutputDLLPaths() {
 postInstallHooks+=(addOutputDLLPaths)
 
 _dllDeps() {
-    "$OBJDUMP" -p "$1" \
-        | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
-        | sort -u
+  "$OBJDUMP" -p "$1" \
+    | sed -n 's/.*DLL Name: \(.*\)/\1/p' \
+    | sort -u
 }
 
 _linkDeps() {
-    local target="$1" dir="$2" check="$3"
-    echo 'target:' "$target"
-    local dll
-    _dllDeps "$target" | while read dll; do
-        echo '  dll:' "$dll"
-        if [[ -e "$dir/$dll" ]]; then continue; fi
-        # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
-        local dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"
-        if [[ -z "$dllPath" ]]; then
-          if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
-             continue
-          fi
-          echo unable to find $dll in $LINK_DLL_FOLDERS >&2
-          exit 1
-        fi
-        echo '    linking to:' "$dllPath"
-        CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
-        # That DLL might have its own (transitive) dependencies,
-        # so add also all DLLs from its directory to be sure.
-        _linkDeps "$dllPath" "$dir" ""
-    done
+  local target="$1" dir="$2" check="$3"
+  echo 'target:' "$target"
+  local dll
+  _dllDeps "$target" | while read dll; do
+    echo '  dll:' "$dll"
+    if [[ -e "$dir/$dll" ]]; then continue; fi
+    # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
+    local dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"
+    if [[ -z "$dllPath" ]]; then
+      if [[ -z "$check" || -n "${allowedImpureDLLsMap[$dll]}" ]]; then
+        continue
+      fi
+      echo unable to find $dll in $LINK_DLL_FOLDERS >&2
+      exit 1
+    fi
+    echo '    linking to:' "$dllPath"
+    CYGWIN+=\ winsymlinks:nativestrict ln -sr "$dllPath" "$dir"
+    # That DLL might have its own (transitive) dependencies,
+    # so add also all DLLs from its directory to be sure.
+    _linkDeps "$dllPath" "$dir" ""
+  done
 }
 
 linkDLLs() {
