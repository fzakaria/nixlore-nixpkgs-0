From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diesel-cli: modernize
Date: Fri, 04 Dec 2026 18:07:35 +0000
Message-ID: <597595.patch.45acfa89f446@nixpkgs.nixlore.dev>
In-Reply-To: <597595@nixpkgs.nixlore.dev>
References: <597595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597595/commits/45acfa89f44630f10a0625c960a6864df9734006
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/di/diesel-cli/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index be2ab21c668f..039ff3dad31a 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -1,10 +1,8 @@
 {
   lib,
   stdenv,
-  diesel-cli,
   fetchCrate,
   installShellFiles,
-  libiconv,
   libmysqlclient,
   libpq,
   nix-update-script,
@@ -12,7 +10,7 @@
   pkg-config,
   rustPlatform,
   sqlite,
-  testers,
+  versionCheckHook,
   zlib,
   sqliteSupport ? true,
   postgresqlSupport ? true,
@@ -25,12 +23,14 @@ assert lib.assertMsg (lib.elem true [
   sqliteSupport
 ]) "support for at least one database must be enabled";
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diesel-cli";
   version = "2.3.14";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
-    inherit version;
+    inherit (finalAttrs) version;
     crateName = "diesel_cli";
     hash = "sha256-kf1vVtcgDnO5jK3kpEcfaokBfeWxrHd8vKPMkVY5MHs=";
   };
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=infer_schema_internals::pg::test::get_table_data_loads_column_information"
     "--skip=infer_schema_internals::pg::test::gets_table_comment"
   ];
-  cargoCheckFeatures = buildFeatures;
+  cargoCheckFeatures = finalAttrs.buildFeatures;
 
   # Tests currently fail due to *many* duplicate definition errors
   doCheck = false;
@@ -89,15 +89,15 @@ rustPlatform.buildRustPackage rec {
   # DSO missing from command line" errors for libz and libssl.
   env.NIX_LDFLAGS = lib.optionalString mysqlSupport "-lz -lssl -lcrypto";
 
-  passthru = {
-    tests.version = testers.testVersion { package = diesel-cli; };
-    updateScript = nix-update-script { };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Database tool for working with Rust projects that use Diesel";
     homepage = "https://diesel.rs";
-    changelog = "https://github.com/diesel-rs/diesel/releases/tag/v${version}";
+    changelog = "https://github.com/diesel-rs/diesel/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
       asl20
@@ -105,4 +105,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "diesel";
   };
-}
+})
