From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] shortwave: 5.0.0 -> 5.1.0
Date: Sat, 14 Mar 2026 19:47:21 +0000
Message-ID: <499900.patch.75e92bc553fc@nixpkgs.nixlore.dev>
In-Reply-To: <499900@nixpkgs.nixlore.dev>
References: <499900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499900/commits/75e92bc553fc223c77cd973d9eee1e104f9ce61d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shortwave/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shortwave/package.nix b/pkgs/by-name/sh/shortwave/package.nix
index bb04da0af671..95df5b9cac5f 100644
--- a/pkgs/by-name/sh/shortwave/package.nix
+++ b/pkgs/by-name/sh/shortwave/package.nix
@@ -20,27 +20,29 @@
   rustc,
   sqlite,
   wrapGAppsHook4,
+  libglycin-gtk4,
   libshumate,
   libseccomp,
+  libxml2,
   lcms2,
   nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "shortwave";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "Shortwave";
     rev = version;
-    sha256 = "sha256-MbkfbpX2av/o+wC1pORHfaLXnchEIFmhQ5mqPuMElak=";
+    hash = "sha256-MiaozChp5QF/Q0fCTCgnyGJLyIftTkMAbmfRQ/73QP8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-DBWg9Xss1ChbPyI3MiN7eTXhSUG37ZaYS/HFxou9d/w=";
+    hash = "sha256-v6aphHunZrXPiuKRFT+EcWJySmQOOT433ST+m8j1z4w=";
   };
 
   nativeBuildInputs = [
@@ -63,10 +65,12 @@ stdenv.mkDerivation rec {
     glib
     gtk4
     libadwaita
+    libglycin-gtk4
     openssl
     sqlite
     libshumate
     libseccomp
+    libxml2
     lcms2
   ]
   ++ (with gst_all_1; [
