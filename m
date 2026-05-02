From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanji-stroke-order-font: use installFonts
Date: Sat, 02 May 2026 05:05:30 +0000
Message-ID: <515748.patch.34c6b6486977@nixpkgs.nixlore.dev>
In-Reply-To: <515748@nixpkgs.nixlore.dev>
References: <515748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515748/commits/34c6b6486977f7b8ca91c22e4d94c6403d903323
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanji-stroke-order-font/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kanji-stroke-order-font/package.nix b/pkgs/by-name/ka/kanji-stroke-order-font/package.nix
index 842fc3ebb944..e33bac6c9e31 100644
--- a/pkgs/by-name/ka/kanji-stroke-order-font/package.nix
+++ b/pkgs/by-name/ka/kanji-stroke-order-font/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -17,10 +18,11 @@ stdenv.mkDerivation {
     hash = "sha256-6mw72eoRIGzG2IoVnPo1G0i2Z2Ot8Q/WjaJ8tNDQbMk=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 *.ttf -t $out/share/fonts/${font}
     install -Dm644 *.txt -t $out/share/doc/${font}
     install -Dm644 *.pdf -t $out/share/doc/${font}
 
