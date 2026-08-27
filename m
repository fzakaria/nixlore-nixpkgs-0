From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimagereader: finalAttrs, remove wrapQtAppsHook
Date: Thu, 27 Aug 2026 18:54:27 +0000
Message-ID: <557125.patch.7a083e1fa874@nixpkgs.nixlore.dev>
In-Reply-To: <557125@nixpkgs.nixlore.dev>
References: <557125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557125/commits/7a083e1fa87499b1e6706128f7232495a07a6ec6
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gimagereader/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index b6c8f4741587..a30409b1e380 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -33,20 +33,19 @@
   kdePackages,
   qt6Packages,
   withQt6 ? false,
-  wrapQtAppsHook ? null,
 }:
 
 let
   pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gimagereader";
   version = "5aff249fdc119caa1464af9405259799b4f69d8b";
 
   src = fetchFromGitHub {
     owner = "manisandro";
     repo = "gImageReader";
-    rev = "${version}";
+    rev = "${finalAttrs.version}";
     sha256 = "sha256-xS63iGY1yf0NEnGuss0sme1vSYd2L3sOUd/g8yyPn1k=";
   };
 
@@ -102,9 +101,9 @@ stdenv.mkDerivation rec {
     description = "Simple Gtk/Qt front-end to tesseract-ocr";
     mainProgram = if withQt6 then "gImageReader-qt6" else "gImageReader";
     homepage = "https://github.com/manisandro/gImageReader";
-    changelog = "https://github.com/manisandro/gImageReader/blob/${version}/NEWS";
+    changelog = "https://github.com/manisandro/gImageReader/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ teto ];
     platforms = lib.platforms.linux;
   };
-}
+})
