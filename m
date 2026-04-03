From: "Luytan" <luytan@khora.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: preserve upstream filenames
Date: Fri, 03 Apr 2026 19:57:48 +0000
Message-ID: <506383.patch.b808848f77ec@nixpkgs.nixlore.dev>
In-Reply-To: <506383@nixpkgs.nixlore.dev>
References: <506383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506383/commits/b808848f77ec6d406f1daf21c7607bc8a5fea804
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index bb736cfbf9a0..f1116b634bcc 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  rename,
   unstableGitUpdater,
 }:
 stdenvNoCC.mkDerivation {
@@ -17,12 +16,9 @@ stdenvNoCC.mkDerivation {
     sparseCheckout = [ "variablefont" ];
   };
 
-  nativeBuildInputs = [ rename ];
-
   installPhase = ''
     runHook preInstall
 
-    rename 's/\[FILL,GRAD,opsz,wght\]//g' variablefont/*
     install -Dm755 variablefont/*.ttf -t $out/share/fonts/TTF
     install -Dm755 variablefont/*.woff2 -t $out/share/fonts/woff2
 
