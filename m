From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts-monochrome-emoji: use installFonts hook
Date: Sun, 26 Apr 2026 19:47:00 +0000
Message-ID: <513776.patch.3dbe27922b7b@nixpkgs.nixlore.dev>
In-Reply-To: <513776@nixpkgs.nixlore.dev>
References: <513776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513776/commits/3dbe27922b7b5413e355c1351a681784ee57f313
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switches from sparseCheckout+sourceRoot to rootDir.
---
 .../no/noto-fonts-monochrome-emoji/package.nix      | 13 +++----------
 .../no/noto-fonts-monochrome-emoji/update.sh        |  2 +-
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
index 1cc052beeeee..ec620199afe9 100644
--- a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
+++ b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  rename,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,17 +14,10 @@ stdenvNoCC.mkDerivation {
     repo = "fonts";
     rev = "a73b9ab0a5df191bcfed817159a903911ea7958a";
     hash = "sha256-qVFU4uZius8oFPJCIL9ek2YdS3jru5mmTHp2L9RIXfg=";
-    sparseCheckout = [ "ofl/notoemoji" ];
+    rootDir = "ofl/notoemoji";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/fonts/noto ofl/notoemoji/*.ttf
-    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/noto/*
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru.updateScript = ./update.sh;
 
diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh b/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh
index 0ae7aa875cf6..8af03501e941 100755
--- a/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh
+++ b/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh
@@ -18,7 +18,7 @@ newhash=$(nix-prefetch "{ stdenv, fetchurl }: stdenv.mkDerivation {
     owner = \"google\";
     repo = \"fonts\";
     rev = \"$newrev\";
-    sparseCheckout = [ \"ofl/notoemoji\" ];
+    rootDir = \"ofl/notoemoji\";
   };
 }")
 
