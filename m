From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] linja-pi-pu-lukin: use installFonts hook
Date: Mon, 02 Mar 2026 05:54:34 +0000
Message-ID: <495715.patch.4c5ed2cb103c@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/4c5ed2cb103c0fe9c90f56568284b1225b3cf837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linja-pi-pu-lukin/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
index 26d518987fef..b4b94e2253eb 100644
--- a/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
+++ b/pkgs/by-name/li/linja-pi-pu-lukin/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,12 +16,10 @@ stdenvNoCC.mkDerivation {
 
   dontUnpack = true;
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -D $src $out/share/fonts/opentype/linja-pi-pu-lukin.otf
-
-    runHook postInstall
+  preInstall = ''
+    cp $src linja-pi-pu-lukin.otf
   '';
 
   meta = {
