From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: use system `sqlite`
Date: Thu, 08 Oct 2026 06:35:59 +0000
Message-ID: <571622.patch.b46deac0d94d@nixpkgs.nixlore.dev>
In-Reply-To: <571622@nixpkgs.nixlore.dev>
References: <571622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571622/commits/b46deac0d94ddef2fd9b8e1dc19a5bffc372a875
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index e995d80424b6..85d8fd363e23 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -1,13 +1,14 @@
 {
   cacert,
   fetchFromGitHub,
+  sqlite,
+  openssl,
   lib,
   nix-update-script,
   nixosTests,
   rustPlatform,
   versionCheckHook,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hickory-dns";
   version = "0.26.3";
@@ -32,6 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "tls-ring"
   ];
 
+  buildInputs = [ sqlite ];
+
   # skip tests that need network or public resolvers
   checkFlags = [
     "--skip=client::tests::async_client"
@@ -68,12 +71,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
 
@@ -81,6 +96,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace crates/resolver/src/lib.rs --replace-fail '//! ```rust' '//! ```rust,no_run'
   '';
 
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
+
   passthru = {
     tests = {
       inherit (nixosTests) hickory-dns;
