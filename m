From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: 1.0.30 -> 1.4.0
Date: Sun, 17 Aug 2025 07:57:39 +0000
Message-ID: <434402.patch.c8a11011039c@nixpkgs.nixlore.dev>
In-Reply-To: <434402@nixpkgs.nixlore.dev>
References: <434402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434402/commits/c8a11011039c645ab1975c8126c1912cba26da4b
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index a141ede5fa8c..1204a734ff7e 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -27,16 +27,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.0.30";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mhscs7yv3/FmJ/v1W0xcHya82ztrYGVULrtMyq4W4BY=";
+    hash = "sha256-xXQFhGwI5aZfRzJ17WXcpOHnaE1MW2S6uje8qSC3NU4=";
   };
 
-  cargoHash = "sha256-TNmeu0nQHTFnbe7CY5b58ysN6+iMD6yFTktr4gjKNY0=";
+  cargoHash = "sha256-b8u226CSW/85HoVuDYGc0cbCA61ZOsrngenZKMgY4us=";
 
   nativeBuildInputs = [
     pkg-config
@@ -76,6 +76,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=providers::factory::tests::test_create_lead_worker_provider"
     "--skip=providers::factory::tests::test_create_regular_provider_without_lead_config"
     "--skip=providers::factory::tests::test_lead_model_env_vars_with_defaults"
+    # need network access
+    "--skip=test_concurrent_access"
+    "--skip=test_model_not_in_openrouter"
+    "--skip=test_pricing_cache_performance"
+    "--skip=test_pricing_refresh"
+    "--skip=transport::streamable_http::tests::test_handle_outgoing_message_http_error"
+    "--skip=transport::streamable_http::tests::test_handle_outgoing_message_invalid_json"
+    "--skip=transport::streamable_http::tests::test_handle_outgoing_message_notification"
+    "--skip=transport::streamable_http::tests::test_handle_outgoing_message_session_id_handling"
+    "--skip=transport::streamable_http::tests::test_handle_outgoing_message_session_not_found"
+    "--skip=transport::streamable_http::tests::test_handle_outgoing_message_successful_request"
+    "--skip=context_mgmt::auto_compact::tests::test_auto_compact_respects_config"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=providers::gcpauth::tests::test_load_from_metadata_server"
