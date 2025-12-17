From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/build-support/node/build-npm-package: enable structuredAttrs
Date: Wed, 17 Dec 2025 09:00:13 +0000
Message-ID: <471597.patch.1483e84ee0dd@nixpkgs.nixlore.dev>
In-Reply-To: <471597@nixpkgs.nixlore.dev>
References: <471597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471597/commits/1483e84ee0dd68b294839954a770a15814278f74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/default.nix             |  2 ++
 .../node/build-npm-package/hooks/npm-build-hook.sh |  2 +-
 .../build-npm-package/hooks/npm-config-hook.sh     |  7 ++++---
 .../build-npm-package/hooks/npm-install-hook.sh    |  4 ++--
 .../node/prefetch-npm-deps/src/main.rs             | 14 ++++++++++----
 5 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 1e316d1be9c6..32ce19d903fa 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -111,6 +111,8 @@ lib.extendMkDerivation {
       # Stripping takes way too long with the amount of files required by a typical Node.js project.
       dontStrip = args.dontStrip or true;
 
+      __structuredAttrs = true;
+
       meta = (args.meta or { }) // {
         platforms = args.meta.platforms or nodejs.meta.platforms;
       };
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
index c341f672363a..21abe2ec3d0f 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
@@ -14,7 +14,7 @@ npmBuildHook() {
         exit 1
     fi
 
-    if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" "${npmBuildFlags[@]}" "${npmFlags[@]}"; then
         echo
         echo 'ERROR: `npm build` failed'
         echo
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 3e7fcbd69133..b8ef7aa56db1 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -95,7 +95,8 @@ npmConfigHook() {
     fi
 
     export CACHE_MAP_PATH="$TMP/MEOW"
-    @prefetchNpmDeps@ --map-cache
+
+    @prefetchNpmDeps@ --map-cache "$npmDeps"
 
     @prefetchNpmDeps@ --fixup-lockfile "$srcLockfile"
 
@@ -122,7 +123,7 @@ npmConfigHook() {
 
     echo "Installing dependencies"
 
-    if ! npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    if ! npm ci --ignore-scripts "${npmInstallFlags[@]}" "${npmFlags[@]}"; then
         echo
         echo "ERROR: npm failed to install dependencies"
         echo
@@ -138,7 +139,7 @@ npmConfigHook() {
 
     patchShebangs node_modules
 
-    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+    npm rebuild "${npmRebuildFlags[@]}" "${npmFlags[@]}"
 
     patchShebangs node_modules
 
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index d495caf2d048..e6b9f0a8c05e 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -12,7 +12,7 @@ npmInstallHook() {
         local dest="$packageOut/$(dirname "$file")"
         mkdir -p "$dest"
         cp "${npmWorkspace-.}/$file" "$dest"
-    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | join("\n")' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
+    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | join("\n")' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} "${npmPackFlags[@]}" "${npmFlags[@]}")")
 
     nodejsInstallExecutables "${npmWorkspace-.}/package.json"
 
@@ -22,7 +22,7 @@ npmInstallHook() {
 
     if [ ! -d "$nodeModulesPath" ]; then
         if [ -z "${dontNpmPrune-}" ]; then
-            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} "${npmPruneFlags[@]}" "${npmFlags[@]}"; then
               echo
               echo
               echo "ERROR: npm prune step failed"
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
index 5ab0413cdcad..26dcdca13dd8 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
@@ -300,12 +300,18 @@ fn fixup_v1_deps(
     }
 }
 
-fn map_cache() -> anyhow::Result<HashMap<Url, String>> {
+fn map_cache(content_path_from_arg: &Option<&String>) -> anyhow::Result<HashMap<Url, String>> {
     let mut hashes = HashMap::new();
 
-    let content_path = Path::new(&env::var_os("npmDeps").unwrap()).join("_cacache/index-v5");
+    // Lazily evaluate npmDeps, which may not be present
+    let content_path_string = content_path_from_arg.map_or_else(
+        || env::var_os("npmDeps")
+            .unwrap()
+            .into_string()
+            .expect("env variable npmDeps should be set if it is not provided as an argument (but this is not recommended)"),
+        |a| a.clone());
 
-    for entry in WalkDir::new(content_path) {
+    for entry in WalkDir::new(Path::new(&content_path_string).join("_cacache/index-v5")) {
         let entry = entry?;
 
         if entry.file_type().is_file() {
@@ -375,7 +381,7 @@ fn main() -> anyhow::Result<()> {
 
         return Ok(());
     } else if args[1] == "--map-cache" {
-        let map = map_cache()?;
+        let map = map_cache(&args.get(2))?;
 
         fs::write(
             cache_map_path().expect("CACHE_MAP_PATH environment variable must be set"),
