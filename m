From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetch-yarn-deps: Rust 2024 edition
Date: Wed, 07 Jan 2026 18:35:22 +0000
Message-ID: <477829.patch.1072d0bb3566@nixpkgs.nixlore.dev>
In-Reply-To: <477829@nixpkgs.nixlore.dev>
References: <477829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477829/commits/1072d0bb3566832396262469dc1eec60fc6e474a
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying from https://github.com/NixOS/nixpkgs/pull/467166
---
 .../node/fetch-yarn-deps/Cargo.toml           |  9 +++-
 .../node/fetch-yarn-deps/src/main.rs          | 20 ++++-----
 .../node/fetch-yarn-deps/src/parse/lock.rs    |  8 ++--
 .../node/fetch-yarn-deps/src/parse/mod.rs     | 27 ++++++------
 .../node/fetch-yarn-deps/src/util.rs          | 42 +++++++++----------
 5 files changed, 56 insertions(+), 50 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/Cargo.toml b/pkgs/build-support/node/fetch-yarn-deps/Cargo.toml
index f0a207158fa8..76eeea85f987 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/Cargo.toml
+++ b/pkgs/build-support/node/fetch-yarn-deps/Cargo.toml
@@ -1,7 +1,7 @@
 [package]
 name = "prefetch-yarn-deps"
 version = "0.1.0"
-edition = "2021"
+edition = "2024"
 
 # See more keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html
 
@@ -11,7 +11,7 @@ backoff = "0.4.0"
 data-encoding = "2.5.0"
 digest = "0.10.7"
 env_logger = "0.11.3"
-isahc = { version = "1.7.2", default_features = false }
+isahc = { version = "1.7.2", default-features = false }
 log = "0.4.21"
 nix-nar = "0.3.0"
 rayon = "1.10.0"
@@ -20,3 +20,8 @@ yarn-lock-parser = "0.12.0"
 sha2 = "0.10.8"
 tempfile = "3.10.1"
 url = { version = "2.5.0" }
+
+[profile.release]
+codegen-units = 1
+lto = true
+opt-level = 3
diff --git a/pkgs/build-support/node/fetch-yarn-deps/src/main.rs b/pkgs/build-support/node/fetch-yarn-deps/src/main.rs
index 2a2200f24ae5..b15b7e39c44b 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/src/main.rs
+++ b/pkgs/build-support/node/fetch-yarn-deps/src/main.rs
@@ -21,16 +21,16 @@ fn main() -> anyhow::Result<()> {
         process::exit(1);
     }
 
-    if let Ok(jobs) = env::var("NIX_BUILD_CORES") {
-        if !jobs.is_empty() {
-            rayon::ThreadPoolBuilder::new()
-                .num_threads(
-                    jobs.parse()
-                        .expect("NIX_BUILD_CORES must be a whole number"),
-                )
-                .build_global()
-                .unwrap();
-        }
+    if let Ok(jobs) = env::var("NIX_BUILD_CORES")
+        && !jobs.is_empty()
+    {
+        rayon::ThreadPoolBuilder::new()
+            .num_threads(
+                jobs.parse()
+                    .expect("NIX_BUILD_CORES must be a whole number"),
+            )
+            .build_global()
+            .unwrap();
     }
 
     let lock_content = fs::read_to_string(&args[1])?;
diff --git a/pkgs/build-support/node/fetch-yarn-deps/src/parse/lock.rs b/pkgs/build-support/node/fetch-yarn-deps/src/parse/lock.rs
index 067d1f78abac..c394749cb349 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/src/parse/lock.rs
+++ b/pkgs/build-support/node/fetch-yarn-deps/src/parse/lock.rs
@@ -2,7 +2,7 @@ use anyhow::{anyhow, bail};
 use rayon::slice::ParallelSliceMut;
 use std::{cmp::Ordering, collections::HashSet, fmt, string::String};
 use url::Url;
-use yarn_lock_parser::{parse_str, Lockfile};
+use yarn_lock_parser::{Lockfile, parse_str};
 
 pub(super) fn packages(content: &str) -> anyhow::Result<Vec<Package>> {
     let lockfile: Lockfile = parse_str(&content)?;
@@ -21,7 +21,7 @@ pub(super) fn packages(content: &str) -> anyhow::Result<Vec<Package>> {
                         _ => p.integrity,
                     };
                     match HashCollection::from_str(h) {
-                        Ok(Collection) => Some(Collection),
+                        Ok(collection) => Some(collection),
                         Err(_) => None
                     }
                 },
@@ -125,7 +125,7 @@ impl Hash {
             .ok_or_else(|| anyhow!("expected SRI hash, got {:?}", s.as_ref()))?
             .0;
 
-        if ALGOS.iter().any(|&a| algo == a) {
+        if ALGOS.contains(&algo) {
             Ok(Hash(s.as_ref().to_string()))
         } else {
             Err(anyhow!("unknown hash algorithm {algo:?}"))
@@ -164,7 +164,7 @@ impl Ord for Hash {
 
 #[cfg(test)]
 mod tests {
-    use super::{packages, Hash, HashCollection, Package, UrlOrString};
+    use super::{Hash, HashCollection, UrlOrString, packages};
     use std::{cmp::Ordering, collections::HashSet};
     use url::Url;
 
diff --git a/pkgs/build-support/node/fetch-yarn-deps/src/parse/mod.rs b/pkgs/build-support/node/fetch-yarn-deps/src/parse/mod.rs
index 311a2bac1484..76c58394fb6d 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/src/parse/mod.rs
+++ b/pkgs/build-support/node/fetch-yarn-deps/src/parse/mod.rs
@@ -1,4 +1,4 @@
-use anyhow::{anyhow, bail, Context};
+use anyhow::{Context, anyhow, bail};
 use lock::UrlOrString;
 use log::debug;
 use rayon::prelude::*;
@@ -7,7 +7,7 @@ use std::{
     io::Write,
     process::{Command, Stdio},
 };
-use tempfile::{tempdir, TempDir};
+use tempfile::{TempDir, tempdir};
 use url::Url;
 
 use crate::util;
@@ -28,7 +28,9 @@ pub fn lockfile(content: &str, force_empty_cache: bool) -> anyhow::Result<Vec<Pa
         .collect::<anyhow::Result<Vec<_>>>()?;
 
     if packages.is_empty() && !force_empty_cache {
-        bail!("No cacheable dependencies were found. Please inspect the upstream `package-lock.json` file and ensure that remote dependencies have `resolved` URLs and `integrity` hashes. If the lockfile is missing this data, attempt to get upstream to fix it via a tool like <https://github.com/jeslie0/npm-lockfile-fix>. If generating an empty cache is intentional and you would like to do it anyways, set `forceEmptyCache = true`.");
+        bail!(
+            "No cacheable dependencies were found. Please inspect the upstream `yarn.lock` file and ensure that remote dependencies have `resolved` URLs and `integrity` hashes. If the lockfile is missing this data, attempt to get upstream to fix it. If generating an empty cache is intentional and you would like to do it anyways, set `forceEmptyCache = true`."
+        );
     }
 
     Ok(packages)
@@ -57,7 +59,7 @@ impl Package {
             UrlOrString::Url(u) => u,
             UrlOrString::String(_) => panic!("at this point, all packages should have URLs"),
         };
-        let mut filename: String = "".to_string();
+        let filename;
 
         let specifics = match get_hosted_git_url(&resolved)? {
             Some(hosted) => {
@@ -163,10 +165,7 @@ impl Package {
                     "-C",
                 ])
                 .arg(workdir.path().join("package"))
-                .args([
-                    "-c",
-                    ".",
-                ])
+                .args(["-c", "."])
                 .output()?
                 .stdout),
         }
@@ -288,7 +287,9 @@ fn get_hosted_git_url(url: &Url) -> anyhow::Result<Option<Url>> {
 
         match get_url() {
             Some(u) => Ok(Some(u)),
-            None => Err(anyhow!("This lockfile either contains a Git dependency with an unsupported host, or a malformed URL in the lockfile: {url}"))
+            None => Err(anyhow!(
+                "This lockfile either contains a Git dependency with an unsupported host, or a malformed URL in the lockfile: {url}"
+            )),
         }
     } else {
         Ok(None)
@@ -305,15 +306,17 @@ mod tests {
         for (input, expected) in [
             (
                 "git+ssh://git@github.com/castlabs/electron-releases.git#fc5f78d046e8d7cdeb66345a2633c383ab41f525",
-                Some("https://codeload.github.com/castlabs/electron-releases/tar.gz/fc5f78d046e8d7cdeb66345a2633c383ab41f525"),
+                Some(
+                    "https://codeload.github.com/castlabs/electron-releases/tar.gz/fc5f78d046e8d7cdeb66345a2633c383ab41f525",
+                ),
             ),
             (
                 "git+ssh://bitbucket.org/foo/bar#branch",
-                Some("https://bitbucket.org/foo/bar/get/branch.tar.gz")
+                Some("https://bitbucket.org/foo/bar/get/branch.tar.gz"),
             ),
             (
                 "git+ssh://git.sr.ht/~foo/bar#branch",
-                Some("https://git.sr.ht/~foo/bar/archive/branch.tar.gz")
+                Some("https://git.sr.ht/~foo/bar/archive/branch.tar.gz"),
             ),
         ] {
             assert_eq!(
diff --git a/pkgs/build-support/node/fetch-yarn-deps/src/util.rs b/pkgs/build-support/node/fetch-yarn-deps/src/util.rs
index 835f77a2f52c..2896d5628a55 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/src/util.rs
+++ b/pkgs/build-support/node/fetch-yarn-deps/src/util.rs
@@ -1,10 +1,10 @@
 use anyhow::bail;
-use backoff::{retry, ExponentialBackoff};
+use backoff::{ExponentialBackoff, retry};
 use data_encoding::BASE64;
 use digest::Digest;
 use isahc::{
-    config::{CaCertificate, Configurable, RedirectPolicy, SslOption},
     Body, Request, RequestExt,
+    config::{CaCertificate, Configurable, RedirectPolicy, SslOption},
 };
 use log::info;
 use nix_nar::{Encoder, NarError};
@@ -22,17 +22,17 @@ pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
     let mut url = url.clone();
     // Respect NIX_NPM_REGISTRY_OVERRIDES environment variable, which should be a JSON mapping in the shape of:
     // `{ "registry.example.com": "my-registry.local", ... }`
-    if let Some(host) = url.host_str() {
-        if let Ok(npm_mirrors) = env::var("NIX_NPM_REGISTRY_OVERRIDES") {
-            if let Ok(mirrors) = serde_json::from_str::<Map<String, Value>>(&npm_mirrors) {
-                if let Some(mirror) = mirrors.get(host).and_then(serde_json::Value::as_str) {
-                    let mirror_url = Url::parse(mirror)?;
-                    url.set_path(&(mirror_url.path().to_owned() + url.path()));
-                    url.set_host(Some(mirror_url.host_str().expect(format!("Mirror URL without host part: {mirror_url}").as_str())))?;
-                    eprintln!("Replaced URL {url_} with {url}");
-                }
-            }
-        }
+    if let Some(host) = url.host_str()
+        && let Ok(npm_mirrors) = env::var("NIX_NPM_REGISTRY_OVERRIDES")
+        && let Ok(mirrors) = serde_json::from_str::<Map<String, Value>>(&npm_mirrors)
+        && let Some(mirror) = mirrors.get(host).and_then(serde_json::Value::as_str)
+    {
+        let mirror_url = Url::parse(mirror)?;
+        url.set_path(&(mirror_url.path().to_owned() + url.path()));
+        url.set_host(Some(mirror_url.host_str().unwrap_or_else(|| {
+            panic!("Mirror URL without host part: {mirror_url}")
+        })))?;
+        eprintln!("Replaced URL {url_} with {url}");
     }
     let mut request = Request::get(url.as_str()).redirect_policy(RedirectPolicy::Limit(10));
 
@@ -51,15 +51,13 @@ pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
 
     // Respect NIX_NPM_TOKENS environment variable, which should be a JSON mapping in the shape of:
     // `{ "registry.example.com": "example-registry-bearer-token", ... }`
-    if let Some(host) = url.host_str() {
-        if let Ok(npm_tokens) = env::var("NIX_NPM_TOKENS") {
-            if let Ok(tokens) = serde_json::from_str::<Map<String, Value>>(&npm_tokens) {
-                if let Some(token) = tokens.get(host).and_then(serde_json::Value::as_str) {
-                    info!("Found NPM token for {}. Adding authorization header to request.", host);
-                    request = request.header("Authorization", format!("Bearer {token}"));
-                }
-            }
-        }
+    if let Some(host) = url.host_str()
+        && let Ok(npm_tokens) = env::var("NIX_NPM_TOKENS")
+        && let Ok(tokens) = serde_json::from_str::<Map<String, Value>>(&npm_tokens)
+        && let Some(token) = tokens.get(host).and_then(serde_json::Value::as_str)
+    {
+        info!("Found NPM token for {host}. Adding authorization header to request.");
+        request = request.header("Authorization", format!("Bearer {token}"));
     }
 
     let res = request.body(())?.send()?;
