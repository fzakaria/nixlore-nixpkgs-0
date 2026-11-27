From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wizer: use finalAttrs
Date: Fri, 27 Nov 2026 15:30:57 +0000
Message-ID: <594227.patch.cb1c19ea5573@nixpkgs.nixlore.dev>
In-Reply-To: <594227@nixpkgs.nixlore.dev>
References: <594227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594227/commits/cb1c19ea55735650bb14baa4493dae384708ef89
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wizer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
index f460d24e2689..6259e78556a3 100644
--- a/pkgs/by-name/wi/wizer/package.nix
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -9,7 +9,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wizer";
   version = "11.0.3";
 
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wizer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gGO09/aHkSN8Q7EcKc7FO761YOkliHt9t7iXP4EB1Fc=";
   };
 
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [
     "--bin"
-    pname
+    "wizer"
   ];
 
   buildFeatures = [
@@ -48,4 +48,4 @@ rustPlatform.buildRustPackage rec {
       lucperkins
     ];
   };
-}
+})
