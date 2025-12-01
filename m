From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] cargo-mutants: add nix-update-script
Date: Mon, 01 Dec 2025 17:03:09 +0000
Message-ID: <466878.patch.ed0ce6470228@nixpkgs.nixlore.dev>
In-Reply-To: <466878@nixpkgs.nixlore.dev>
References: <466878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466878/commits/ed0ce64702288c69db9fe7307355a39219fea53e
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-mutants/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-mutants/package.nix b/pkgs/by-name/ca/cargo-mutants/package.nix
index 253269b4ca4b..6fc869706b68 100644
--- a/pkgs/by-name/ca/cargo-mutants/package.nix
+++ b/pkgs/by-name/ca/cargo-mutants/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # too many tests require internet access
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Mutation testing tool for Rust";
     mainProgram = "cargo-mutants";
