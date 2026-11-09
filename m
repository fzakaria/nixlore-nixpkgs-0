From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: 0.7.0 -> 0.8.0
Date: Mon, 09 Nov 2026 15:07:34 +0000
Message-ID: <585514.patch.48ea3296cd23@nixpkgs.nixlore.dev>
In-Reply-To: <585514@nixpkgs.nixlore.dev>
References: <585514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585514/commits/48ea3296cd23e4d735b85da1e75e9f71a6181dda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/servo/servo/releases/tag/v0.8.0

(cherry picked from commit 95b45c74e3769c3dec496329e545a23a6ab4d882)
---
 pkgs/by-name/se/servo/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 9643c7266b00..489798ec7c2d 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPlatform,
+  rustPackages_1_98,
   fetchFromGitHub,
   nix-update-script,
 
@@ -46,6 +46,8 @@
 }:
 
 let
+  inherit (rustPackages_1_98) rustPlatform;
+
   # match .python-version
   customPython = python311.withPackages (
     ps: with ps; [
@@ -69,13 +71,13 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "servo";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "servo";
     repo = "servo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-blDr9zZHHAGqK8Eoh0ixazeUDZKr2T1El7Y5k2axXcc=";
+    hash = "sha256-ZoYk5aXHuYSxXjeRfqugMeLSP1vcqm/fNqY67wJSWqI=";
     # Breaks reproducibility depending on whether the picked commit
     # has other ref-names or not, which may change over time, i.e. with
     # "ref-names: HEAD -> main" as long this commit is the branch HEAD
@@ -85,7 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-3jUZNiESi9zYFQAbf1dYmHVgHNzmD2aY2CuS8K7SxEY=";
+  cargoHash = "sha256-jkRafwC8BLJ/H9Rx3y0kvocf2MM0oKz6xNhyAdPSBgg=";
 
   postPatch = ''
     # The mozjs crates all use cbindgen with `cargo metadata` invocations,
