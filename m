From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hickory-dns: enable features and tests
Date: Thu, 16 Apr 2026 16:01:47 +0000
Message-ID: <510644.patch.d3d5e171aaa9@nixpkgs.nixlore.dev>
In-Reply-To: <510644@nixpkgs.nixlore.dev>
References: <510644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510644/commits/d3d5e171aaa958ab32eb34bdb7924f9ca27bb28b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 64 +++++++++++++++++++++----
 1 file changed, 56 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 7bbad4aeb88c..af2aa2003423 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -1,10 +1,9 @@
 {
-  lib,
+  cacert,
   fetchFromGitHub,
-  openssl,
-  pkg-config,
-  rustPlatform,
+  lib,
   nix-update-script,
+  rustPlatform,
   versionCheckHook,
 }:
 
@@ -21,17 +20,66 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-El5NuGevzTpHJP5MVYjyED0UwV7xM9iwv/X7x5Gz/+I=";
 
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
+  buildFeatures = [
+    "blocklist"
+    "dnssec-ring"
+    "h3-ring"
+    "https-ring"
+    "quic-ring"
+    "recursor"
+    "rustls-platform-verifier"
+    "tls-ring"
+  ];
 
-  # tests expect internet connectivity to query real nameservers like 8.8.8.8
-  doCheck = false;
+  # skip tests that need network or public resolvers
+  checkFlags = [
+    "--skip=client::tests::async_client"
+    "--skip=client::tests::readme_example"
+    "--skip=client_future_tests::test_query_https"
+    "--skip=client_future_tests::test_query_tcp_ipv4"
+    "--skip=client_future_tests::test_query_udp_ipv4"
+    "--skip=client_future_tests::test_timeout_query_udp"
+    "--skip=client_tests::test_nsec3_nxdomain"
+    "--skip=client_tests::test_query_udp_edns"
+    "--skip=client_tests::test_secure_query_example_tcp"
+    "--skip=client_tests::test_timeout_query_tcp"
+    "--skip=client_tests::test_timeout_query_udp"
+    "--skip=connection_provider::tests"
+    "--skip=dnssec_client_handle_tests::test_secure_query_example_tcp"
+    "--skip=forwarder::test_lookup"
+    "--skip=h2::tests::test_https_google"
+    "--skip=h2::tests::test_https_google_with_pure_ip_address_server"
+    "--skip=h3::h3_client_stream::tests::test_h3_client_stream_clonable"
+    "--skip=h3::h3_client_stream::tests::test_h3_cloudflare"
+    "--skip=h3::h3_client_stream::tests::test_h3_google"
+    "--skip=h3::h3_client_stream::tests::test_h3_google_with_pure_ip_address_server"
+    "--skip=name_server::tests::test_name_server"
+    "--skip=name_server_pool::tests::test_multi_use_conns"
+    "--skip=named_tests::test_forward"
+    "--skip=resolver::tests::test_domain_search"
+    "--skip=resolver::tests::test_fqdn"
+    "--skip=resolver::tests::test_idna"
+    "--skip=resolver::tests::test_large_ndots"
+    "--skip=resolver::tests::test_lookup_cloudflare"
+    "--skip=resolver::tests::test_lookup_google"
+    "--skip=resolver::tests::test_ndots"
+    "--skip=resolver::tests::test_search_list"
+    "--skip=tests::readme_example"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
   doInstallCheck = true;
 
+  preCheck = ''
+    # integration tests spin up the server which needs a cert bundle
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+    # skip some doctests that need network
+    substituteInPlace crates/resolver/src/lib.rs --replace-fail '//! ```rust' '//! ```rust,no_run'
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
