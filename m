From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchNpmDeps: add an npmRegistryOverrides argument
Date: Tue, 30 Sep 2025 11:24:16 +0000
Message-ID: <447451.patch.ac3eccd29684@nixpkgs.nixlore.dev>
In-Reply-To: <447451@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451/commits/ac3eccd29684d6332025dc6b3683c338ed44df45
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an `npmRegistryOverrides` argument & variable to fetchNpmDeps
& prefetch-npm-deps. This is similar in usage to `url.<url>.insteadOf`
in `.gitconfig`, allowing one to redirect requests to a registry to
another URL.
---
 .../node/fetch-npm-deps/default.nix           | 26 +++++++++++++++++++
 .../node/fetch-npm-deps/src/util.rs           | 16 ++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index cac50cb7401a..3e89a1a3b29d 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -68,6 +68,7 @@
             hash,
             forceGitDeps ? false,
             forceEmptyCache ? false,
+            npmRegistryOverrides ? { },
           }:
           testers.invalidateFetcherByDrvHash fetchNpmDeps {
             inherit
@@ -75,6 +76,7 @@
               hash
               forceGitDeps
               forceEmptyCache
+              npmRegistryOverrides
               ;
 
             src = makeTestSrc { inherit name src; };
@@ -175,6 +177,23 @@
 
           hash = "sha256-FhxlJ0HdJMPiWe7+n1HaGLWOr/2HJEPwiS65uqXZM8Y=";
         };
+
+        # Test that npmRegistryOverrides work
+        npmRegistryOverrides = makeTest {
+          name = "npm-registry-overrides";
+
+          src = fetchurl {
+            url = "https://cyberchaos.dev/yuka/trainsearch/-/raw/e3cba6427e8ecfd843d0f697251ddaf5e53c2327/package-lock.json";
+            postFetch = "sed -i 's/registry.npmjs.org/broken.link/' $out";
+            hash = "sha256-Qo24ei1d9Ql4zCLjQJ04zVgS4qhBUpew9NZrhrsBds4=";
+          };
+
+          npmRegistryOverrides = builtins.toJSON {
+            "broken.link" = "https://registry.npmjs.org";
+          };
+
+          hash = "sha256-QGObVDd9qVtf/U78+ayP6RHVWsU+HXhg70BFblQ1PZs=";
+        };
       };
 
     meta = with lib; {
@@ -192,6 +211,9 @@
       forceGitDeps ? false,
       forceEmptyCache ? false,
       nativeBuildInputs ? [ ],
+      # A string with a JSON attrset specifying registry mirrors, for example
+      #   {"registry.example.org": "my-mirror.local/registry.example.org"}
+      npmRegistryOverrides ? null,
       ...
     }@args:
     let
@@ -208,6 +230,9 @@
 
       forceGitDeps_ = lib.optionalAttrs forceGitDeps { FORCE_GIT_DEPS = true; };
       forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
+      npmRegistryOverrides_ = lib.optionalAttrs (!isNull npmRegistryOverrides) {
+        NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverrides;
+      };
     in
     stdenvNoCC.mkDerivation (
       args
@@ -261,5 +286,6 @@
       // hash_
       // forceGitDeps_
       // forceEmptyCache_
+      // npmRegistryOverrides_
     );
 }
diff --git a/pkgs/build-support/node/fetch-npm-deps/src/util.rs b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
index 36e2333a3e1a..835f77a2f52c 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/util.rs
@@ -18,6 +18,22 @@ use std::{
 use url::Url;
 
 pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
+    let url_ = url.clone();
+    let mut url = url.clone();
+    // Respect NIX_NPM_REGISTRY_OVERRIDES environment variable, which should be a JSON mapping in the shape of:
+    // `{ "registry.example.com": "my-registry.local", ... }`
+    if let Some(host) = url.host_str() {
+        if let Ok(npm_mirrors) = env::var("NIX_NPM_REGISTRY_OVERRIDES") {
+            if let Ok(mirrors) = serde_json::from_str::<Map<String, Value>>(&npm_mirrors) {
+                if let Some(mirror) = mirrors.get(host).and_then(serde_json::Value::as_str) {
+                    let mirror_url = Url::parse(mirror)?;
+                    url.set_path(&(mirror_url.path().to_owned() + url.path()));
+                    url.set_host(Some(mirror_url.host_str().expect(format!("Mirror URL without host part: {mirror_url}").as_str())))?;
+                    eprintln!("Replaced URL {url_} with {url}");
+                }
+            }
+        }
+    }
     let mut request = Request::get(url.as_str()).redirect_policy(RedirectPolicy::Limit(10));
 
     // Respect SSL_CERT_FILE if environment variable exists
