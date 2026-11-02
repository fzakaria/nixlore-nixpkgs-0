From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/55] hickory-dns: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:49 +0000
Message-ID: <582104.patch.70888fb32826@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/70888fb3282639bcbf345a0e9ad7a1488640a040
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 85d8fd363e23..379a31cd5876 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -71,7 +71,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::readme_example"
   ];
 
-  nativeCheckInputs = [ openssl ];
+  nativeCheckInputs = [
+    openssl
+    cacert
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -89,9 +92,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm -f tests/test-data/{ca.key,ca.pem,cert.key,cert.csr,cert.pem,cert.p12}
     bash scripts/gen_certs.sh
 
-    # integration tests spin up the server which needs a cert bundle
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
-
     # skip some doctests that need network
     substituteInPlace crates/resolver/src/lib.rs --replace-fail '//! ```rust' '//! ```rust,no_run'
   '';
