From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: use system `sqlite`
Date: Fri, 09 Oct 2026 01:44:46 +0000
Message-ID: <571947.patch.22c30621d8b0@nixpkgs.nixlore.dev>
In-Reply-To: <571947@nixpkgs.nixlore.dev>
References: <571947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571947/commits/22c30621d8b0b654c2611bf884b8a7f7b777e076
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b46deac0d94ddef2fd9b8e1dc19a5bffc372a875)
---
 pkgs/by-name/hi/hickory-dns/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index d02160a7d049..14adc0a2e33a 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -1,12 +1,13 @@
 {
   cacert,
   fetchFromGitHub,
+  sqlite,
+  openssl,
   lib,
   nix-update-script,
   rustPlatform,
   versionCheckHook,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hickory-dns";
   version = "0.26.3";
@@ -31,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "tls-ring"
   ];
 
+  buildInputs = [ sqlite ];
+
   # skip tests that need network or public resolvers
   checkFlags = [
     "--skip=client::tests::async_client"
@@ -67,12 +70,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::readme_example"
   ];
 
+  nativeCheckInputs = [ openssl ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
   doInstallCheck = true;
 
   preCheck = ''
+    # bundled test certs expire after Sep 2026
+    substituteInPlace tests/test-data/test_configs/sec/gen-keys.sh \
+      --replace-fail /etc/ssl/openssl.cnf ${openssl}/etc/ssl/openssl.cnf
+    (cd tests/test-data/test_configs/sec && bash gen-keys.sh)
+
+    substituteInPlace scripts/gen_certs.sh \
+      --replace-fail "-out ca.pem -config /tmp/ca.conf" "-out ca.pem -config /tmp/ca.conf -extensions req_ext"
+    rm -f tests/test-data/{ca.key,ca.pem,cert.key,cert.csr,cert.pem,cert.p12}
+    bash scripts/gen_certs.sh
+
     # integration tests spin up the server which needs a cert bundle
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
 
@@ -80,6 +95,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace crates/resolver/src/lib.rs --replace-fail '//! ```rust' '//! ```rust,no_run'
   '';
 
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
