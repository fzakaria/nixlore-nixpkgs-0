From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tauri: 2.9.6 -> 2.11.0
Date: Fri, 01 May 2026 10:05:36 +0000
Message-ID: <515363.patch.ebb711af7847@nixpkgs.nixlore.dev>
In-Reply-To: <515363@nixpkgs.nixlore.dev>
References: <515363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515363/commits/ebb711af78478cb6538ec3828865ab7c8e2412c1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://raw.githubusercontent.com/tauri-apps/tauri/refs/tags/tauri-cli-v2.11.0/crates/tauri-cli/CHANGELOG.md

diff: https://github.com/tauri-apps/tauri/compare/tauri-cli-v2.9.6...tauri-cli-v2.11.0
---
 pkgs/by-name/ca/cargo-tauri/package.nix   | 12 +++++++++---
 pkgs/by-name/ca/cargo-tauri/test-app.nix  |  2 +-
 pkgs/by-name/ca/cargo-tauri_1/package.nix |  2 ++
 3 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 6f07914f90f0..9f92cc247530 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -14,21 +14,27 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tauri";
-  version = "2.9.6";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "tauri-apps";
     repo = "tauri";
     tag = "tauri-cli-v${finalAttrs.version}";
-    hash = "sha256-VtZxFkxOLMNwl3A/2qoNJ/HXr5FXFKQYw+ri5Yp8eOE=";
+    hash = "sha256-hbTpLeWMc5nSJeq1vWKbVpfhp1KZjiBgmaiQMUs/MIQ=";
   };
 
-  cargoHash = "sha256-uAjEQBHDpVv73MbeoU86tObiXSUKKjImpMTLHXKMRNs=";
+  cargoHash = "sha256-PrvlPfK/9qyBWOs6hG3C3w9TMK7p1TCoKpjSWkhN2rY=";
 
   nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isLinux) [
     pkg-config
   ];
 
+  # Explicitly enable optional `rustls` dependency.
+  postPatch = ''
+    substituteInPlace crates/tauri/Cargo.toml \
+      --replace-fail 'dep:rustls' 'rustls'
+  '';
+
   buildInputs =
     # Required for tauri-macos-sign and RPM support in tauri-bundler
     lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isLinux) [
diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
index d2f442755197..56476795e708 100644
--- a/pkgs/by-name/ca/cargo-tauri/test-app.nix
+++ b/pkgs/by-name/ca/cargo-tauri/test-app.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm = pnpm_9;
 
     fetcherVersion = 3;
-    hash = "sha256-/g+2jZQq3nTJnKpj0PlT6zB3UcUBE2ND8797XRwVZ0s=";
+    hash = "sha256-DiRho0tmR/4XJi7cAZxesVA1iR8uiwknCfmIP2x9i5I=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
index 3bfc766dc9cb..167596c9f2fc 100644
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -19,6 +19,8 @@ cargo-tauri.overrideAttrs (
 
     patches = [ ];
 
+    postPatch = "";
+
     # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
     # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
     sourceRoot = "${finalAttrs.src.name}/tooling/cli";
