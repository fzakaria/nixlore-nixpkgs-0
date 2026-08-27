From: "vodkya" <vodkya@vodkya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Thu, 27 Aug 2026 21:57:05 +0000
Message-ID: <557179.patch.af7768d3fe35@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179/commits/af7768d3fe35e4f2288f8677d137b785d08fe023
X-GitHub-Login: vodkya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove wasm-pack and wasm-bindgen, use cargo for building
- set build target to wasm32-unknown-unknown and enable wasm_rendering

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/tp/tpsecore/package.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
index 06fbe136ae6f..06db8afbef43 100644
--- a/pkgs/by-name/tp/tpsecore/package.nix
+++ b/pkgs/by-name/tp/tpsecore/package.nix
@@ -3,30 +3,23 @@
   fetchFromGitLab,
   rustPlatform,
   rustc,
-  wasm-pack,
-  wasm-bindgen-cli_0_2_95,
   binaryen,
 }:
 
-let
-  version = "0.1.1";
-in
 rustPlatform.buildRustPackage {
   pname = "tpsecore";
-  inherit version;
+  version = "0.1.1-unstable-2026-04-06";
 
   src = fetchFromGitLab {
     owner = "UniQMG";
     repo = "tpsecore";
-    rev = "v${version}";
-    hash = "sha256-+OynnLMBEiYwdFzxGzgkcBN6xrHoH1Q6O5i+OW7RBLo=";
+    rev = "549767cac60df6f887f6012fa5d26ca12d55a2eb";
+    hash = "sha256-nnekiqs9W7oOl0/yjuQI83MsRgRZRrgipnwIbhRdLW8=";
   };
 
-  cargoHash = "sha256-EM/THiR0NV4N3mFGjRYe1cpaF82rCYnOPLxv67BronU=";
+  cargoHash = "sha256-rJDy0gbtIGM5q6w0tfgIE09HW1lQ9pEL9o+LSdX6RyU=";
 
   nativeBuildInputs = [
-    wasm-pack
-    wasm-bindgen-cli_0_2_95
     binaryen
     rustc.llvmPackages.lld
   ];
@@ -34,7 +27,8 @@ rustPlatform.buildRustPackage {
   buildPhase = ''
     runHook preBuild
 
-    HOME=$(mktemp -d) wasm-pack build --target web --release
+    HOME=$(mktemp -d) cargo build --profile release \
+    --target wasm32-unknown-unknown --features wasm_rendering
 
     runHook postBuild
   '';
@@ -42,7 +36,10 @@ rustPlatform.buildRustPackage {
   installPhase = ''
     runHook preInstall
 
-    cp -r pkg/ $out
+    mkdir -p $out
+
+    cp target/wasm32-unknown-unknown/release/tpsecore.wasm $out/
+    cp tpsecore.js $out/
 
     runHook postInstall
   '';
