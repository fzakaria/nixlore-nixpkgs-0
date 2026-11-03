From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tdf: clean up
Date: Tue, 03 Nov 2026 11:57:42 +0000
Message-ID: <582656.patch.ae1151dbace7@nixpkgs.nixlore.dev>
In-Reply-To: <582656@nixpkgs.nixlore.dev>
References: <582656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582656/commits/ae1151dbace7043a759b79f91136232e88d104d8
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 1c804924a41f..79c19539ee5f 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  versionCheckHook,
   cairo,
   brotli,
 }:
@@ -21,7 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-lGbsb3hlFen0tXBVLbm8+CE5dddv6Ner4YSAvAd3/ug=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   buildFeatures = [
     "epub"
@@ -29,15 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    rustPlatform.bindgenHook
     cairo
     brotli
   ];
 
   env.CARGO_FEATURE_SYS_LIB_BROTLI = "1";
 
-  # Tests depend on cpuprofiler, which is not packaged in nixpkgs
-  doCheck = false;
+  doCheck = true;
 
   meta = {
     description = "Tui-based PDF viewer";
