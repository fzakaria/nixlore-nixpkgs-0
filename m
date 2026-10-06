From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numr: 0.6.0 -> 0.8.0
Date: Tue, 06 Oct 2026 02:19:31 +0000
Message-ID: <570713.patch.46deabdb868a@nixpkgs.nixlore.dev>
In-Reply-To: <570713@nixpkgs.nixlore.dev>
References: <570713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570713/commits/46deabdb868ae718698678292d9a063c62152007
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed not needed `buildInputs` and `nativeBuildInputs`
Added `checkFlags` to skip tests that require network access
Added `meta.badPlaforms` for `aarch64-darwin`; fails for nixpkgs-review
---
 pkgs/by-name/nu/numr/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index 76b65dcc1b1f..ec39c8f92b48 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -1,37 +1,32 @@
 {
-  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
-  pkg-config,
-  openssl,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "numr";
-  version = "0.6.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "nasedkinpv";
     repo = "numr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GmG6iGcN0Y+0YgUmV+sAtdnusNpuVKLUrzKklmz+dvs=";
+    hash = "sha256-0xBGWArMnn1H9DaVW0QYA6bT3U1/yIHqSeBm4kRu9HY=";
   };
 
-  cargoHash = "sha256-SbgCF+m4dR2zPPJrVFxRLOOAyyjOSubXsYvzOa5tTyg=";
+  cargoHash = "sha256-jZzJG2/xEaisi4lXvVwSIcKwdraYi7FhL3AxdnagFb4=";
 
-  nativeBuildInputs = [
-    pkg-config
+  checkFlags = [
+    # Skip tests that require network access
+    "--skip=fetch::tests::test_build_crypto_prices_request_adds_query_params"
+    "--skip=fetch::tests::test_build_crypto_prices_request_skips_api_key_for_non_coingecko_url"
+    "--skip=fetch::tests::test_build_crypto_prices_request_uses_demo_api_key_header"
+    "--skip=fetch::tests::test_build_crypto_prices_request_uses_pro_api_key_header"
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    openssl
-  ];
-
-  env.OPENSSL_NO_VENDOR = true;
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
@@ -45,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
+    badPlatforms = [ "aarch64-darwin" ];
     mainProgram = "numr";
   };
 })
