From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] numr: 0.9.0 -> 0.9.3, use system aws-lc
Date: Sat, 07 Nov 2026 18:13:33 +0000
Message-ID: <584618.patch.1b6ff8880e2c@nixpkgs.nixlore.dev>
In-Reply-To: <584618@nixpkgs.nixlore.dev>
References: <584618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584618/commits/1b6ff8880e2c5a508f7c7ff16e41ece0f2553319
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numr/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index 82558c415878..e594f7b7eff1 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -2,22 +2,24 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  aws-lc,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "numr";
-  version = "0.9.0";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "nasedkinpv";
     repo = "numr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XhlJ3YhOJly/DknfifYriDzXfT/2Ii/S5uvACfjz7H8=";
+    hash = "sha256-jpHkKqALN85rbSswU1/nRUi064VKkbbDoNoeyXOhTWU=";
   };
 
-  cargoHash = "sha256-BVoFMDBCCZ9XYXOrT/nOFnqGOYqXC5omT3nYvoHUAAA=";
+  cargoHash = "sha256-x0frzDiD2kr0geNOZagc1n7bs0UH6StG1Va0Q5EQFl4=";
 
   checkFlags = [
     # Skip tests that require network access
@@ -27,6 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=fetch::tests::test_build_crypto_prices_request_uses_pro_api_key_header"
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
