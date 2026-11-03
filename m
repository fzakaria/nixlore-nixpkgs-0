From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen: Use clang from rust's llvmPackages
Date: Tue, 03 Nov 2026 01:46:22 +0000
Message-ID: <582508.patch.0f479a1756df@nixpkgs.nixlore.dev>
In-Reply-To: <582508@nixpkgs.nixlore.dev>
References: <582508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582508/commits/0f479a1756df6059e700bcae0bbfb0d754cf7d55
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes errors building electron wherein patches would be applied
assuming that we had clang 23 but secretly we would invoke clang 21.
---
 pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
index 24e7fa9e057b..50e4576027d3 100644
--- a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
@@ -2,12 +2,12 @@
   lib,
   fetchCrate,
   rustPlatform,
-  clang,
   rustfmt,
 }:
 let
   # bindgen hardcodes rustfmt outputs that use nightly features
   rustfmt-nightly = rustfmt.override { asNightly = true; };
+  clang = rustPlatform.rust.rustc.llvmPackages.clang;
 in
 rustPlatform.buildRustPackage rec {
   pname = "rust-bindgen-unwrapped";
