From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] shabnam-fonts: use installFonts hook
Date: Mon, 02 Mar 2026 05:54:23 +0000
Message-ID: <495715.patch.bca421cab4f5@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/bca421cab4f5848cb7a2e63e1d3cdee1133f747c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shabnam-fonts/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shabnam-fonts/package.nix b/pkgs/by-name/sh/shabnam-fonts/package.nix
index 2e85acf12fbe..2f6ac36a6c34 100644
--- a/pkgs/by-name/sh/shabnam-fonts/package.nix
+++ b/pkgs/by-name/sh/shabnam-fonts/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,13 +16,9 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-H03GTKRVPiwU4edkr4x5upW4JCy6320Lo+cKK9FRMQs=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/shabnam-fonts {} \;
-
-    runHook postInstall
-  '';
+  dontInstallWebfonts = true;
 
   meta = {
     homepage = "https://github.com/rastikerdar/shabnam-font";
