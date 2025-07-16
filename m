From: "Tyler Hardin" <th020394@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: 1.0.30 -> 1.1.4
Date: Wed, 16 Jul 2025 00:04:12 +0000
Message-ID: <425625.patch.1494a7330917@nixpkgs.nixlore.dev>
In-Reply-To: <425625@nixpkgs.nixlore.dev>
References: <425625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425625/commits/1494a7330917ffbaa18f8a664585016d2b75f446
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index a141ede5fa8c..b88ce887d872 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -27,16 +27,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.0.30";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mhscs7yv3/FmJ/v1W0xcHya82ztrYGVULrtMyq4W4BY=";
+    hash = "sha256-LzQsx7b//C90w2nqDIR0AexRuD58tjiwL/KIzBrF5M4=";
   };
 
-  cargoHash = "sha256-TNmeu0nQHTFnbe7CY5b58ysN6+iMD6yFTktr4gjKNY0=";
+  cargoHash = "sha256-ENuNt6rr039iiUqj9eK5trEdZLvaI0CZr33j7D+X3oA=";
 
   nativeBuildInputs = [
     pkg-config
@@ -76,6 +76,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=providers::factory::tests::test_create_lead_worker_provider"
     "--skip=providers::factory::tests::test_create_regular_provider_without_lead_config"
     "--skip=providers::factory::tests::test_lead_model_env_vars_with_defaults"
+    # need network access
+    "--skip=test_concurrent_access"
+    "--skip=test_model_not_in_openrouter"
+    "--skip=test_pricing_cache_performance"
+    "--skip=test_pricing_refresh"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=providers::gcpauth::tests::test_load_from_metadata_server"
