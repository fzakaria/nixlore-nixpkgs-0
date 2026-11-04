From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-llvm-cov: use the llvm version rustc was built against
Date: Wed, 04 Nov 2026 23:24:57 +0000
Message-ID: <583377.patch.248d3d419d09@nixpkgs.nixlore.dev>
In-Reply-To: <583377@nixpkgs.nixlore.dev>
References: <583377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583377/commits/248d3d419d095e98a5249292c81eda35e0ee545e
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index a2b5fdf6df33..4fd04e77ae03 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -18,7 +18,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  llvmPackages_22,
   gitMinimal,
   writableTmpDirAsHomeHook,
 }:
@@ -30,7 +29,7 @@ let
   owner = "taiki-e";
   homepage = "https://github.com/${owner}/${pname}";
 
-  inherit (llvmPackages_22) llvm;
+  inherit (rustPlatform.rust.rustc.llvmPackages) llvm;
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
