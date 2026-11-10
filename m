From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-cooldown: Add missing aws-lc dependency
Date: Tue, 10 Nov 2026 13:24:24 +0000
Message-ID: <586085.patch.ca1198ff65d5@nixpkgs.nixlore.dev>
In-Reply-To: <586085@nixpkgs.nixlore.dev>
References: <586085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586085/commits/ca1198ff65d522c7325c084e794e7944d9587b99
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570938
---
 pkgs/by-name/ca/cargo-cooldown/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-cooldown/package.nix b/pkgs/by-name/ca/cargo-cooldown/package.nix
index 7c26e484a94a..ab46ee26d54c 100644
--- a/pkgs/by-name/ca/cargo-cooldown/package.nix
+++ b/pkgs/by-name/ca/cargo-cooldown/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchCrate,
+  pkg-config,
+  aws-lc,
   nix-update-script,
 }:
 
@@ -17,6 +19,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8NzNpnYRxnTDo7AUxEK7zBAoZcktMxM/8EqeiFpfBds=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
   # Integration tests and some unit tests require network access (crates.io registry) which breaks
   # in the Nix sandbox.
   cargoTestFlags = [ "--bin=cargo-cooldown" ]; # Focus on binary tests, skip integration tests
