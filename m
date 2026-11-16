From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rust-bindgen-unwrapped: unset check*Features
Date: Mon, 16 Nov 2026 15:12:56 +0000
Message-ID: <589058.patch.d942fa5fbca4@nixpkgs.nixlore.dev>
In-Reply-To: <589058@nixpkgs.nixlore.dev>
References: <589058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589058/commits/d942fa5fbca4bfcf7e9173652f4347275969adc3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as documented in the manual, this is already the default behavior:
https://nixos.org/manual/nixpkgs/unstable/#cargo-features
---
 pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
index 9e705f41df14..b3b98ae44c31 100644
--- a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
@@ -31,8 +31,6 @@ rustPlatform.buildRustPackage rec {
   # Disable the "runtime" feature, so libclang is linked.
   buildNoDefaultFeatures = true;
   buildFeatures = [ "logging" ];
-  checkNoDefaultFeatures = buildNoDefaultFeatures;
-  checkFeatures = buildFeatures;
 
   doCheck = true;
   nativeCheckInputs = [ clang ];
