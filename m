From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] cargo-rdme: use finalAttrs
Date: Thu, 05 Feb 2026 08:32:49 +0000
Message-ID: <487163.patch.d55c3f52e2ba@nixpkgs.nixlore.dev>
In-Reply-To: <487163@nixpkgs.nixlore.dev>
References: <487163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487163/commits/d55c3f52e2bade39989cb4381c6160890a7711f5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 034a17fc0e931263ff014144e846f40f7515e8cc)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-rdme/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-rdme/package.nix b/pkgs/by-name/ca/cargo-rdme/package.nix
index e823b3455f98..0fe5c7bae108 100644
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
 
@@ -19,8 +19,8 @@ rustPlatform.buildRustPackage rec {
     description = "Cargo command to create the README.md from your crate's documentation";
     mainProgram = "cargo-rdme";
     homepage = "https://github.com/orium/cargo-rdme";
-    changelog = "https://github.com/orium/cargo-rdme/blob/v${version}/release-notes.md";
+    changelog = "https://github.com/orium/cargo-rdme/blob/v${finalAttrs.version}/release-notes.md";
     license = with lib.licenses; [ mpl20 ];
     maintainers = with lib.maintainers; [ GoldsteinE ];
   };
-}
+})
