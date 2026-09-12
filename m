From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dejavu-fonts: use installFonts
Date: Sat, 12 Sep 2026 23:49:42 +0000
Message-ID: <562717.patch.27129d15bc1a@nixpkgs.nixlore.dev>
In-Reply-To: <562717@nixpkgs.nixlore.dev>
References: <562717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562717/commits/27129d15bc1a9b98dd929f9e03f43a9e550b68ac
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dejavu-fonts/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix
index 12d35f592a18..8790b49dc8eb 100644
--- a/pkgs/data/fonts/dejavu-fonts/default.nix
+++ b/pkgs/data/fonts/dejavu-fonts/default.nix
@@ -5,6 +5,7 @@
   fontforge,
   perl,
   perlPackages,
+  installFonts,
 }:
 
 let
@@ -38,6 +39,7 @@ let
       perl
       perlPackages.IOString
       perlPackages.FontTTF
+      installFonts
     ];
 
     src = fetchFromGitHub {
@@ -51,7 +53,7 @@ let
 
     preBuild = "patchShebangs scripts";
 
-    installPhase = "install -m444 -Dt $out/share/fonts/truetype build/*.ttf";
+    installPhase = "runHook preInstall";
 
     inherit meta;
   };
