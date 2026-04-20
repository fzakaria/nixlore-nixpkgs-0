From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] goose-cli: 1.46.0 -> 1.47.0
Date: Mon, 20 Apr 2026 13:15:24 +0000
Message-ID: <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735/commits/b995a29258e037162200be24b026e01aac7a2f56
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix     | 8 +++++---
 pkgs/by-name/go/goose-desktop/package.nix | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 56fc0e579f67..917e5a8ebc07 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -36,16 +36,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.46.0";
+  version = "1.47.0";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SRBz4vv5w0gFyWL5rN2Ml9z0h2EIR9/c8t72my/NcdU=";
+    hash = "sha256-+sowkBtUbpBPAgi1Tn1WSgIac2yzCWsXcsh96Pp5VSY=";
   };
 
-  cargoHash = "sha256-gxXF+EAEhEHsk/AkMqZiy8y3+EDALnFgbrzIIPZNQzw=";
+  cargoHash = "sha256-rJnhi14eKkYBK1rmQsRTb3lS2ChklOZ8mOA/H1iclh0=";
 
   cargoBuildFlags = [
     "--bin"
@@ -148,6 +148,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=recipes::recipe::tests::load_recipe::test_load_recipe_success"
     "--skip=test_session_id_matches_across_calls"
     "--skip=test_session_id_propagation_to_llm"
+    # keychain-backed dictation secret test panics on empty swap_remove
+    "--skip=test_custom_dictation_secret_save_delete"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index d3a4389ca12a..d43dad10bd1d 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-FWHMaUyzK3tgJ/jlaxgdIPj+DGwUmi1hQ7MCK3lrYDo=";
+    hash = "sha256-suVaAsK8bzsb2nNbvlhb/lMjs3Q2fiKRo3TSpome6tI=";
   };
 
   strictDeps = true;
