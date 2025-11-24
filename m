From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] coc-clangd: 0.31.0 -> 0-unstable-2025-11-18
Date: Mon, 24 Nov 2025 23:34:10 +0000
Message-ID: <464741.patch.8e6b946d645d@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/8e6b946d645d57469c9046ee4dc4b2707dbcb1be
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest commit and add an update script
---
 pkgs/by-name/co/coc-clangd/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/coc-clangd/package.nix b/pkgs/by-name/co/coc-clangd/package.nix
index 032df2f18d7e..d5659b86eb6a 100644
--- a/pkgs/by-name/co/coc-clangd/package.nix
+++ b/pkgs/by-name/co/coc-clangd/package.nix
@@ -2,21 +2,23 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage {
   pname = "coc-clangd";
-  version = "0.31.0";
+  version = "0-unstable-2025-11-18";
 
   src = fetchFromGitHub {
     owner = "clangd";
     repo = "coc-clangd";
-    # Upstream has no tagged versions
-    rev = "3a85a36f1ac08454deab1ed8d2553e0cae00cc1c";
-    hash = "sha256-uxK0nciLq4ZKFCoMJrO4dR0tuOBHYpgdZUc/KJ+JA/I=";
+    rev = "72a4edc5ec39c6d7c4fd5a49aee7d9f3f84b8b6e";
+    hash = "sha256-uNCN3+8KovQ/Grrv7k5YZz6tTCNUX+6EN1Gkm867LMc=";
   };
 
-  npmDepsHash = "sha256-93MEug2eEL/Hum+RFmXx0JYO6jUygF8QRmL5nTTFyrs=";
+  npmDepsHash = "sha256-cLW5pY3LaumtE2qyxMMP9WirCMdWq+gsSO+dZNhCc1g=";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "clangd extension for coc.nvim";
