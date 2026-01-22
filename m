From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] toml2nix: add nix-update-script
Date: Thu, 22 Jan 2026 18:58:30 +0000
Message-ID: <482777.patch.7f914ca4dbb5@nixpkgs.nixlore.dev>
In-Reply-To: <482777@nixpkgs.nixlore.dev>
References: <482777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482777/commits/7f914ca4dbb510c4f12216046b618494c06027a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5cd2c42c0221728be875ac7cffeb23730b3c968)
---
 pkgs/by-name/to/toml2nix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/to/toml2nix/package.nix b/pkgs/by-name/to/toml2nix/package.nix
index 0db138fb7075..441d7f45a4a7 100644
--- a/pkgs/by-name/to/toml2nix/package.nix
+++ b/pkgs/by-name/to/toml2nix/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchCrate,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "Tool to convert TOML files to Nix expressions";
     mainProgram = "toml2nix";
