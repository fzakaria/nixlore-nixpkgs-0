From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyre-fonts: 2.005 -> 2.501; modernize
Date: Wed, 03 Dec 2025 10:19:55 +0000
Message-ID: <467432.patch.c9d70a11beb6@nixpkgs.nixlore.dev>
In-Reply-To: <467432@nixpkgs.nixlore.dev>
References: <467432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467432/commits/c9d70a11beb68b4b926aa35e6b27304e5d63d501
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyre-fonts/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index aaf2adb8ebe5..5e47fa1305a2 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -4,21 +4,21 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gyre-fonts";
-  version = "2.005";
+  version = "2.501";
 
   src = fetchzip {
-    url = "http://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg-${version}otf.zip";
-    stripRoot = false;
-    hash = "sha256-+6IufuFf+IoLXoZEPlfHUNgRhKrQNBEZ1OwPD9/uOjg=";
+    url = "http://www.gust.org.pl/projects/e-foundry/tex-gyre/whole/tg${
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }otf.zip";
+    hash = "sha256-mRPI/rDsx1vDVItG7h29I7VNPYqgSPqChXS6/gVgfNc=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/truetype
-    cp *.otf $out/share/fonts/truetype
+    install -D --mode=444 --target-directory=$out/share/fonts/opentype *.otf
 
     runHook postInstall
   '';
@@ -37,4 +37,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ bergey ];
   };
-}
+})
