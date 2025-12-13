From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] npmConfigHook: always make cache writable when using cache v2
Date: Sat, 13 Dec 2025 18:30:00 +0000
Message-ID: <470517.patch.f297c444c228@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517/commits/f297c444c22845de73a5cc555448630dffb5c6d6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hooks/npm-config-hook.sh                  | 44 ++++++++++---------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index a28b346dac84..18937c85c692 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -28,29 +28,27 @@ npmConfigHook() {
         exit 1
     fi
 
+    if [[ -e "$npmDeps/cache_version" ]]; then
+      local -r cacheVersion=$(cat "$npmDeps/cache_version")
+    else
+      local -r cacheVersion="1"
+    fi
+
     # Only run this in buildNpmPackage, this is just for a nicer error message; we trust that
     # people using the setup hook directly also know how FODs work. ;)
-    if [[ -n ${NIX_NPM_CACHE_VERSION+x} ]]; then
-      if [[ -e "$npmDeps/cache_version" ]]; then
-        local -r cacheVersion=$(cat "$npmDeps/cache_version")
-      else
-        local -r cacheVersion="1"
-      fi
-
-      if [[ $NIX_NPM_CACHE_VERSION != $cacheVersion ]]; then
-        echo
-        echo "ERROR: npmDepsHash is out of date"
-        echo
-        echo "The cache version in the arguments to buildNpmPackage ($NIX_NPM_CACHE_VERSION) is not the same as the one in $npmDeps ($cacheVersion)."
-        echo
-        echo "To fix the issue:"
-        echo '1. Use `lib.fakeHash` as the npmDepsHash value'
-        echo "2. Build the derivation and wait for it to fail with a hash mismatch"
-        echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
-        echo
+    if [[ -n ${NIX_NPM_CACHE_VERSION+x} ]] && [[ $NIX_NPM_CACHE_VERSION != $cacheVersion ]]; then
+      echo
+      echo "ERROR: npmDepsHash is out of date"
+      echo
+      echo "The cache version in the arguments to buildNpmPackage ($NIX_NPM_CACHE_VERSION) is not the same as the one in $npmDeps ($cacheVersion)."
+      echo
+      echo "To fix the issue:"
+      echo '1. Use `lib.fakeHash` as the npmDepsHash value'
+      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+      echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
+      echo
 
-        exit 1
-      fi
+      exit 1
     fi
 
     local -r cacheLockfile="$npmDeps/package-lock.json"
@@ -103,7 +101,11 @@ npmConfigHook() {
 
     local cachePath
 
-    if [ -z "${makeCacheWritable-}" ]; then
+    # When a given cache key has multiple entries (which is the case with
+    # cache version 2), npm always needs to write to the cache.
+    #
+    # TODO(winter): report upstream?
+    if [ -z "${makeCacheWritable-}" ] && (( cacheVersion == 1 )); then
         cachePath="$npmDeps"
     else
         echo "Making cache writable"
