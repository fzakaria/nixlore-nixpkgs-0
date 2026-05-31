From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 31 May 2026 09:46:37 +0000
Message-ID: <461881.rc3330013463@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329950616@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329950616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3330013463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ++ additionalBinaries;
> +    in
> +    [
> +      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
> +      "--prefix PATH : ${lib.makeBinPath runtimeBins}"

You can try locally with these patches. The first patch you can squash to your PR, but I'll need to open a separate staging PR for the second patch.
```patch
From 8a373c8a1b4f6cd728d494ec6a72fcb9c8fd6552 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Sun, 31 May 2026 10:44:22 +0100
Subject: [PATCH 1/2] fixup! polymc structuredAttrs

---
 pkgs/by-name/po/polymc/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
index cd68fde35a65..a3759dd21900 100644
--- a/pkgs/by-name/po/polymc/package.nix
+++ b/pkgs/by-name/po/polymc/package.nix
@@ -110,11 +110,19 @@ symlinkJoin {
       ++ additionalBinaries;
     in
     [
-      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
+      "--prefix"
+      "POLYMC_JAVA_PATHS"
+      ":"
+      (lib.makeSearchPath "bin/java" jdks)
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
-      "--prefix PATH : ${lib.makeBinPath runtimeBins}"
+      "--set"
+      "LD_LIBRARY_PATH"
+      "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath runtimeBins)
     ];
 
   meta = {
-- 
2.54.0


From 4fc85d85737e80c0e5f05b72fabad07a8cfc2a32 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Sun, 31 May 2026 10:40:59 +0100
Subject: [PATCH 2/2] wrapQtAppsHook: support structuredAttrs

Use stdenv's concatTo helper to normalize the qtWrapperArgs input,
instead of assuming it is a space-separated list.
---
 .../libraries/qt-5/hooks/wrap-qt-apps-hook.sh   | 17 +++++++++--------
 .../libraries/qt-6/hooks/wrap-qt-apps-hook.sh   | 17 +++++++++--------
 2 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index 6f7cdac0c941..2513d02fcc52 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -3,8 +3,9 @@ __nix_wrapQtAppsHook=1
 # wrap only once per output
 declare -a qtWrapperDoneForOuputs
 
-# Inherit arguments given in mkDerivation
-qtWrapperArgs=( ${qtWrapperArgs-} )
+# Normalize qtWrapperArgs to an array
+declare -a qtWrapperArgsArray
+concatTo qtWrapperArgsArray qtWrapperArgs
 
 qtHostPathSeen=()
 
@@ -27,13 +28,13 @@ qtHostPathHook() {
     local pluginDir="$1/${qtPluginPrefix:?}"
     if [ -d "$pluginDir" ]
     then
-        qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : "$pluginDir")
+        qtWrapperArgsArray+=(--prefix QT_PLUGIN_PATH : "$pluginDir")
     fi
 
     local qmlDir="$1/${qtQmlPrefix:?}"
     if [ -d "$qmlDir" ]
     then
-        qtWrapperArgs+=(--prefix NIXPKGS_QT5_QML_IMPORT_PATH : "$qmlDir")
+        qtWrapperArgsArray+=(--prefix NIXPKGS_QT5_QML_IMPORT_PATH : "$qmlDir")
     fi
 }
 addEnvHooks "$targetOffset" qtHostPathHook
@@ -42,26 +43,26 @@ makeQtWrapper() {
     local original="$1"
     local wrapper="$2"
     shift 2
-    makeWrapper "$original" "$wrapper" "${qtWrapperArgs[@]}" "$@"
+    makeWrapper "$original" "$wrapper" "${qtWrapperArgsArray[@]}" "$@"
 }
 
 wrapQtApp() {
     local program="$1"
     shift 1
-    wrapProgram "$program" "${qtWrapperArgs[@]}" "$@"
+    wrapProgram "$program" "${qtWrapperArgsArray[@]}" "$@"
 }
 
 qtOwnPathsHook() {
     local xdgDataDir="${!outputBin}/share"
     if [ -d "$xdgDataDir" ]
     then
-        qtWrapperArgs+=(--prefix XDG_DATA_DIRS : "$xdgDataDir")
+        qtWrapperArgsArray+=(--prefix XDG_DATA_DIRS : "$xdgDataDir")
     fi
 
     local xdgConfigDir="${!outputBin}/etc/xdg"
     if [ -d "$xdgConfigDir" ]
     then
-        qtWrapperArgs+=(--prefix XDG_CONFIG_DIRS : "$xdgConfigDir")
+        qtWrapperArgsArray+=(--prefix XDG_CONFIG_DIRS : "$xdgConfigDir")
     fi
 
     qtHostPathHook "${!outputBin}"
diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index 18056b9ddf3b..73ea32bfaf21 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -3,8 +3,9 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
     # wrap only once per output
     declare -a qtWrapperDoneForOuputs
 
-    # Inherit arguments given in mkDerivation
-    qtWrapperArgs=(${qtWrapperArgs-})
+    # Normalize qtWrapperArgs to an array
+    declare -a qtWrapperArgsArray
+    concatTo qtWrapperArgsArray qtWrapperArgs
 
     qtHostPathSeen=()
 
@@ -28,12 +29,12 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
 
         local pluginDir="$1/${qtPluginPrefix:?}"
         if [ -d "$pluginDir" ]; then
-            qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : "$pluginDir")
+            qtWrapperArgsArray+=(--prefix QT_PLUGIN_PATH : "$pluginDir")
         fi
 
         local qmlDir="$1/${qtQmlPrefix:?}"
         if [ -d "$qmlDir" ]; then
-            qtWrapperArgs+=(--prefix NIXPKGS_QT6_QML_IMPORT_PATH : "$qmlDir")
+            qtWrapperArgsArray+=(--prefix NIXPKGS_QT6_QML_IMPORT_PATH : "$qmlDir")
         fi
     }
     addEnvHooks "$targetOffset" qtHostPathHook
@@ -42,24 +43,24 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
         local original="$1"
         local wrapper="$2"
         shift 2
-        makeWrapper "$original" "$wrapper" "${qtWrapperArgs[@]}" "$@"
+        makeWrapper "$original" "$wrapper" "${qtWrapperArgsArray[@]}" "$@"
     }
 
     wrapQtApp() {
         local program="$1"
         shift 1
-        wrapProgram "$program" "${qtWrapperArgs[@]}" "$@"
+        wrapProgram "$program" "${qtWrapperArgsArray[@]}" "$@"
     }
 
     qtOwnPathsHook() {
         local xdgDataDir="${!outputBin}/share"
         if [ -d "$xdgDataDir" ]; then
-            qtWrapperArgs+=(--prefix XDG_DATA_DIRS : "$xdgDataDir")
+            qtWrapperArgsArray+=(--prefix XDG_DATA_DIRS : "$xdgDataDir")
         fi
 
         local xdgConfigDir="${!outputBin}/etc/xdg"
         if [ -d "$xdgConfigDir" ]; then
-            qtWrapperArgs+=(--prefix XDG_CONFIG_DIRS : "$xdgConfigDir")
+            qtWrapperArgsArray+=(--prefix XDG_CONFIG_DIRS : "$xdgConfigDir")
         fi
 
         qtHostPathHook "${!outputBin}"
-- 
2.54.0
```
