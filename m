From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-llvm-cov: llvmPackages_19 -> llvmPackages_22
Date: Wed, 02 Sep 2026 04:38:42 +0000
Message-ID: <558999.patch.71ff22ad3e76@nixpkgs.nixlore.dev>
In-Reply-To: <558999@nixpkgs.nixlore.dev>
References: <558999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558999/commits/71ff22ad3e7678e9e6d2e9e7415521325cfab994
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm 19 is fairly old. according to the support matrix at
https://github.com/taiki-e/cargo-llvm-cov/blob/v0.9.0/README.md#get-coverage-of-cc-code-linked-to-rust-librarybinary,
rust versions 1.82-1.98 support llvm 19-22, so let's move up to the
upper end of that range to keep things using up-to-date llvms.
---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index 78e9d9f569e9..89789d3c9106 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -18,7 +18,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  llvmPackages_19,
+  llvmPackages_22,
   gitMinimal,
   writableTmpDirAsHomeHook,
 }:
@@ -30,7 +30,7 @@ let
   owner = "taiki-e";
   homepage = "https://github.com/${owner}/${pname}";
 
-  inherit (llvmPackages_19) llvm;
+  inherit (llvmPackages_22) llvm;
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
