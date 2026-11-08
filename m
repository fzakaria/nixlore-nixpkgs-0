From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] cargo-spellcheck: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:25:57 +0000
Message-ID: <585126.patch.82e575da038d@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/82e575da038df8946a79d5386ecb0483b0a24a7c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ca/cargo-spellcheck/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
index 751182a5553e..e962a2b1c3fe 100644
--- a/pkgs/by-name/ca/cargo-spellcheck/package.nix
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -3,12 +3,17 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
+  pkg-config,
+  oniguruma,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-spellcheck";
   version = "0.15.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "drahnr";
     repo = "cargo-spellcheck";
@@ -18,11 +23,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0TsDcdO7qCVcj6eNVu/lcehwsO2IhpNzW1C9zLbXXJs=";
 
-  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ oniguruma ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
 
-  preCheck = "HOME=$(mktemp -d)";
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags = [
     "--skip=checker::hunspell::tests::hunspell_binding_is_sane"
@@ -34,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Checks rust documentation for spelling and grammar mistakes";
     mainProgram = "cargo-spellcheck";
     homepage = "https://github.com/drahnr/cargo-spellcheck";
-    changelog = "https://github.com/drahnr/cargo-spellcheck/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/drahnr/cargo-spellcheck/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license =
       with lib.licenses;
       OR [
