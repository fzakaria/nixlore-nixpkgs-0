From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: update code that explicitly disables pre/post hooks
Date: Sun, 04 Oct 2026 15:29:37 +0000
Message-ID: <570194.patch.5f9cef6c2c34@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194/commits/5f9cef6c2c34d8852dca4f5554e74e674b7d6fc2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh                      | 1 +
 .../interpreters/python/hooks/conda-unpack-hook.sh          | 2 +-
 .../interpreters/python/hooks/egg-unpack-hook.sh            | 2 +-
 .../interpreters/python/hooks/wheel-unpack-hook.sh          | 2 +-
 pkgs/development/python-modules/granian/default.nix         | 6 +++++-
 5 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 9a5a8e2f7987..e1e9772cfb8c 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -85,6 +85,7 @@ finish() {
     if [ -z "$skipPostFetch" ]; then
         runHook postFetch
     fi
+    runHookDone[postFetch]=1
 
     exit 0
 }
diff --git a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
index b9d13fe1ee10..f90ccc1d42bc 100644
--- a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
@@ -8,7 +8,7 @@ condaUnpackPhase() {
     # use lbzip2 for parallel decompression (bz2 is slow)
     lbzip2 -dc -n $NIX_BUILD_CORES $src | tar --exclude='info' -x
 
-    # runHook postUnpack # Calls find...?
+    runHookDone[postUnpack]=1 # Calls find...?
     echo "Finished executing condaUnpackPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
index 25d099bfc5ef..8fb33194b6ca 100644
--- a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
@@ -7,7 +7,7 @@ eggUnpackPhase() {
 
     cp "$src" "$(stripHash "$src")"
 
-    # runHook postUnpack # Calls find...?
+    runHookDone[postUnpack]=1 # Calls find...?
     echo "Finished executing eggUnpackPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
index d15ec0412c25..4b81cb3b6eb9 100644
--- a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
@@ -8,7 +8,7 @@ wheelUnpackPhase() {
     mkdir -p dist
     cp "$src" "dist/$(stripHash "$src")"
 
-    # runHook postUnpack # Calls find...?
+    runHookDone[postUnpack]=1 # Calls find...?
     echo "Finished executing wheelUnpackPhase"
 }
 
diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 2a1b0745899b..70843e0b3eba 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -112,9 +112,13 @@ buildPythonPackage rec {
     # overridePythonAttrs is not available in finalAttrs.finalPackage
     pytest = granian.overridePythonAttrs {
       pname = "granian-with-check-phase";
+
+      preHook = ''
+        runHookDone[preBuild]=1
+      '';
+
       # skip repeat build
       buildPhase = ''
-        # runHook preBuild
         die() { echo >&2 "$@"; exit 1; }
         [[ ! -d dist ]] || die "ERROR: dist/ found at start of buildPhase"
         cp -r ${granian.dist} dist
