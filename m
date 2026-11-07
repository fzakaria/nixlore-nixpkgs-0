From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocmakelsp: `__structuredAttrs` & fix build
Date: Sat, 07 Nov 2026 23:11:48 +0000
Message-ID: <584736.patch.567de46d8c15@nixpkgs.nixlore.dev>
In-Reply-To: <584736@nixpkgs.nixlore.dev>
References: <584736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584736/commits/567de46d8c15dfeb0648deb2611868292f0a9767
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocmakelsp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ne/neocmakelsp/package.nix b/pkgs/by-name/ne/neocmakelsp/package.nix
index aa2de64d1dae..1a5861324f23 100644
--- a/pkgs/by-name/ne/neocmakelsp/package.nix
+++ b/pkgs/by-name/ne/neocmakelsp/package.nix
@@ -2,7 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
   installShellFiles,
+  oniguruma,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,8 +21,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-sZiGeo2OhnyvwwSd86WGVo3UAZKLQt2g9zBecBQLzrQ=";
 
   nativeBuildInputs = [
+    pkg-config
     installShellFiles
   ];
+  buildInputs = [
+    oniguruma
+  ];
 
   postInstall = ''
     installShellCompletion --bash completions/bash/neocmakelsp
@@ -28,6 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --zsh completions/zsh/_neocmakelsp
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "CMake lsp based on tower-lsp and treesitter";
     homepage = "https://github.com/neocmakelsp/neocmakelsp";
