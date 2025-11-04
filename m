From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix: remove obsolete darwin dependencies
Date: Tue, 04 Nov 2025 01:14:23 +0000
Message-ID: <458304.patch.35565179405e@nixpkgs.nixlore.dev>
In-Reply-To: <458304@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304/commits/35565179405ed362d01785511441bc61b8567911
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rl/rlib-rig/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/rl/rlib-rig/package.nix b/pkgs/by-name/rl/rlib-rig/package.nix
index 723df8275f0f..faab1003a7ce 100644
--- a/pkgs/by-name/rl/rlib-rig/package.nix
+++ b/pkgs/by-name/rl/rlib-rig/package.nix
@@ -3,7 +3,6 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
-  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,12 +18,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-OXg9Xyv0L4KVQw5Gr6WRHeh4K6ozmj2//FPXVYaMhgU=";
 
-  buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
-
   doCheck = false;
 
   meta = {
