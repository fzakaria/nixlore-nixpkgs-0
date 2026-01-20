From: "Guillaume Girol" <guillaume.girol@rubycat.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapQtAppsHook: wrap once per output instead of only the first output
Date: Tue, 20 Jan 2026 15:47:07 +0000
Message-ID: <481986.patch.09d904640ac1@nixpkgs.nixlore.dev>
In-Reply-To: <481986@nixpkgs.nixlore.dev>
References: <481986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481986/commits/09d904640ac19bd48e2e4044a8df31148d2657e4
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `wrapQtAppsHook` function is called for each output, with prefix set
to the path of the output. As a result, with the previous code it would
only wrap the first output. Instead, ensure the code is called only once
on each output.
---
 .../libraries/qt-5/hooks/wrap-qt-apps-hook.sh   | 17 ++++++++++++-----
 .../libraries/qt-6/hooks/wrap-qt-apps-hook.sh   | 16 ++++++++++++----
 2 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index 42b685e7f792..6f7cdac0c941 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -1,5 +1,7 @@
 if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
-__nix_wrapQtAppsHook=1  # Don't run this hook more than once.
+__nix_wrapQtAppsHook=1
+# wrap only once per output
+declare -a qtWrapperDoneForOuputs
 
 # Inherit arguments given in mkDerivation
 qtWrapperArgs=( ${qtWrapperArgs-} )
@@ -72,12 +74,17 @@ wrapQtAppsHook() {
     # skip this hook when requested
     [ -z "${dontWrapQtApps-}" ] || return 0
 
-    # guard against running multiple times (e.g. due to propagation)
-    [ -z "$wrapQtAppsHookHasRun" ] || return 0
-    wrapQtAppsHookHasRun=1
+    local doneOutput
+    for doneOutput in "${qtWrapperDoneForOuputs[@]}"; do
+      if [ "$doneOutput" = "$prefix" ]; then
+        nixWarnLog "Warning: attempted to wrapQtAppsHook $prefix a second time"
+        return 0
+      fi
+    done
+    qtWrapperDoneForOuputs+=("$prefix")
 
     local targetDirs=( "$prefix/bin" "$prefix/sbin" "$prefix/libexec" "$prefix/Applications" "$prefix/"*.app )
-    echo "wrapping Qt applications in ${targetDirs[@]}"
+    echo "wrapping Qt applications in ${targetDirs[*]}"
 
     for targetDir in "${targetDirs[@]}"
     do
diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index cc3e9179475d..18056b9ddf3b 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -1,5 +1,7 @@
 if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
-    __nix_wrapQtAppsHook=1 # Don't run this hook more than once.
+    __nix_wrapQtAppsHook=1
+    # wrap only once per output
+    declare -a qtWrapperDoneForOuputs
 
     # Inherit arguments given in mkDerivation
     qtWrapperArgs=(${qtWrapperArgs-})
@@ -71,11 +73,17 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
         [ -z "${dontWrapQtApps-}" ] || return 0
 
         # guard against running multiple times (e.g. due to propagation)
-        [ -z "$wrapQtAppsHookHasRun" ] || return 0
-        wrapQtAppsHookHasRun=1
+        local doneOutput
+        for doneOutput in "${qtWrapperDoneForOuputs[@]}"; do
+          if [ "$doneOutput" = "$prefix" ]; then
+            nixWarnLog "Warning: attempted to wrapQtAppsHook $prefix a second time"
+            return 0
+          fi
+        done
+        qtWrapperDoneForOuputs+=("$prefix")
 
         local targetDirs=("$prefix/bin" "$prefix/sbin" "$prefix/libexec" "$prefix/Applications" "$prefix/"*.app)
-        echo "wrapping Qt applications in ${targetDirs[@]}"
+        echo "wrapping Qt applications in ${targetDirs[*]}"
 
         for targetDir in "${targetDirs[@]}"; do
             [ -d "$targetDir" ] || continue
