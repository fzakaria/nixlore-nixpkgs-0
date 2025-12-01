From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "alacritty: Add versionCheckHook"
Date: Mon, 01 Dec 2025 13:56:10 +0000
Message-ID: <466821.patch.32ceffe12f2a@nixpkgs.nixlore.dev>
In-Reply-To: <466821@nixpkgs.nixlore.dev>
References: <466821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466821/commits/32ceffe12f2a0a644b5a05a8297a83f6cbca0997
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b79b3a33d6e6c2da12d422672f64caa78548bbd6.
---
 pkgs/by-name/al/alacritty/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index a755e04092ef..e84329a308d5 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -24,7 +24,6 @@
 
   nix-update-script,
   withGraphics ? false,
-  versionCheckHook,
 }:
 let
   rpathLibs = [
@@ -143,11 +142,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
   meta = {
     description = "Cross-platform, GPU-accelerated terminal emulator";
     homepage =
