From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] systemd-lsp: 0.2.0-2026.08.03 -> 0.2.1-2026.09.28
Date: Mon, 28 Sep 2026 17:31:21 +0000
Message-ID: <567956.patch.30a18c8b8440@nixpkgs.nixlore.dev>
In-Reply-To: <567956@nixpkgs.nixlore.dev>
References: <567956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567956/commits/30a18c8b8440f3213123c2b8fb4eb7ad6b21aea0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JFryy/systemd-lsp/compare/v2026.08.03...v2026.09.28
Release: https://github.com/JFryy/systemd-lsp/releases/tag/v2026.09.28

We can drop the checkPhase workaround in this version.
https://github.com/JFryy/systemd-lsp/commit/da42582830cbcb4cb5872d704f59dc287cd868d9
---
 pkgs/by-name/sy/systemd-lsp/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
index 20c456230ae0..4ab5acfa026b 100644
--- a/pkgs/by-name/sy/systemd-lsp/package.nix
+++ b/pkgs/by-name/sy/systemd-lsp/package.nix
@@ -13,8 +13,8 @@
 }:
 
 let
-  crateVersion = "0.2.0";
-  releaseDate = "2026.08.03";
+  crateVersion = "0.2.1";
+  releaseDate = "2026.09.28";
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemd-lsp";
@@ -26,16 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "JFryy";
     repo = "systemd-lsp";
     tag = "v${releaseDate}";
-    hash = "sha256-yMUUtcSpXn02zbxcljbkzT02DUEJPQBwCopmDxbTmR4=";
+    hash = "sha256-ATzepUemul9vWfHFCCAH2yHrhNjsBzTqsjJB2dLi3vE=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/cli_tests.rs \
-      --replace-fail 'target/release' \
-                     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType"
-  '';
-
-  cargoHash = "sha256-2+JTKSzreTmdUiv++WaG8kVV2hXDn6qeY9Cp7n51MP4=";
+  cargoHash = "sha256-qajr9g7l9Nix9JLZg9yGWx8kn8xAuGC9Yo2Q+4dAS/M=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
