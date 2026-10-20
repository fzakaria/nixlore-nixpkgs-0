From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushell: use the system CA store for `version check`
Date: Tue, 20 Oct 2026 19:16:19 +0000
Message-ID: <576512.patch.12b92890b34d@nixpkgs.nixlore.dev>
In-Reply-To: <576512@nixpkgs.nixlore.dev>
References: <576512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576512/commits/12b92890b34d8e10b82f63ea3576a07400b5afc1
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`http get` and the other network commands use rustls-platform-verifier,
which reads the system store (SSL_CERT_FILE, /etc/ssl/certs).
`version check` uses update-informer with a default ureq agent.
That agent uses the compiled-in webpki-roots list.
Give update-informer an HTTP client that uses nushell's own TLS config.
Then a cacert update applies to all TLS requests in nu.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/nu/nushell/package.nix           |  5 ++
 .../nushell/version-check-system-roots.patch  | 55 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/version-check-system-roots.patch

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 4888e6b9c1c8..b7574d9f3865 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -34,6 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-b62ICCP7Li88obcju4xBNVw7D+6TtRURrOUvzqcjHis=";
   };
 
+  patches = [
+    # `version check` used ureq's default webpki-roots store instead of the system store.
+    ./version-check-system-roots.patch
+  ];
+
   cargoHash = "sha256-+81FRwTlR5NSJuoaH7KCK6Qy1DiU5/JKNqfaAhZmMes=";
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/nu/nushell/version-check-system-roots.patch b/pkgs/by-name/nu/nushell/version-check-system-roots.patch
new file mode 100644
index 000000000000..e8d73c90deda
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/version-check-system-roots.patch
@@ -0,0 +1,55 @@
+--- a/crates/nu-command/src/network/version_check.rs
++++ b/crates/nu-command/src/network/version_check.rs
+@@ -2,10 +2,31 @@
+ use serde::Deserialize;
+ use update_informer::{
+     Check, Package, Registry, Result as UpdateResult,
+-    http_client::{GenericHttpClient, HttpClient},
++    http_client::{GenericHttpClient, HeaderMap, HttpClient},
+     registry,
+ };
+ 
++struct NuHttpClient;
++
++impl HttpClient for NuHttpClient {
++    fn get<T: serde::de::DeserializeOwned>(
++        url: &str,
++        timeout: std::time::Duration,
++        headers: HeaderMap,
++    ) -> UpdateResult<T> {
++        let config = ureq::Agent::config_builder()
++            .timeout_global(Some(timeout))
++            .tls_config(super::tls::tls_config(false)?)
++            .build();
++        let agent: ureq::Agent = config.into();
++        let mut req = agent.get(url);
++        for (header, value) in headers {
++            req = req.header(header, value);
++        }
++        Ok(req.call()?.body_mut().read_json()?)
++    }
++}
++
+ #[derive(Clone)]
+ pub struct VersionCheck;
+ 
+@@ -97,7 +118,8 @@
+         // Since this is run on demand, there isn't really a need to cache the check.
+         let informer =
+             update_informer::new(NuShellNightly, nightly_pkg_name, current_version.clone())
+-                .interval(std::time::Duration::ZERO);
++                .interval(std::time::Duration::ZERO)
++                .http_client(NuHttpClient);
+ 
+         if let Ok(Some(new_version)) = informer.check_version() {
+             rec.push("current", Value::test_bool(false));
+@@ -117,7 +139,8 @@
+         // is why we set the interval to std::time::Duration::ZERO.
+         let informer =
+             update_informer::new(registry::GitHub, normal_pkg_name, current_version.clone())
+-                .interval(std::time::Duration::ZERO);
++                .interval(std::time::Duration::ZERO)
++                .http_client(NuHttpClient);
+ 
+         if let Ok(Some(new_version)) = informer.check_version() {
+             rec.push("current", Value::test_bool(false));
