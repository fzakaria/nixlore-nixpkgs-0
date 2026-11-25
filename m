From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] setroot: 2.0.2 -> 2.0.4
Date: Wed, 25 Nov 2026 03:44:59 +0000
Message-ID: <592806.patch.f6022ca11064@nixpkgs.nixlore.dev>
In-Reply-To: <592806@nixpkgs.nixlore.dev>
References: <592806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592806/commits/f6022ca11064a41671d18de9790961cdc464fdf6
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pkg-config patch is included upstream since 2.0.3.

Assisted-by: Claude Code
---
 pkgs/by-name/se/setroot/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/se/setroot/package.nix b/pkgs/by-name/se/setroot/package.nix
index 65d4e248c1d0..3b9560da0371 100644
--- a/pkgs/by-name/se/setroot/package.nix
+++ b/pkgs/by-name/se/setroot/package.nix
@@ -5,29 +5,21 @@
   libx11,
   imlib2,
   pkg-config,
-  fetchpatch,
   enableXinerama ? true,
   libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.0.2";
+  version = "2.0.4";
   pname = "setroot";
 
   src = fetchFromGitHub {
     owner = "ttzhou";
     repo = "setroot";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0w95828v0splk7bj5kfacp4pq6wxpyamvyjmahyvn5hc3ycq21mq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kYxBZy1SZkHSwOXbA+zS3x4khOs5xgO3cJp+duxYsVY=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/ttzhou/setroot/commit/d8ff8edd7d7594d276d741186bf9ccf0bce30277.patch";
-      sha256 = "sha256-e0iMSpiOmTOpQnp599fjH2UCPU4Oq1VKXcVypVoR9hw=";
-    })
-  ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -43,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Simple X background setter inspired by imlibsetroot and feh";
     homepage = "https://github.com/ttzhou/setroot";
+    changelog = "https://github.com/ttzhou/setroot/blob/${finalAttrs.src.tag}/CHANGELOG.asciidoc";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.unix;
