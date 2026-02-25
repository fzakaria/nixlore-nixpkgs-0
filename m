From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncmpcpp: fix build by using boost187
Date: Wed, 25 Feb 2026 18:25:35 +0000
Message-ID: <494110.patch.792e3461cddb@nixpkgs.nixlore.dev>
In-Reply-To: <494110@nixpkgs.nixlore.dev>
References: <494110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494110/commits/792e3461cddb17e72e38cf393505cf8a308c3042
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs:

- https://github.com/NixOS/nixpkgs/issues/485826#issuecomment-3956993602
- https://github.com/ncmpcpp/ncmpcpp/pull/636#issuecomment-3961049181
---
 pkgs/by-name/nc/ncmpcpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncmpcpp/package.nix b/pkgs/by-name/nc/ncmpcpp/package.nix
index b52d07f5a2d4..275e95f68bcc 100644
--- a/pkgs/by-name/nc/ncmpcpp/package.nix
+++ b/pkgs/by-name/nc/ncmpcpp/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  boost,
+  boost187,
   libmpdclient,
   ncurses,
   pkg-config,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature visualizerSupport "fftw")
     (lib.enableFeature clockSupport "clock")
     (lib.withFeature taglibSupport "taglib")
-    (lib.withFeatureAs true "boost" boost.dev)
+    (lib.withFeatureAs true "boost" boost187.dev)
   ];
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    boost187
     libmpdclient
     ncurses
     readline
