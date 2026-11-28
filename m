From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stdenv/generic/make: pass -j only if we are not inheriting a jobserver
Date: Sat, 28 Nov 2026 15:58:07 +0000
Message-ID: <594615.patch.cb6a8a2f0fd8@nixpkgs.nixlore.dev>
In-Reply-To: <594615@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615/commits/cb6a8a2f0fd88f8da4b3dc17daea21fb6226cd74
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you pass -j while you have inherited a jobserver, the jobserver pool
is discarded and a new one is created.

This defeats the purpose of jobservers.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..fcf90bb869ac 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -997,6 +997,11 @@ if ((NIX_BUILD_CORES <= 0)); then
 fi
 export NIX_BUILD_CORES
 
+# We need to determine when we are already using a jobserver because passing -j
+# can lead to a (silently) discarded jobserver.
+inJobserver() {
+  [[ ${MAKEFLAGS-} == *--jobserver-auth=* || ${MAKEFLAGS-} == *--jobserver-fds=* ]]
+}
 
 # Prevent SSL libraries from using certificates in /etc/ssl, unless set explicitly.
 # Leave it in impure shells for convenience.
@@ -1518,11 +1523,14 @@ buildPhase() {
 
         # shellcheck disable=SC2086
         local flagsArray=(
-            ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
             SHELL="$SHELL"
         )
         concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
 
+        if [[ -n "${enableParallelBuilding-}" ]] && ! inJobserver; then
+            flagsArray+=("-j${NIX_BUILD_CORES}")
+        fi
+
         echoCmd 'build flags' "${flagsArray[@]}"
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
@@ -1556,12 +1564,15 @@ checkPhase() {
         # Old bash empty array hack
         # shellcheck disable=SC2086
         local flagsArray=(
-            ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
             SHELL="$SHELL"
         )
 
         concatTo flagsArray makeFlags makeFlagsArray checkFlags=VERBOSE=y checkFlagsArray checkTarget
 
+        if [[ -n "${enableParallelChecking-}" ]] && ! inJobserver; then
+            flagsArray+=("-j${NIX_BUILD_CORES}")
+        fi
+
         echoCmd 'check flags' "${flagsArray[@]}"
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
 
@@ -1590,12 +1601,15 @@ installPhase() {
 
     # shellcheck disable=SC2086
     local flagsArray=(
-        ${enableParallelInstalling:+-j${NIX_BUILD_CORES}}
         SHELL="$SHELL"
     )
 
     concatTo flagsArray makeFlags makeFlagsArray installFlags installFlagsArray installTargets=install
 
+    if [[ -n "${enableParallelInstalling-}" ]] && ! inJobserver; then
+        flagsArray+=("-j${NIX_BUILD_CORES}")
+    fi
+
     echoCmd 'install flags' "${flagsArray[@]}"
     make ${makefile:+-f $makefile} "${flagsArray[@]}"
     unset flagsArray
@@ -1672,13 +1686,16 @@ installCheckPhase() {
         # Old bash empty array hack
         # shellcheck disable=SC2086
         local flagsArray=(
-            ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
             SHELL="$SHELL"
         )
 
         concatTo flagsArray makeFlags makeFlagsArray \
           installCheckFlags installCheckFlagsArray installCheckTarget=installcheck
 
+        if [[ -n "${enableParallelChecking-}" ]] && ! inJobserver; then
+            flagsArray+=("-j${NIX_BUILD_CORES}")
+        fi
+
         echoCmd 'installcheck flags' "${flagsArray[@]}"
         make ${makefile:+-f $makefile} "${flagsArray[@]}"
         unset flagsArray
