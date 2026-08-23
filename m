From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] havn: add versionCheckHook
Date: Sun, 23 Aug 2026 14:34:18 +0000
Message-ID: <555757.patch.be4f558210b1@nixpkgs.nixlore.dev>
In-Reply-To: <555757@nixpkgs.nixlore.dev>
References: <555757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555757/commits/be4f558210b19494a010579da35e48deba1181d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/havn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/havn/package.nix b/pkgs/by-name/ha/havn/package.nix
index 7aff1cca8ba6..e1fbdc3cc5c2 100644
--- a/pkgs/by-name/ha/havn/package.nix
+++ b/pkgs/by-name/ha/havn/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-G4DNr69FKiLI3vrEX3AMPn3DdWzPbxA7t2vw3bJtW94=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   checkFlags = [
     # Skip tests that require network access
     "--skip=scanner::tests::test_scanner_1000_80_443"
@@ -27,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=terminal::print::tests::test_terminal_monochrome_false"
   ];
 
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/mrjackwills/havn";
     description = "Fast configurable port scanner with reasonable defaults";
