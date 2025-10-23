From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] twemoji-color-font: improve phases
Date: Thu, 23 Oct 2025 09:23:46 +0000
Message-ID: <454833.patch.1b60052baee2@nixpkgs.nixlore.dev>
In-Reply-To: <454833@nixpkgs.nixlore.dev>
References: <454833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454833/commits/1b60052baee28c92a5079e4bd060dca33d6cf017
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `dontBuild` is redundant, there's no Makefile in the source
- run pre- and postInstall hooks
---
 pkgs/by-name/tw/twemoji-color-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twemoji-color-font/package.nix b/pkgs/by-name/tw/twemoji-color-font/package.nix
index de84e1d07c88..c4d9048f3ec5 100644
--- a/pkgs/by-name/tw/twemoji-color-font/package.nix
+++ b/pkgs/by-name/tw/twemoji-color-font/package.nix
@@ -15,11 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Xy6Lkm340ldm9ssQWn/eRFIJ5kyhYaXPNy/Y/9vUt40=";
   };
 
-  dontBuild = true;
-
   installPhase = ''
+    runHook preInstall
     install -Dm755 TwitterColorEmoji-SVGinOT.ttf $out/share/fonts/truetype/TwitterColorEmoji-SVGinOT.ttf
     install -Dm644 fontconfig/46-twemoji-color.conf $out/etc/fonts/conf.d/46-twemoji-color.conf
+    runHook postInstall
   '';
 
   meta = with lib; {
