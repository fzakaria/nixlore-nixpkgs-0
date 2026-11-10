From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bark-wallet: fix build with system zstd
Date: Tue, 10 Nov 2026 16:47:46 +0000
Message-ID: <586248.patch.374705d0f712@nixpkgs.nixlore.dev>
In-Reply-To: <586248@nixpkgs.nixlore.dev>
References: <586248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586248/commits/374705d0f712758e07b904cd8065984839801bd0
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-wallet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/bark-wallet/package.nix b/pkgs/by-name/ba/bark-wallet/package.nix
index 832410a2ccc0..713acf0bb5ab 100644
--- a/pkgs/by-name/ba/bark-wallet/package.nix
+++ b/pkgs/by-name/ba/bark-wallet/package.nix
@@ -7,6 +7,7 @@
   protobuf,
   openssl,
   sqlite,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -56,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     sqlite
+    zstd
   ];
 
   env = {
