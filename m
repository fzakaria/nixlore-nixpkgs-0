From: =?utf-8?q?Lo=C3=AFc_Reynier?= <contact@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] fortitude: 0.7.5-unstable-2025-10-14 -> 0.10.1
Date: Thu, 05 Nov 2026 08:12:42 +0000
Message-ID: <583510.patch.8e51b4f3ae16@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/8e51b4f3ae1638570d66bb419128fe269553f8d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortitude/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/fortitude/package.nix b/pkgs/by-name/fo/fortitude/package.nix
index 216151c00df0..3bce35c9cba1 100644
--- a/pkgs/by-name/fo/fortitude/package.nix
+++ b/pkgs/by-name/fo/fortitude/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fortitude";
-  version = "0.7.5-unstable-2025-10-14";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "PlasmaFAIR";
     repo = "fortitude";
-    rev = "ca65546d69947500eeb37a2bbc58151012ab40d9";
-    hash = "sha256-PKOPQnVQbvqEoCPO9K3ofajbcId83uLbma6R9RiBzys=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-vUfqZhNJ/YIwc5zaC4B6J0+40KeI1XCzt127PzuZ67Q=";
   };
 
-  cargoHash = "sha256-hNAONXSy1uxm7AHvMHWNboL9NpQfvEOfTQivushp7S4=";
+  cargoHash = "sha256-GATbGxCiMsd36XX8EAORB928KbEhyISw60C16/AiBV4=";
 
   meta = {
     description = "Fortran linter written in Rust inspired by Ruff";
@@ -27,4 +27,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ loicreynier ];
     platforms = with lib.platforms; windows ++ darwin ++ linux;
   };
-}
+})
