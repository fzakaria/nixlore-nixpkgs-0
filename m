From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] importNpmLock: only replace the original package.json in postInstall so npm prune can work correctly
Date: Wed, 29 Oct 2025 03:27:04 +0000
Message-ID: <456663.patch.bd4c680116fe@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663/commits/bd4c680116fe240be17f29788b5f2701de09ec0e
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/import-npm-lock/hooks/default.nix    |   2 +
 .../import-npm-lock/hooks/npm-config-hook.sh  | 110 ++++++++++--------
 2 files changed, 65 insertions(+), 47 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/default.nix b/pkgs/build-support/node/import-npm-lock/hooks/default.nix
index 4a54628e1d64..2855145bf90d 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/hooks/default.nix
@@ -4,6 +4,7 @@
   makeSetupHook,
   srcOnly,
   nodejs,
+  jq,
 }:
 {
   npmConfigHook = makeSetupHook {
@@ -13,6 +14,7 @@
       nodeGyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
       canonicalizeSymlinksScript = ./canonicalize-symlinks.js;
       storePrefix = builtins.storeDir;
+      jq = lib.getExe jq;
     };
   } ./npm-config-hook.sh;
 
diff --git a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
index 35c3a2061d4b..86020e9edf0e 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
@@ -1,70 +1,86 @@
 # shellcheck shell=bash
 
 npmConfigHook() {
-    echo "Executing npmConfigHook"
+  echo "Executing npmConfigHook"
 
-    if [ -n "${npmRoot-}" ]; then
-      pushd "$npmRoot"
-    fi
+  if [ -n "${npmRoot-}" ]; then
+    pushd "$npmRoot"
+  fi
 
-    if [ -z "${npmDeps-}" ]; then
-        echo "Error: 'npmDeps' should be set when using npmConfigHook."
-        exit 1
-    fi
+  if [ -z "${npmDeps-}" ]; then
+    echo "Error: 'npmDeps' should be set when using npmConfigHook."
+    exit 1
+  fi
 
-    echo "Configuring npm"
+  echo "Configuring npm"
 
-    export HOME="$TMPDIR"
-    export npm_config_nodedir="@nodeSrc@"
-    export npm_config_node_gyp="@nodeGyp@"
-    npm config set offline true
-    npm config set progress false
-    npm config set fund false
+  export HOME="$TMPDIR"
+  export npm_config_nodedir="@nodeSrc@"
+  export npm_config_node_gyp="@nodeGyp@"
+  npm config set offline true
+  npm config set progress false
+  npm config set fund false
 
-    echo "Installing patched package.json/package-lock.json"
+  echo "Installing patched package.json/package-lock.json"
 
-    # Save original package.json/package-lock.json for closure size reductions.
-    # The patched one contains store paths we don't want at runtime.
-    mv package.json .package.json.orig
-    if test -f package-lock.json; then # Not all packages have package-lock.json.
-        mv package-lock.json .package-lock.json.orig
-    fi
-    cp --no-preserve=mode "${npmDeps}/package.json" package.json
-    cp --no-preserve=mode "${npmDeps}/package-lock.json" package-lock.json
+  # Save original package.json/package-lock.json for closure size reductions.
+  # The patched one contains store paths we don't want at runtime.
+  mv package.json .package.json.orig
+  if test -f package-lock.json; then # Not all packages have package-lock.json.
+    mv package-lock.json .package-lock.json.orig
+  fi
+  cp --no-preserve=mode "${npmDeps}/package.json" package.json
+  cp --no-preserve=mode "${npmDeps}/package-lock.json" package-lock.json
 
-    echo "Installing dependencies"
+  echo "Installing dependencies"
 
-    if ! npm install --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
-        echo
-        echo "ERROR: npm failed to install dependencies"
-        echo
-        echo "Here are a few things you can try, depending on the error:"
-        echo '1. Set `npmFlags = [ "--legacy-peer-deps" ]`'
-        echo
+  if ! npm install --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    echo
+    echo "ERROR: npm failed to install dependencies"
+    echo
+    echo "Here are a few things you can try, depending on the error:"
+    echo '1. Set `npmFlags = [ "--legacy-peer-deps" ]`'
+    echo
 
-        exit 1
-    fi
+    exit 1
+  fi
 
-    patchShebangs node_modules
+  patchShebangs node_modules
 
-    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+  npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
 
-    patchShebangs node_modules
+  patchShebangs node_modules
 
-    # Canonicalize symlinks from relative paths to the Nix store.
-    node @canonicalizeSymlinksScript@ @storePrefix@
+  # Canonicalize symlinks from relative paths to the Nix store.
+  node @canonicalizeSymlinksScript@ @storePrefix@
 
-    # Revert to pre-patched package.json/package-lock.json for closure size reductions
-    mv .package.json.orig package.json
-    if test -f ".package-lock.json.orig"; then
-        mv .package-lock.json.orig package-lock.json
-    fi
+  if [ -n "${npmRoot-}" ]; then
+    popd
+  fi
+
+  echo "Finished npmConfigHook"
+}
 
-    if [ -n "${npmRoot-}" ]; then
-      popd
+npmConfigPostInstallHook() {
+  if [ -n "${npmRoot-}" ]; then
+    pushd "$npmRoot"
+  fi
+
+  # Revert to pre-patched package.json/package-lock.json in output for closure size reduction
+  if [ -f .package.json.orig ]; then
+    local packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' .package.json.orig)"
+    if [ -d "$packageOut" ]; then
+      cp --no-preserve=mode .package.json.orig "$packageOut/package.json"
+      if [ -f .package-lock.json.orig ]; then
+        cp --no-preserve=mode .package-lock.json.orig "$packageOut/package-lock.json"
+      fi
     fi
+  fi
 
-    echo "Finished npmConfigHook"
+  if [ -n "${npmRoot-}" ]; then
+    popd
+  fi
 }
 
 postConfigureHooks+=(npmConfigHook)
+postInstallHooks+=(npmConfigPostInstallHook)
