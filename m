From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dumbpipe: 0.39.0 -> 0.40.3
Date: Fri, 11 Dec 2026 07:55:19 +0000
Message-ID: <600662.patch.570be53feb6e@nixpkgs.nixlore.dev>
In-Reply-To: <600662@nixpkgs.nixlore.dev>
References: <600662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600662/commits/570be53feb6e42bf64bf02068c29345a93ede38a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `versionCheckHook`
---
 pkgs/by-name/du/dumbpipe/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dumbpipe/package.nix b/pkgs/by-name/du/dumbpipe/package.nix
index e3133bcde92d..4a23b6cd5a97 100644
--- a/pkgs/by-name/du/dumbpipe/package.nix
+++ b/pkgs/by-name/du/dumbpipe/package.nix
@@ -2,21 +2,22 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dumbpipe";
-  version = "0.39.0";
+  version = "0.40.3";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = "dumbpipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AoWWFlMjo1bZUq5RY4gjpEMydULHaCKSSxBh45a7pdI=";
+    hash = "sha256-YeHU9zOJNP/dA9/YACPupUtKf1Am5oLrBldrlCCuE14=";
   };
 
-  cargoHash = "sha256-je2/GjCCDymYGhho6yf7SNQ3YkLCLQ5nEqHPNdDXjbQ=";
+  cargoHash = "sha256-2Mj6ZABF0NaSKb4E4O08tqK4i+JQXJPx0+KFTr95nT8=";
 
   __darwinAllowLocalNetworking = true;
 
@@ -35,6 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=unix_socket_tests::unix_socket_roundtrip"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
