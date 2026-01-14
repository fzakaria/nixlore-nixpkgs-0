From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp2: remove opt-in python2 support
Date: Wed, 14 Jan 2026 07:37:33 +0000
Message-ID: <479956.patch.f9f1a89e177e@nixpkgs.nixlore.dev>
In-Reply-To: <479956@nixpkgs.nixlore.dev>
References: <479956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479956/commits/f9f1a89e177e91e12149b6eb333d59dff81a4ab7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/2.0/default.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/2.0/default.nix b/pkgs/applications/graphics/gimp/2.0/default.nix
index 5e0d2c2b5851..2ca48d238443 100644
--- a/pkgs/applications/graphics/gimp/2.0/default.nix
+++ b/pkgs/applications/graphics/gimp/2.0/default.nix
@@ -50,13 +50,8 @@
   openexr,
   desktopToDarwinBundle,
   gtk-mac-integration-gtk2,
-  withPython ? false,
-  python2,
 }:
 
-let
-  python = python2.withPackages (pp: [ pp.pygtk ]);
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gimp";
   version = "2.10.38";
@@ -217,11 +212,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libgudev
-  ]
-  ++ lib.optionals withPython [
-    python
-    # Duplicated here because python.withPackages does not expose the dev output with pkg-config files
-    python2.pkgs.pygtk
   ];
 
   # needed by gimp-2.0.pc
@@ -236,8 +226,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-icc-directory=/run/current-system/sw/share/color/icc"
     # fix libdir in pc files (${exec_prefix} needs to be passed verbatim)
     "--libdir=\${exec_prefix}/lib"
-  ]
-  ++ lib.optionals (!withPython) [
     "--disable-python" # depends on Python2 which was EOLed on 2020-01-01
   ];
 
@@ -279,8 +267,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # probably its a good idea to use the same gtk in plugins ?
     gtk = gtk2;
-
-    python2Support = withPython;
   };
 
   meta = {
