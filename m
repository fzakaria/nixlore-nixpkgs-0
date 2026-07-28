From: "Simon Shine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: add gitMinimal to nativeCheckInputs, add sshine to maintainers
Date: Tue, 28 Jul 2026 10:42:29 +0000
Message-ID: <546621.patch.35bda50e75d4@nixpkgs.nixlore.dev>
In-Reply-To: <546621@nixpkgs.nixlore.dev>
References: <546621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546621/commits/35bda50e75d43203b6936dea12e3cb15e80b37c3
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/hk/hk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index b8ed92271a0d..f0d97b585f7d 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -10,6 +10,7 @@
   libgit2,
   openssl,
   usage,
+  gitMinimal,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,6 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  # Some tests build fixture repositories by shelling out to git.
+  nativeCheckInputs = [ gitMinimal ];
+
   # These tests require external dependencies and are fragile -- skipping.
   checkFlags = [
     "--skip=cli::init::detector::tests::test_detect_builtins_with_cargo_toml"
@@ -77,6 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       typedrat
       Br1ght0ne
+      sshine
     ];
     mainProgram = "hk";
   };
