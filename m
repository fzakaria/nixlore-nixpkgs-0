From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idmail: 1.0.1 -> 1.0.2 (remove nodePackages dependency)
Date: Sat, 14 Feb 2026 11:14:08 +0000
Message-ID: <490352.patch.62c8b5cd08cf@nixpkgs.nixlore.dev>
In-Reply-To: <490352@nixpkgs.nixlore.dev>
References: <490352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490352/commits/62c8b5cd08cf014af8d2a0ffb8bc6979f6f15baa
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idmail/package.nix | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
index a7bdc2874804..9be259030596 100644
--- a/pkgs/by-name/id/idmail/package.nix
+++ b/pkgs/by-name/id/idmail/package.nix
@@ -6,33 +6,22 @@
   rustc,
   makeWrapper,
   nix-update-script,
-  nodePackages,
   rustPlatform,
   tailwindcss_3,
-  wasm-bindgen-cli_0_2_100,
+  wasm-bindgen-cli_0_2_106,
 }:
-let
-  tailwindcss = tailwindcss_3.overrideAttrs (_prev: {
-    plugins = [
-      nodePackages."@tailwindcss/aspect-ratio"
-      nodePackages."@tailwindcss/forms"
-      nodePackages."@tailwindcss/line-clamp"
-      nodePackages."@tailwindcss/typography"
-    ];
-  });
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "idmail";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "oddlama";
     repo = "idmail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9rl2UG8DeWd8hVh3N+dqyV5gO0LErok+kZ1vQZnVAe8=";
+    hash = "sha256-b18Ic+wffCPfp1cDTxDe7IBigbS4X6t7KaAy7P4Uh28=";
   };
 
-  cargoHash = "sha256-UcS2gAoa2fzPu6hh8I5sXSHHbAmzsecT44Ju2CVsK0Q=";
+  cargoHash = "sha256-FU9CfOJ9tNY+97OZDw2qYZHTPoFp9Ch2VigXaxBnFCw=";
 
   env = {
     RUSTC_BOOTSTRAP = 1;
@@ -40,11 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    wasm-bindgen-cli_0_2_100
+    wasm-bindgen-cli_0_2_106
     binaryen
     cargo-leptos
     rustc.llvmPackages.lld
-    tailwindcss
+    tailwindcss_3
     makeWrapper
   ];
   buildPhase = ''
