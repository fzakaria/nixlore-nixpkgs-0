From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] prefetchNpmDeps: add support for npm mirror
Date: Sat, 28 Mar 2026 11:38:33 +0000
Message-ID: <504349.patch.5ab68b338cf7@nixpkgs.nixlore.dev>
In-Reply-To: <504349@nixpkgs.nixlore.dev>
References: <504349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504349/commits/5ab68b338cf73c20fd6734083e36a8ba9a4c86ba
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/prefetch-npm-deps/default.nix        |  5 +++-
 .../node/prefetch-npm-deps/src/main.rs        |  1 -
 .../node/prefetch-npm-deps/src/parse/lock.rs  |  5 +---
 .../node/prefetch-npm-deps/src/util.rs        | 24 +++++++++++++++----
 4 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
index 12c56a58b6ec..a65ffbe654f6 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/prefetch-npm-deps/default.nix
@@ -272,7 +272,10 @@
 
         # NIX_NPM_TOKENS environment variable should be a JSON mapping in the shape of:
         # `{ "registry.example.com": "example-registry-bearer-token", ... }`
-        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+          "NIX_NPM_TOKENS"
+          "NIX_MIRRORS_npm"
+        ];
 
         env = {
           NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
index 2882aee9ec20..9302fcc031b2 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
@@ -639,5 +639,4 @@ mod tests {
 
         Ok(())
     }
-
 }
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/parse/lock.rs b/pkgs/build-support/node/prefetch-npm-deps/src/parse/lock.rs
index efa8a5ce5f25..0e29bd80b53d 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/parse/lock.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/parse/lock.rs
@@ -11,10 +11,7 @@ use std::{
 };
 use url::Url;
 
-fn warn_unresolved_packages(
-    packages_without_resolved: &[(String, Package)],
-    total_count: usize,
-) {
+fn warn_unresolved_packages(packages_without_resolved: &[(String, Package)], total_count: usize) {
     let missing_count = packages_without_resolved.len();
     if missing_count == 0 {
         return;
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
index 6d57c91c184d..b97f4bf21bf8 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
@@ -17,17 +17,33 @@ use std::{
 };
 use url::Url;
 
+const NPM_REGISTRY_HOST: &str = "registry.npmjs.org";
+
+pub fn get_mirror_from_env(host: &str) -> Option<String> {
+    if let Ok(npm_mirrors) = env::var("NIX_NPM_REGISTRY_OVERRIDES")
+        && let Ok(mirrors) = serde_json::from_str::<Map<String, Value>>(&npm_mirrors)
+        && let Some(mirror) = mirrors.get(host)
+    {
+        Some(mirror.to_string())
+    } else if host == NPM_REGISTRY_HOST
+        && let Ok(mirror) = env::var("NIX_MIRRORS_npm")
+    {
+        Some(mirror)
+    } else {
+        None
+    }
+}
+
 pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
     let url_ = url.clone();
     let mut url = url.clone();
     // Respect NIX_NPM_REGISTRY_OVERRIDES environment variable, which should be a JSON mapping in the shape of:
     // `{ "registry.example.com": "my-registry.local", ... }`
+    // Alternatively, respect NIX_MIRRORS_npm for registry.npmjs.org specifically
     if let Some(host) = url.host_str()
-        && let Ok(npm_mirrors) = env::var("NIX_NPM_REGISTRY_OVERRIDES")
-        && let Ok(mirrors) = serde_json::from_str::<Map<String, Value>>(&npm_mirrors)
-        && let Some(mirror) = mirrors.get(host).and_then(serde_json::Value::as_str)
+        && let Some(mirror) = get_mirror_from_env(host)
     {
-        let mirror_url = Url::parse(mirror)?;
+        let mirror_url = Url::parse(&mirror)?;
         url.set_path(&(mirror_url.path().to_owned() + url.path()));
         url.set_host(Some(mirror_url.host_str().unwrap_or_else(|| {
             panic!("Mirror URL without host part: {mirror_url}")
