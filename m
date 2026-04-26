From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasm-pack: 0.13.1 -> 0.14.0
Date: Sun, 26 Apr 2026 14:07:41 +0000
Message-ID: <513703.patch.7e6010d4f507@nixpkgs.nixlore.dev>
In-Reply-To: <513703@nixpkgs.nixlore.dev>
References: <513703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513703/commits/7e6010d4f5072101fc6e3194267a5b1be396adf1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old source redirects to wasm-bindgen/wasm-pack now.

changelog: https://github.com/wasm-bindgen/wasm-pack/releases/tag/v0.14.0,

diff: https://github.com/wasm-bindgen/wasm-pack/compare/v0.13.1...v0.14.0
(cherry picked from commit aaa114d63786bbaebfa8e8f0ab303155cc7b24ac)
---
 pkgs/by-name/wa/wasm-pack/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-pack/package.nix b/pkgs/by-name/wa/wasm-pack/package.nix
index 985f577e628d..1f02c433b15f 100644
--- a/pkgs/by-name/wa/wasm-pack/package.nix
+++ b/pkgs/by-name/wa/wasm-pack/package.nix
@@ -7,18 +7,18 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-pack";
-  version = "0.13.1";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
-    owner = "rustwasm";
+    owner = "wasm-bindgen";
     repo = "wasm-pack";
-    tag = "v${version}";
-    hash = "sha256-CN1LcLX7ag+in9sosT2NYVKfhDLGv2m3zHOk2T4MFYc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ik6AJUKuT3GCDTZbHWcplcB7cS0CIcZwFNa6SvGzsIQ=";
   };
 
-  cargoHash = "sha256-nYWvk2v+4IAk/y7fg+Z/nMH+Ml+J5k5ER8uudCQOMB8=";
+  cargoHash = "sha256-n9xuwlj8+3fDTHMS2XobqWFc6mNHQcmmvebRDc82oSo=";
 
   nativeBuildInputs = [
     cmake
@@ -32,13 +32,14 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   meta = {
+    changelog = "https://github.com/wasm-bindgen/wasm-pack/releases/tag/v${finalAttrs.version}";
     description = "Utility that builds rust-generated WebAssembly package";
     mainProgram = "wasm-pack";
-    homepage = "https://github.com/rustwasm/wasm-pack";
+    homepage = "https://github.com/wasm-bindgen/wasm-pack";
     license = with lib.licenses; [
       asl20 # or
       mit
     ];
     maintainers = [ lib.maintainers.dhkl ];
   };
-}
+})
