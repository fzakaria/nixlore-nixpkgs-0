From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen-unwrapped: use clang from rustc instead of rustPlatform
Date: Tue, 10 Nov 2026 14:30:28 +0000
Message-ID: <586150.patch.2cd5e31eb46c@nixpkgs.nixlore.dev>
In-Reply-To: <586150@nixpkgs.nixlore.dev>
References: <586150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586150/commits/2cd5e31eb46c910a1ce58a4e616db9ab48f93ead
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
index 50e4576027d3..9e705f41df14 100644
--- a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
@@ -2,12 +2,13 @@
   lib,
   fetchCrate,
   rustPlatform,
+  rustc,
   rustfmt,
 }:
 let
   # bindgen hardcodes rustfmt outputs that use nightly features
   rustfmt-nightly = rustfmt.override { asNightly = true; };
-  clang = rustPlatform.rust.rustc.llvmPackages.clang;
+  clang = rustc.llvmPackages.clang;
 in
 rustPlatform.buildRustPackage rec {
   pname = "rust-bindgen-unwrapped";
