From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-npm-deps: fix registry mirror URL joining
Date: Tue, 03 Nov 2026 12:21:59 +0000
Message-ID: <582663.patch.1e5c495ce982@nixpkgs.nixlore.dev>
In-Reply-To: <582663@nixpkgs.nixlore.dev>
References: <582663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582663/commits/1e5c495ce9829a446a3ef08cd4459351f5e8b202
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A mirror on a bare host has the path `/`, so the request path was appended
as `//<pkg>`; registries such as https://registry.npmmirror.com answer that
with 404. The mirror's scheme and port were ignored as well, since only the
host was replaced.

Build the rewritten URL from the mirror URL, join paths with exactly one
slash, and preserve the request path, query and fragment.

Assisted-by: Claude Code (deepseek-flash)
---
 .../node/prefetch-npm-deps/src/util.rs        | 90 +++++++++++++++++--
 1 file changed, 82 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
index 6d57c91c184d..f398908eb04e 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
@@ -1,4 +1,4 @@
-use anyhow::bail;
+use anyhow::{Context, bail};
 use backoff::{ExponentialBackoff, retry};
 use data_encoding::BASE64;
 use digest::Digest;
@@ -17,21 +17,35 @@ use std::{
 };
 use url::Url;
 
+/// Rewrite a registry URL to use an `NIX_NPM_REGISTRY_OVERRIDES` mirror.
+fn apply_registry_mirror(url: &Url, mirror: &str) -> anyhow::Result<Url> {
+    let mut mirrored =
+        Url::parse(mirror).with_context(|| format!("invalid registry mirror `{mirror}`"))?;
+    if mirrored.host_str().is_none() {
+        bail!("registry mirror `{mirror}` has no host");
+    }
+
+    // Bare-host mirrors have path `/`; trim trailing slashes before joining.
+    let mut path = mirrored.path().trim_end_matches('/').to_owned();
+    path.push_str(url.path());
+    mirrored.set_path(&path);
+    mirrored.set_query(url.query());
+    mirrored.set_fragment(url.fragment());
+
+    Ok(mirrored)
+}
+
 pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
     let url_ = url.clone();
     let mut url = url.clone();
-    // Respect NIX_NPM_REGISTRY_OVERRIDES environment variable, which should be a JSON mapping in the shape of:
-    // `{ "registry.example.com": "my-registry.local", ... }`
+    // NIX_NPM_REGISTRY_OVERRIDES maps registry hosts to mirror URL prefixes, e.g.
+    // `{"registry.npmjs.org": "https://mirror.example.com/npm"}`.
     if let Some(host) = url.host_str()
         && let Ok(npm_mirrors) = env::var("NIX_NPM_REGISTRY_OVERRIDES")
         && let Ok(mirrors) = serde_json::from_str::<Map<String, Value>>(&npm_mirrors)
         && let Some(mirror) = mirrors.get(host).and_then(serde_json::Value::as_str)
     {
-        let mirror_url = Url::parse(mirror)?;
-        url.set_path(&(mirror_url.path().to_owned() + url.path()));
-        url.set_host(Some(mirror_url.host_str().unwrap_or_else(|| {
-            panic!("Mirror URL without host part: {mirror_url}")
-        })))?;
+        url = apply_registry_mirror(&url, mirror)?;
         eprintln!("Replaced URL {url_} with {url}");
     }
 
@@ -112,3 +126,63 @@ pub fn make_sri_hash(path: &Path) -> Result<String, NarError> {
 
     Ok(format!("sha256-{}", BASE64.encode(&hasher.finalize())))
 }
+
+#[cfg(test)]
+mod tests {
+    use super::apply_registry_mirror;
+    use url::Url;
+
+    fn rewrite(url: &str, mirror: &str) -> String {
+        apply_registry_mirror(&Url::parse(url).unwrap(), mirror)
+            .unwrap()
+            .to_string()
+    }
+
+    const TARBALL: &str = "https://registry.npmjs.org/esbuild/-/esbuild-0.28.2.tgz";
+
+    #[test]
+    fn bare_host_mirror_keeps_one_slash() {
+        assert_eq!(
+            rewrite(TARBALL, "https://registry.npmmirror.com"),
+            "https://registry.npmmirror.com/esbuild/-/esbuild-0.28.2.tgz"
+        );
+    }
+
+    #[test]
+    fn mirror_path_prefix_is_joined_with_one_slash() {
+        assert_eq!(
+            rewrite(TARBALL, "https://mirror.example/npm//"),
+            "https://mirror.example/npm/esbuild/-/esbuild-0.28.2.tgz"
+        );
+    }
+
+    #[test]
+    fn mirror_scheme_host_and_port_are_used() {
+        assert_eq!(
+            rewrite(TARBALL, "http://[::1]:4873"),
+            "http://[::1]:4873/esbuild/-/esbuild-0.28.2.tgz"
+        );
+    }
+
+    #[test]
+    fn request_path_query_and_fragment_are_preserved() {
+        assert_eq!(
+            rewrite(
+                "https://registry.npmjs.org/@scope%2fpkg/-/pkg-1.0.0.tgz?write=true#integrity",
+                "https://registry.npmmirror.com/"
+            ),
+            "https://registry.npmmirror.com/@scope%2fpkg/-/pkg-1.0.0.tgz?write=true#integrity"
+        );
+    }
+
+    #[test]
+    fn invalid_mirrors_are_rejected() {
+        let url = Url::parse(TARBALL).unwrap();
+        for mirror in ["not a url", "file:///tmp/npm"] {
+            assert!(
+                apply_registry_mirror(&url, mirror).is_err(),
+                "mirror should have been rejected: {mirror}"
+            );
+        }
+    }
+}
