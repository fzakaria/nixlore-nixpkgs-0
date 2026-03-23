From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: build against rust-jemalloc-sys-unprefixed
Date: Mon, 23 Mar 2026 13:54:21 +0000
Message-ID: <502651.patch.60fd853b38a6@nixpkgs.nixlore.dev>
In-Reply-To: <502651@nixpkgs.nixlore.dev>
References: <502651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502651/commits/60fd853b38a6d84dbb5c35bf5b9d1dafad25faef
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required to fix rauthy on ARM systems with a 16 KiB page size.

rauthy uses unprefixed jemalloc:
https://github.com/sebadob/rauthy/blob/v0.34.3/Cargo.toml#L132

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ra/rauthy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 4277dd469d50..0d154575efe4 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -11,6 +11,7 @@
   wasm-bindgen-cli_0_2_108,
   binaryen,
   lld,
+  rust-jemalloc-sys-unprefixed,
 }:
 let
   version = "0.34.3";
@@ -98,6 +99,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     perl
   ];
 
+  buildInputs = [ rust-jemalloc-sys-unprefixed ];
+
   preBuild = ''
     cp -r ${frontend}/lib/node_modules/frontend/dist/templates/html/ templates/html
     cp -r ${frontend}/lib/node_modules/frontend/dist/static/ static
