From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calf: don't build gtk2 gui
Date: Thu, 23 Jul 2026 00:28:10 +0000
Message-ID: <544722.patch.b96d14846006@nixpkgs.nixlore.dev>
In-Reply-To: <544722@nixpkgs.nixlore.dev>
References: <544722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544722/commits/b96d14846006c0b162389896c2507a870a27b6f0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calf is used to provide audio effects when part of other programs, but
also has its own gtk2-based gui. as we reduce the usage of the
long-deprecated gtk2, we drop the gui part of calf as well.
---
 pkgs/by-name/ca/calf/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
index 8a5635f2c8ef..63f5a6de9b7e 100644
--- a/pkgs/by-name/ca/calf/package.nix
+++ b/pkgs/by-name/ca/calf/package.nix
@@ -1,15 +1,11 @@
 {
   lib,
   stdenv,
-  cairo,
   expat,
   fftwSinglePrec,
   fluidsynth,
-  glib,
-  gtk2,
   libjack2,
   ladspa-header,
-  gnome2,
   lv2,
   pkg-config,
   fetchFromGitHub,
@@ -33,21 +29,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  cmakeFlags = [ (lib.cmakeBool "WANT_GUI" false) ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
   buildInputs = [
-    cairo
     expat
     fftwSinglePrec
     fluidsynth
-    glib
-    gtk2
     libjack2
     ladspa-header
-    gnome2.libglade
     lv2
   ];
 
