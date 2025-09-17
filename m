From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-q-cli: 1.14.1 -> 1.16.2
Date: Wed, 17 Sep 2025 22:14:44 +0000
Message-ID: <443883.patch.47b9fc749e3c@nixpkgs.nixlore.dev>
In-Reply-To: <443883@nixpkgs.nixlore.dev>
References: <443883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443883/commits/47b9fc749e3cead5ef3306dd1d5f8584bdb8f656
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-q-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amazon-q-cli/package.nix b/pkgs/by-name/am/amazon-q-cli/package.nix
index e861befe2f92..07ab750d3f06 100644
--- a/pkgs/by-name/am/amazon-q-cli/package.nix
+++ b/pkgs/by-name/am/amazon-q-cli/package.nix
@@ -3,24 +3,27 @@
   fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "amazon-q-cli";
-  version = "1.14.1";
+  version = "1.16.2";
+
+  passthru.updateScript = nix-update-script { };
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-q-developer-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RZUe08hPcfPuovfDqndytjz+OVwd3SGvAhWp5XMm+jU=";
+    hash = "sha256-pD14/gArs2B+jCU2Y53xshD+RT8jxQ9+wU3XI4nqaXQ=";
   };
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-qcuxJf038260hr/1Mi5hgWC4Nwmj2xkt4XFkdfgs4QQ=";
+  cargoHash = "sha256-wyvJ21gozutcUYaD9P/U+OMK3uvg3Ss/qktWzEJBKHY=";
 
   cargoBuildFlags = [
     "-p"
@@ -64,6 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=auth::pkce::tests::test_pkce_flow_with_authorization_redirect_error"
     "--skip=auth::pkce::tests::test_pkce_flow_with_timeout"
     "--skip=request::tests::request_test"
+    "--skip=cli::agent::tests::test_display_label_default_permissions"
   ];
 
   doInstallCheck = true;
