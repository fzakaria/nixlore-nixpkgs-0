From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] cargo-spellcheck: use finalAttrs
Date: Thu, 05 Feb 2026 08:32:52 +0000
Message-ID: <487163.patch.24a0a1034257@nixpkgs.nixlore.dev>
In-Reply-To: <487163@nixpkgs.nixlore.dev>
References: <487163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487163/commits/24a0a1034257b1e7508c2fd12359b2568aecf1c4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5f2f5e5b1d1e460b862ea2c8addf4d60c9f85ae)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-spellcheck/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
index 794b2f2531a8..78faedf68318 100644
--- a/pkgs/by-name/ca/cargo-spellcheck/package.nix
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-spellcheck";
   version = "0.15.5";
 
   src = fetchFromGitHub {
     owner = "drahnr";
     repo = "cargo-spellcheck";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-saRr1xEBefLoCgCxU/pyQOmmt/di+DOQHMoVc4LgRm0=";
   };
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
     description = "Checks rust documentation for spelling and grammar mistakes";
     mainProgram = "cargo-spellcheck";
     homepage = "https://github.com/drahnr/cargo-spellcheck";
-    changelog = "https://github.com/drahnr/cargo-spellcheck/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/drahnr/cargo-spellcheck/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [
       asl20 # or
       mit
@@ -41,4 +41,4 @@ rustPlatform.buildRustPackage rec {
       matthiasbeyer
     ];
   };
-}
+})
