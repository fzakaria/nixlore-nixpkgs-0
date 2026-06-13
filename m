From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] filebrowser: migrate to finalAttrs
Date: Sat, 13 Jun 2026 10:04:48 +0000
Message-ID: <531316.patch.50f6f650522e@nixpkgs.nixlore.dev>
In-Reply-To: <531316@nixpkgs.nixlore.dev>
References: <531316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531316/commits/50f6f650522e295848ffc68e2d56eeeb790eb769
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d170ff9047a68fcee65fa6b6873eeb458799977)
---
 pkgs/by-name/fi/filebrowser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index a2659354942e..550ab0dc7141 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -22,7 +22,7 @@ let
     hash = "sha256-/X/TztbZDC1hkRL97jkm6Ak8QmKFDMycekLl6NVPS0k=";
   };
 
-  frontend = stdenvNoCC.mkDerivation rec {
+  frontend = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "filebrowser-frontend";
     inherit version src;
 
@@ -36,7 +36,7 @@ let
     ];
 
     pnpmDeps = fetchPnpmDeps {
-      inherit
+      inherit (finalAttrs)
         pname
         version
         src
@@ -55,7 +55,7 @@ let
 
       runHook postInstall
     '';
-  };
+  });
 
 in
 buildGoModule {
