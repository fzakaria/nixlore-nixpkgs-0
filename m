From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] statix: add nix-update-script
Date: Tue, 09 Dec 2025 01:59:27 +0000
Message-ID: <469146.patch.b5141958c9bc@nixpkgs.nixlore.dev>
In-Reply-To: <469146@nixpkgs.nixlore.dev>
References: <469146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469146/commits/b5141958c9bc622c1f0c7c5c94416ce3c9a43dfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ea6b19103996a6118ba547f1e6df559e35d0b69)
---
 pkgs/by-name/st/statix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index 1a68543c2586..5dc2d89a53cc 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -5,6 +5,7 @@
   withJson ? true,
   stdenv,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,6 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
+  passthru.update-script = nix-update-script { };
+
   meta = {
     description = "Lints and suggestions for the nix programming language";
     homepage = "https://github.com/oppiliappan/statix";
