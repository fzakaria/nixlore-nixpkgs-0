From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ninja/setup-hook: pass -j only if we are not in jobserver mode
Date: Sat, 28 Nov 2026 15:58:08 +0000
Message-ID: <594615.patch.b074dacae537@nixpkgs.nixlore.dev>
In-Reply-To: <594615@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615/commits/b074dacae5373ae17986888a4aaad92b884938eb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ninja in jobserver mode requires that invocations are not passed -j
otherwise this will disable jobserver.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/me/meson/setup-hook.sh |  7 ++++++-
 pkgs/by-name/ni/ninja/setup-hook.sh | 29 ++++++++++++++++-------------
 2 files changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 6548008d6662..5c78b179edf4 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -75,7 +75,12 @@ mesonCheckPhase() {
         buildCores="$NIX_BUILD_CORES"
     fi
 
-    TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
+    # -j will disable jobserver mode, so do not pass it if we are in a jobserver mode.
+    if inJobserver; then
+      TERM=dumb ninja $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
+    else
+      TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
+    fi
 
     # Parallel checking is enabled by default.
     local testCores=1
diff --git a/pkgs/by-name/ni/ninja/setup-hook.sh b/pkgs/by-name/ni/ninja/setup-hook.sh
index 4573aceea3c6..e89a6e910c9e 100644
--- a/pkgs/by-name/ni/ninja/setup-hook.sh
+++ b/pkgs/by-name/ni/ninja/setup-hook.sh
@@ -4,15 +4,17 @@ ninjaBuildPhase() {
     runHook preBuild
 
     local buildCores=1
+    local flagsArray=()
 
     # Parallel building is enabled by default.
-    if [ "${enableParallelBuilding-1}" ]; then
+    # NOTE: -j disables ninja's client jobserver mode.
+    if [ "${enableParallelBuilding-1}" ] && ! inJobserver; then
         buildCores="$NIX_BUILD_CORES"
+        flagsArray+=("-j$buildCores")
+    elif [ -z "${enableParallelBuilding-1}" ]; then
+        flagsArray+=("-j1")
     fi
 
-    local flagsArray=(
-        "-j$buildCores"
-    )
     concatTo flagsArray ninjaFlags ninjaFlagsArray
 
     echoCmd 'build flags' "${flagsArray[@]}"
@@ -34,14 +36,15 @@ ninjaCheckPhase() {
         echo "no test target found in ninja, doing nothing"
     else
         local buildCores=1
+        local flagsArray=()
 
-        if [ "${enableParallelChecking-1}" ]; then
+        if [ "${enableParallelChecking-1}" ] && ! inJobserver; then
             buildCores="$NIX_BUILD_CORES"
+            flagsArray+=("-j$buildCores")
+        elif [ -z "${enableParallelChecking-1}" ]; then
+          flagsArray+=("-j1")
         fi
 
-        local flagsArray=(
-            "-j$buildCores"
-        )
         concatTo flagsArray ninjaFlags ninjaFlagsArray checkTarget
 
         echoCmd 'check flags' "${flagsArray[@]}"
@@ -55,16 +58,16 @@ ninjaInstallPhase() {
     runHook preInstall
 
     local buildCores=1
+    local flagsArray=()
 
     # Parallel building is enabled by default.
-    if [ "${enableParallelInstalling-1}" ]; then
+    if [ "${enableParallelInstalling-1}" ] && ! inJobserver; then
         buildCores="$NIX_BUILD_CORES"
+        flagsArray+=("-j$buildCores")
+    elif [ -z "${enableParallelInstalling-1}" ]; then
+        flagsArray+=("-j1")
     fi
 
-    # shellcheck disable=SC2086
-    local flagsArray=(
-        "-j$buildCores"
-    )
     concatTo flagsArray ninjaFlags ninjaFlagsArray installTargets=install
 
     echoCmd 'install flags' "${flagsArray[@]}"
