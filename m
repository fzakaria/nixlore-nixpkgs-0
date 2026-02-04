From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] cargo-rdme: use finalAttrs
Date: Wed, 04 Feb 2026 14:40:37 +0000
Message-ID: <486938.patch.034a17fc0e93@nixpkgs.nixlore.dev>
In-Reply-To: <486938@nixpkgs.nixlore.dev>
References: <486938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486938/commits/034a17fc0e931263ff014144e846f40f7515e8cc
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-rdme/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-rdme/package.nix b/pkgs/by-name/ca/cargo-rdme/package.nix
index 56bd4a781552..2931e682c3cc 100644
--- a/pkgs/by-name/ca/cargo-rdme/package.nix
+++ b/pkgs/by-name/ca/cargo-rdme/package.nix
@@ -4,12 +4,12 @@
   fetchCrate,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-rdme";
   version = "1.5.0";
 
   src = fetchCrate {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-TmV6Fc5vlc4fm9w4+iuxmnonwsEbqoJ3jvpIyQOuxjg=";
   };
 
@@ -19,11 +19,11 @@ rustPlatform.buildRustPackage rec {
     description = "Cargo command to create the README.md from your crate's documentation";
     mainProgram = "cargo-rdme";
     homepage = "https://github.com/orium/cargo-rdme";
-    changelog = "https://github.com/orium/cargo-rdme/blob/v${version}/release-notes.md";
+    changelog = "https://github.com/orium/cargo-rdme/blob/v${finalAttrs.version}/release-notes.md";
     license = with lib.licenses; [ mpl20 ];
     maintainers = with lib.maintainers; [
       GoldsteinE
       chrjabs
     ];
   };
-}
+})
