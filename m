From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rust-bindgen-unwrapped: use github sources
Date: Mon, 16 Nov 2026 15:12:57 +0000
Message-ID: <589058.patch.28b0f295295b@nixpkgs.nixlore.dev>
In-Reply-To: <589058@nixpkgs.nixlore.dev>
References: <589058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589058/commits/28b0f295295b07117faa7ebd68d088cf4ffcc3ca
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream uses trusted publishing from ci, so let's just fetch from the
canonical sources.
---
 .../ru/rust-bindgen-unwrapped/package.nix     | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
index b3b98ae44c31..3d6b7a731f4b 100644
--- a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchCrate,
+  fetchFromGitHub,
   rustPlatform,
   rustc,
   rustfmt,
@@ -10,24 +10,27 @@ let
   rustfmt-nightly = rustfmt.override { asNightly = true; };
   clang = rustc.llvmPackages.clang;
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-bindgen-unwrapped";
   version = "0.72.1";
 
   __structuredAttrs = true;
 
-  src = fetchCrate {
-    pname = "bindgen-cli";
-    inherit version;
-    hash = "sha256-rhdQZcnlqVSUqvFDg0Scs1+DHGcKyazeS5H9HH7u8Fk=";
+  src = fetchFromGitHub {
+    owner = "rust-lang";
+    repo = "rust-bindgen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cswBbshxTAcZtUk3PxH9jD55X1a/fBAyZyYpzVkt27M=";
   };
 
-  cargoHash = "sha256-YNpqVB+zdZ76Av2L+yQuBrxKvNML9+3H7ES4+7mED0E=";
+  cargoHash = "sha256-HKhoLKqk0KeQXdSl8L+w2S6RGXbjfoGAryB5zCCeDZ8=";
 
   preConfigure = ''
     export LIBCLANG_PATH="${lib.getLib clang.cc}/lib"
   '';
 
+  buildAndTestSubdir = "bindgen-cli";
+
   # Disable the "runtime" feature, so libclang is linked.
   buildNoDefaultFeatures = true;
   buildFeatures = [ "logging" ];
@@ -51,9 +54,10 @@ rustPlatform.buildRustPackage rec {
       rust ffi declarations.
     '';
     homepage = "https://github.com/rust-lang/rust-bindgen";
+    changelog = "https://github.com/rust-lang/rust-bindgen/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ johntitor ];
     mainProgram = "bindgen";
     platforms = lib.platforms.unix;
   };
-}
+})
