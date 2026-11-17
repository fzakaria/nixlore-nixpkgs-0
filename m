From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maturin: build as Python application
Date: Tue, 17 Nov 2026 02:55:51 +0000
Message-ID: <589291.patch.db22d856283d@nixpkgs.nixlore.dev>
In-Reply-To: <589291@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291/commits/db22d856283d40771b728d8fb79ff818def03cbc
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to be able to use the maturin python library.
---
 pkgs/by-name/ma/maturin/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 7bc45ad0a86a..6fae9793afb6 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -11,9 +11,10 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "maturin";
   version = "1.16.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyO3";
@@ -27,7 +28,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Ch2FOMk7KkZrb+iqJeUI0NfHltEI2sXpGkT0m6jnbp0=";
   };
 
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-rust
+  ];
+
+  env = {
+    MATURIN_NO_INSTALL_RUST = "1";
+    # setup.py otherwise disables all default features
+    MATURIN_SETUP_ARGS = "--features default";
+  };
+
   nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.rust.cargo
+    rustPlatform.rust.rustc
     pkg-config
   ];
 
@@ -38,6 +53,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
+  optional-dependencies = {
+    zig = [ python3Packages.ziglang ];
+  };
+
   nativeCheckInputs = [ versionCheckHook ];
 
   passthru = {
@@ -57,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  __structuredAttrs = true;
+  pythonImportsCheck = [ "maturin" ];
 
   meta = {
     description = "Build and publish Rust crates Python packages";
