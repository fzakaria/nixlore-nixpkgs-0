From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/53] cargo-llvm-cov: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:17 +0000
Message-ID: <598188.patch.862031e2a8cb@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/862031e2a8cb148f0bdcc70c1a6aa92f65babd45
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index cbd93150ed36..8927dd765079 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -20,6 +20,7 @@
   rustPlatform,
   gitMinimal,
   writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 let
@@ -79,6 +80,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=ui_test"
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     inherit homepage;
     changelog = homepage + "/blob/v${version}/CHANGELOG.md";
