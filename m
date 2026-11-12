From: "Yuanting Mao" <yuanting.mao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-spellcheck: fix oniguruma dependency discovery
Date: Thu, 12 Nov 2026 23:26:06 +0000
Message-ID: <587422.patch.3e1e56b8b647@nixpkgs.nixlore.dev>
In-Reply-To: <587422@nixpkgs.nixlore.dev>
References: <587422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587422/commits/3e1e56b8b647aeb1e0d7e4d5816e4f22bbf109f9
X-GitHub-Login: Altariarite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pkg-config and oniguruma so onig_sys can locate the system
Oniguruma library during the build.

Previously, the build failed because pkg-config was unavailable.

Assisted-by: Codex (GPT-6.1 Sol)
---
 pkgs/by-name/ca/cargo-spellcheck/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
index 751182a5553e..a15edf70087b 100644
--- a/pkgs/by-name/ca/cargo-spellcheck/package.nix
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
+  pkg-config,
+  oniguruma,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -18,7 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0TsDcdO7qCVcj6eNVu/lcehwsO2IhpNzW1C9zLbXXJs=";
 
-  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+
+  buildInputs = [ oniguruma ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
 
