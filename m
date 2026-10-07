From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-leptos: enable __structuredAttrs
Date: Wed, 07 Oct 2026 01:31:18 +0000
Message-ID: <571136.patch.346e2ecf1893@nixpkgs.nixlore.dev>
In-Reply-To: <571136@nixpkgs.nixlore.dev>
References: <571136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571136/commits/346e2ecf18939d2856705adafa77c807cdd96fa5
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-leptos/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
index 5dbbe3cc84b1..dde3a9581236 100644
--- a/pkgs/by-name/ca/cargo-leptos/package.nix
+++ b/pkgs/by-name/ca/cargo-leptos/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-leptos";
   version = "0.3.11";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "leptos-rs";
     repo = "cargo-leptos";
@@ -23,10 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     # Fix for C++ compiler version on darwin for wasm-opt
     CRATE_CC_NO_DEFAULTS = 1;
   };
