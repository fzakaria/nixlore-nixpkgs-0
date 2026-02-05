From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] cargo-machete: use finalAttrs
Date: Thu, 05 Feb 2026 08:32:47 +0000
Message-ID: <487163.patch.662e3a5ddfa6@nixpkgs.nixlore.dev>
In-Reply-To: <487163@nixpkgs.nixlore.dev>
References: <487163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487163/commits/662e3a5ddfa637a2a2b11e28610e6aea26b61b1f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7072712e6c7e7010b988e70a33924065be3418fe)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-machete/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-machete/package.nix b/pkgs/by-name/ca/cargo-machete/package.nix
index 28fb82e53a4b..eda82f4dd922 100644
--- a/pkgs/by-name/ca/cargo-machete/package.nix
+++ b/pkgs/by-name/ca/cargo-machete/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-machete";
   version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "bnjbvr";
     repo = "cargo-machete";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-4tzffZeHdhAq6/K1BGkThqT+CBa3rUw+kR7aLwnqZjc=";
   };
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage rec {
     description = "Cargo tool that detects unused dependencies in Rust projects";
     mainProgram = "cargo-machete";
     homepage = "https://github.com/bnjbvr/cargo-machete";
-    changelog = "https://github.com/bnjbvr/cargo-machete/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/bnjbvr/cargo-machete/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
   };
-}
+})
