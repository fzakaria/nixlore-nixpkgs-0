From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rust/hooks: support jobserver mode
Date: Sat, 28 Nov 2026 15:58:09 +0000
Message-ID: <594615.patch.612f83f776e6@nixpkgs.nixlore.dev>
In-Reply-To: <594615@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615/commits/612f83f776e65eabe3c285fc2b157ad205392466
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In jobserver mode, we should not pass -j otherwise this can lead to
rejection.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/build-support/rust/hooks/cargo-build-hook.sh   | 6 +++++-
 pkgs/build-support/rust/hooks/cargo-check-hook.sh   | 6 +++++-
 pkgs/build-support/rust/hooks/cargo-nextest-hook.sh | 6 +++---
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index ff752cd7b05f..b227597ee376 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -18,11 +18,15 @@ cargoBuildHook() {
     fi
 
     local flagsArray=(
-        "-j" "$NIX_BUILD_CORES"
         "--target" "@rustcTargetSpec@"
         "--offline"
     )
 
+    # cargo will reject -j when it's in jobserver mode.
+    if ! inJobserver; then
+      flagsArray+=("-j" "$NIX_BUILD_CORES")
+    fi
+
     if [ "${cargoBuildType}" != "debug" ]; then
         flagsArray+=("--profile" "${cargoBuildType}")
     fi
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 55caa8eb796d..2fd06178bf21 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -9,7 +9,11 @@ cargoCheckHook() {
         pushd "${buildAndTestSubdir}"
     fi
 
-    local flagsArray=("-j" "$NIX_BUILD_CORES")
+    local flagsArray=()
+
+    if ! inJobserver; then
+      flagsArray+=("-j" "$NIX_BUILD_CORES")
+    fi
 
     export RUST_TEST_THREADS=$NIX_BUILD_CORES
     if [[ ! -z ${dontUseCargoParallelTests-} ]]; then
diff --git a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
index a0ac1df9d3c1..1d3fae372996 100644
--- a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
@@ -15,10 +15,10 @@ cargoNextestHook() {
         "--show-progress=none"
     )
 
-    if [[ -z ${dontUseCargoParallelTests-} ]]; then
-        flagsArray+=("-j" "$NIX_BUILD_CORES")
-    else
+    if [[ -n ${dontUseCargoParallelTests-} ]]; then
         flagsArray+=("-j" "1")
+    elif ! inJobserver; then
+        flagsArray+=("-j" "$NIX_BUILD_CORES")
     fi
 
     if [ "${cargoCheckType}" != "debug" ]; then
