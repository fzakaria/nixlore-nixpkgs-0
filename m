From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] texpresso: set strictDeps and split to buildInputs
Date: Sun, 12 Apr 2026 09:03:20 +0000
Message-ID: <509216.patch.efda700bc267@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216/commits/efda700bc26762b26938131f22de70aa2938a0b4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been done correctly in the init commit of it (#299168).
---
 pkgs/by-name/te/texpresso/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index ddda76c43b6d..6ee830876cdd 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -33,8 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "LDCC=g++" "LDCC=${stdenv.cc.targetPrefix}c++"
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     makeWrapper
+  ];
+
+  buildInputs = [
     mupdf
     SDL2
     re2c
