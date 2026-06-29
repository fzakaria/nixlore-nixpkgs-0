From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: 0.16.10 -> 0.16.11
Date: Mon, 29 Jun 2026 22:02:55 +0000
Message-ID: <536819.patch.ad509ed535b8@nixpkgs.nixlore.dev>
In-Reply-To: <536819@nixpkgs.nixlore.dev>
References: <536819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536819/commits/ad509ed535b8d46960ac16e2a25ebda39dd99bc4
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v0.16.10...v0.16.11
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v0.16.11
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 15e972e1f299..311ba8536bb2 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -50,7 +50,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.16.10";
+  version = "0.16.11";
 
   __structuredAttrs = true;
 
@@ -58,10 +58,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zP2FwRX9eaP8xn8WElf/1N4doHnvZ4rKQLYrUDoYwkQ=";
+    hash = "sha256-0A8IjetGV4h4qdpm44eZb0sNQ4abulb2+VUAeYWItT0=";
   };
 
-  cargoHash = "sha256-HVS89Wtjb2nIdyygP8bPRbVhyMRnJlZDfoCQqiMdVe0=";
+  cargoHash = "sha256-OpoQzNNm5JUrnk1tRZL9JUpDQnGH73Lj6SW52gSthl0=";
 
   env = {
     # https://docs.rs/openssl/latest/openssl/#manual
@@ -211,6 +211,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "smtp::management::queue::manage_queue"
       # NOTE: long running test(s), needs live dependencies, likely to fail on systems under high load
       "smtp::inbound::antispam::antispam"
+      # flaky test (darwin): ... panicked at tests/src/smtp/inbound/mod.rs:287:18:
+      # Unexpected event: Refresh
+      # (linux): Invalid address: failed to lookup address information: Temporary failure in name resolution
+      "smtp::outbound::dane::dane_verify"
     ]
     # ... panicked at tests/src/lib.rs:49:13: Errors: [ Build { ... , message: "Invalid address: failed to lookup address information: Temporary failure in name resolution", }, ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -233,9 +237,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "smtp::lookup::utils::strategies"
       "smtp::management::report::manage_reports"
       "smtp::outbound::dane::dane_test"
-      # since 0.16.10
-      "smtp::outbound::dane::dane_downgrade_on_tlsa_servfail"
-      "smtp::outbound::dane::dane_verify"
       "smtp::outbound::extensions::extensions"
       "smtp::outbound::fallback_relay::fallback_relay"
       "smtp::outbound::ip_lookup::ip_lookup_strategy"
@@ -250,6 +251,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "smtp::reporting::tls::report_tls"
       "store::search_tests"
       "store::store_tests"
+      # since 0.16.10
+      "smtp::outbound::dane::dane_downgrade_on_tlsa_servfail"
     ]
   ) (test: "--skip=${test}");
 
