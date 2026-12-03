From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-leptos: 0.3.11 -> 0.3.13
Date: Thu, 03 Dec 2026 08:14:33 +0000
Message-ID: <596969.patch.673df0bcb339@nixpkgs.nixlore.dev>
In-Reply-To: <596969@nixpkgs.nixlore.dev>
References: <596969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596969/commits/673df0bcb33908e0d29607b43e2ff8ec41109d0e
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/leptos-rs/cargo-leptos/compare/v0.3.11...v0.3.13

Changelog: https://github.com/leptos-rs/cargo-leptos/releases/tag/v0.3.13
---
 pkgs/by-name/ca/cargo-leptos/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
index 5dbbe3cc84b1..a2587fcc1ec8 100644
--- a/pkgs/by-name/ca/cargo-leptos/package.nix
+++ b/pkgs/by-name/ca/cargo-leptos/package.nix
@@ -5,23 +5,27 @@
   rustPlatform,
   pkg-config,
   openssl,
+  aws-lc,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-leptos";
-  version = "0.3.11";
+  version = "0.3.13";
 
   src = fetchFromGitHub {
     owner = "leptos-rs";
     repo = "cargo-leptos";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UxiV9nahz3Ir49pNr9hDC9FBikkeUHp7L4Rv9Cz8K4Q=";
+    hash = "sha256-6GGfy6zaWBGSDu/BIpPSUfy3QottSjf5iXdra9TNvTQ=";
   };
 
-  cargoHash = "sha256-DHx9AdntHObn5cQCGE1U0pXcLI4E7tz4Z1S2HIrxTqQ=";
+  cargoHash = "sha256-LDD7C1QrCDG63+HnyMYa7cpBszhdJkj+PoccgVkBZr8=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+  ];
 
   env = {
     OPENSSL_NO_VENDOR = 1;
