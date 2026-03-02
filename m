From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl2741-unicode: use installFonts hook
Date: Mon, 02 Mar 2026 05:16:34 +0000
Message-ID: <495708.patch.38759debfb31@nixpkgs.nixlore.dev>
In-Reply-To: <495708@nixpkgs.nixlore.dev>
References: <495708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495708/commits/38759debfb314e58daa4b854c958513d412ddfde
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apl2741-unicode/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ap/apl2741-unicode/package.nix b/pkgs/by-name/ap/apl2741-unicode/package.nix
index de232f9fd2fe..c0a7bf7f5d69 100644
--- a/pkgs/by-name/ap/apl2741-unicode/package.nix
+++ b/pkgs/by-name/ap/apl2741-unicode/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -18,13 +19,7 @@ stdenvNoCC.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/truetype *.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "APL font based on Adrian Smith's IBM Selectric APL2741 golf-ball font";
