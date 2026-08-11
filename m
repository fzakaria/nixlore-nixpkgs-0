From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libgpod: drop monoSupport
Date: Tue, 11 Aug 2026 00:01:46 +0000
Message-ID: <551309.patch.a87c659a354f@nixpkgs.nixlore.dev>
In-Reply-To: <551309@nixpkgs.nixlore.dev>
References: <551309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551309/commits/a87c659a354fae022e1b1693b4e6c8f2251ea91c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgpod's mono support requires gtk-sharp-2_0, which is being removed as
part of the gtk 2 removal in Nixpkgs. thus, we remove it.
---
 pkgs/by-name/li/libgpod/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libgpod/package.nix b/pkgs/by-name/li/libgpod/package.nix
index 86d1dded32f0..59b2c368a501 100644
--- a/pkgs/by-name/li/libgpod/package.nix
+++ b/pkgs/by-name/li/libgpod/package.nix
@@ -15,10 +15,7 @@
   gdk-pixbuf,
   taglib,
   libimobiledevice,
-  monoSupport ? false,
-  mono,
   udevCheckHook,
-  gtk-sharp-2_0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,10 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-hal"
     "--enable-udev"
     "--with-udev-dir=${placeholder "out"}/lib/udev"
-  ]
-  ++ lib.optionals monoSupport [ "--with-mono" ];
-
-  dontStrip = monoSupport;
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -72,16 +66,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (with perlPackages; [
     perl
     XMLParser
-  ])
-  ++ lib.optional monoSupport mono;
+  ]);
 
   buildInputs = [
     libxml2
     sg3_utils
     sqlite
     taglib
-  ]
-  ++ lib.optional monoSupport gtk-sharp-2_0;
+  ];
 
   propagatedBuildInputs = [
     gdk-pixbuf
