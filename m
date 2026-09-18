From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.0 -> 1.0.1-preview.12
Date: Fri, 18 Sep 2026 13:12:35 +0000
Message-ID: <564589.patch.0b1e0098fc87@nixpkgs.nixlore.dev>
In-Reply-To: <564589@nixpkgs.nixlore.dev>
References: <564589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564589/commits/0b1e0098fc876f6b4bd9b08c69479620cc6b3aa4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rustfs/rustfs/compare/1.0.0...1.0.1-preview.12

Changelog: https://github.com/rustfs/rustfs/releases/tag/1.0.1-preview.12
---
 pkgs/by-name/ru/rustfs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 699bb3b8e3a1..6bbd90d183df 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -19,7 +19,7 @@ let
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.28";
+    version = "0.1.33";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -27,7 +27,7 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-hrA1BQ4tfLS65oKSBXrEjRv2cr3rkLv6W7FRlXANcHQ=";
+      hash = "sha256-aRLSQWGQZoMJP2wHkhQaIfTjl61EAMHDuwOhADGZujo=";
     };
 
     pnpmDeps = fetchPnpmDeps {
@@ -56,14 +56,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.0";
+  version = "1.0.1-preview.12";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-8+kzzbM5jv0C9cNoqmOP4do8v1tiYn5sxBJyLxPsaNE=";
+    hash = "sha256-K++XmPjY/kgDXgtM7UxieP17YoIRqWJBiWqMa79TyQE=";
   };
 
   postPatch = ''
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-cjx2bbs1ny2S6stNbA2W/Bceb2Not2PHS66wbAvjqzs=";
+  cargoHash = "sha256-58a+c1pSaOP0NCxcd1RNcCRZBzkb7igWXhPMgbdfKm0=";
 
   nativeBuildInputs = [
     protobuf
