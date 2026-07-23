From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-gnutella: disable gui to avoid gtk2
Date: Thu, 23 Jul 2026 15:30:11 +0000
Message-ID: <544900.patch.724df36dbeb4@nixpkgs.nixlore.dev>
In-Reply-To: <544900@nixpkgs.nixlore.dev>
References: <544900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544900/commits/724df36dbeb465000a24ea6ffa223dcdde45daa7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
index c067a96fcbc1..47a64efc280d 100644
--- a/pkgs/by-name/gt/gtk-gnutella/package.nix
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -7,12 +7,10 @@
   gettext,
   pkg-config,
   glib,
-  gtk2,
   libxml2,
   libbfd,
   zlib,
   gnutls,
-  enableGui ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,16 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     libbfd
     libxml2
     zlib
-  ]
-  ++ lib.optionals enableGui [
-    gtk2
   ];
 
   configureScript = "./build.sh";
   configureFlags = [
     "--configure-only"
-  ]
-  ++ lib.optionals (!enableGui) [
     "--topless"
   ];
 
