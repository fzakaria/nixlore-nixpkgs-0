From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rune-languageserver: 0.13.4 -> 0.14.1
Date: Mon, 19 Jan 2026 14:33:41 +0000
Message-ID: <481643.patch.655a67eec691@nixpkgs.nixlore.dev>
In-Reply-To: <481643@nixpkgs.nixlore.dev>
References: <481643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481643/commits/655a67eec69163e56088c79a6148c66e3b42ebeb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/rune-languageserver/0.13.4/0.14.1

Changelog: https://github.com/rune-rs/rune/releases/tag/0.14.1
---
 .../ru/rune-languageserver/package.nix        | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rune-languageserver/package.nix b/pkgs/by-name/ru/rune-languageserver/package.nix
index 3c15a36fe587..5d7cf2d7a205 100644
--- a/pkgs/by-name/ru/rune-languageserver/package.nix
+++ b/pkgs/by-name/ru/rune-languageserver/package.nix
@@ -2,27 +2,39 @@
   lib,
   rustPlatform,
   fetchCrate,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rune-languageserver";
-  version = "0.13.4";
+  version = "0.14.1";
 
   src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-Kw6Qh/9eQPMj4V689+7AxuJB+aCciK3FZTfcdhyZXGY=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-0b8XGbMQqMolOdQEMjpwHAVI3A4fXemyCowN39qY16A=";
   };
 
-  cargoHash = "sha256-YviRACndc4r4ul72ZF3I/R/nEsIoML2Ek2xqUUE3FDQ=";
+  cargoHash = "sha256-QrzOpfDpG08IUoydvSoh0qxJ0vg86391NnyEyJeZr54=";
 
   env = {
-    RUNE_VERSION = version;
+    RUNE_VERSION = finalAttrs.version;
+  };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Language server for the Rune Language, an embeddable dynamic programming language for Rust";
     homepage = "https://crates.io/crates/rune-languageserver";
-    changelog = "https://github.com/rune-rs/rune/releases/tag/${version}";
+    downloadPage = "https://github.com/rune-rs/rune";
+    changelog = "https://github.com/rune-rs/rune/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
@@ -30,4 +42,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ ];
     mainProgram = "rune-languageserver";
   };
-}
+})
