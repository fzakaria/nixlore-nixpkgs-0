From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: remove `foundMakefile` variable
Date: Tue, 21 Apr 2026 16:21:54 +0000
Message-ID: <512133.patch.e52045e98968@nixpkgs.nixlore.dev>
In-Reply-To: <512133@nixpkgs.nixlore.dev>
References: <512133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512133/commits/e52045e9896880e2b03e512320303467020d7de4
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable creates an unnecessary interdependency between the various
phases, which `nix develop` currently has to accomodate by manually
setting it when run with a `--phase`. This is ugly and requires nix to
have awareness of a low-level implementation detail of stdenv. See:
https://github.com/NixOS/nix/blob/15d583f3eae76c87758f005b0b4d167089521f84/src/nix/develop.cc#L605-L607

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 1c5c82be25b7..c2dce81c35cf 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1503,14 +1503,17 @@ configurePhase() {
 }
 
 
+noMakefile() {
+    [[ -z "${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]
+}
+
+
 buildPhase() {
     runHook preBuild
 
-    if [[ -z "${makeFlags-}" && -z "${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]; then
+    if [[ -z "${makeFlags-}" ]] && noMakefile; then
         echo "no Makefile or custom buildPhase, doing nothing"
     else
-        foundMakefile=1
-
         # shellcheck disable=SC2086
         local flagsArray=(
             ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
@@ -1530,7 +1533,7 @@ buildPhase() {
 checkPhase() {
     runHook preCheck
 
-    if [[ -z "${foundMakefile:-}" ]]; then
+    if noMakefile; then
         echo "no Makefile or custom checkPhase, doing nothing"
         runHook postCheck
         return
@@ -1570,13 +1573,10 @@ checkPhase() {
 installPhase() {
     runHook preInstall
 
-    # Dont reuse 'foundMakefile' set in buildPhase, a makefile may have been created in buildPhase
-    if [[ -z "${makeFlags-}" && -z "${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]; then
+    if [[ -z "${makeFlags-}" ]] && noMakefile; then
         echo "no Makefile or custom installPhase, doing nothing"
         runHook postInstall
         return
-    else
-        foundMakefile=1
     fi
 
     if [ -n "$prefix" ]; then
@@ -1657,7 +1657,7 @@ fixupPhase() {
 installCheckPhase() {
     runHook preInstallCheck
 
-    if [[ -z "${foundMakefile:-}" ]]; then
+    if [[ -z "${makeFlags-}" ]] && noMakefile; then
         echo "no Makefile or custom installCheckPhase, doing nothing"
     #TODO(@oxij): should flagsArray influence make -n?
     elif [[ -z "${installCheckTarget:-}" ]] \
