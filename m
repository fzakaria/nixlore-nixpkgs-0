From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-audit: 0.22.2 -> 0.23.0
Date: Fri, 20 Nov 2026 13:20:24 +0000
Message-ID: <590856.patch.db1fcd1d32d4@nixpkgs.nixlore.dev>
In-Reply-To: <590856@nixpkgs.nixlore.dev>
References: <590856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590856/commits/db1fcd1d32d40835a33abc17aed54af6cd9f98a4
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-audit/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-audit/package.nix b/pkgs/by-name/ca/cargo-audit/package.nix
index 6cd06366a42c..40f8f487e6d4 100644
--- a/pkgs/by-name/ca/cargo-audit/package.nix
+++ b/pkgs/by-name/ca/cargo-audit/package.nix
@@ -4,19 +4,20 @@
   fetchCrate,
   pkg-config,
   openssl,
+  aws-lc,
   zlib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-audit";
-  version = "0.22.2";
+  version = "0.23.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-hrkkDRJvXe2fltWjEW2A0/uKVFWq+9O+wRphsJjT1tE=";
+    hash = "sha256-SePgSuYYc/5ZNgC8iKNW2wfEi9kejpOkIqVCyBWbgs4=";
   };
 
-  cargoHash = "sha256-pdFoawDRzJ8gPYAAQHwrCVYeaa1ShSqYA8nwpCAnS1s=";
+  cargoHash = "sha256-2zKR/8BbzvRCExknD2zaJJTCRhnxzgJzKdhk6fbvtZg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -25,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     zlib
+    aws-lc
   ];
 
   buildFeatures = [ "fix" ];
