From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catdvi: enable __structuredAttrs, strictDeps
Date: Tue, 14 Jul 2026 16:51:58 +0000
Message-ID: <541871.patch.7d30d4732cd5@nixpkgs.nixlore.dev>
In-Reply-To: <541871@nixpkgs.nixlore.dev>
References: <541871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541871/commits/7d30d4732cd5e39b1861c8cdff1eab2ac0e931a1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catdvi/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/catdvi/package.nix b/pkgs/by-name/ca/catdvi/package.nix
index 7433873ed170..298fff300310 100644
--- a/pkgs/by-name/ca/catdvi/package.nix
+++ b/pkgs/by-name/ca/catdvi/package.nix
@@ -19,6 +19,10 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "catdvi";
   version = "0.14";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = with finalAttrs; "http://downloads.sourceforge.net/catdvi/catdvi-${version}.tar.bz2";
     hash = "sha256-orVQVdQuRXp//OGkA7xRidNi4+J+tkw398LPZ+HX+k8=";
@@ -51,13 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     '') buildPlatformTools
   );
 
-  nativeBuildInputs = [
-    texlive.bin.core
-    texlive.bin.core.dev
-  ];
-
   buildInputs = [
     tex
+    texlive.bin.core
   ];
 
   makeFlags = [
