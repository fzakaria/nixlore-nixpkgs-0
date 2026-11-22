From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] shelfmark: use --subpackage in updateScript
Date: Sun, 22 Nov 2026 23:05:50 +0000
Message-ID: <591897.patch.ab45aa3e4bca@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/ab45aa3e4bca18b76fcfa36b00e0cd1a65bfb5d6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sh/shelfmark/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index a583b13ccdb4..92407d2e8e5f 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -8,7 +8,6 @@
   makeWrapper,
   nixosTests,
   unrar-free,
-  _experimental-update-script-combinators,
 }:
 
 let
@@ -110,15 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (nixosTests) shelfmark;
     };
 
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (nix-update-script {
-        extraArgs = [
-          "--subpackage=frontend"
-          "--version=skip"
-        ];
-      })
-    ];
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
   };
 
   meta = {
