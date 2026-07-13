From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] muse-sounds-manager: remove `unzip` dependency
Date: Mon, 13 Jul 2026 01:22:21 +0000
Message-ID: <541275.patch.0df153bfc769@nixpkgs.nixlore.dev>
In-Reply-To: <541275@nixpkgs.nixlore.dev>
References: <541275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541275/commits/0df153bfc7692c61998739ba99d8c5e8b259d995
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://support.musehub.com/en/articles/15070607-changelog#h_ea774a6174
---
 pkgs/by-name/mu/muse-sounds-manager/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 6d6b7816e605..cc85d539d1a3 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -13,9 +13,7 @@
   libice,
   libsm,
   openssl,
-  unzip,
   xdg-utils,
-  makeWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    makeWrapper
   ];
 
   buildInputs = [
@@ -64,8 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     ln -s ${xdg-utils}/bin/xdg-open $out/bin/open
-    wrapProgram $out/bin/muse-sounds-manager \
-      --prefix PATH : ${lib.makeBinPath [ unzip ]}
   '';
 
   dontStrip = true;
