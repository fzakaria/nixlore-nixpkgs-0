From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] gnome-calculator: 50.0 -> 51.rc
Date: Thu, 03 Sep 2026 11:48:53 +0000
Message-ID: <559510.patch.98694b128f76@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/98694b128f76c20540c4d6e1dabcc401069f9f17
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-calculator/-/compare/50.0...51.rc
---
 pkgs/by-name/gn/gnome-calculator/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-calculator/package.nix b/pkgs/by-name/gn/gnome-calculator/package.nix
index e896adf76eed..c743f41f7f99 100644
--- a/pkgs/by-name/gn/gnome-calculator/package.nix
+++ b/pkgs/by-name/gn/gnome-calculator/package.nix
@@ -9,7 +9,6 @@
   gettext,
   itstool,
   fetchurl,
-  fetchpatch,
   pkg-config,
   libxml2,
   gtk4,
@@ -29,21 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-calculator";
-  version = "50.0";
+  version = "51.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-calculator/${lib.versions.major finalAttrs.version}/gnome-calculator-${finalAttrs.version}.tar.xz";
-    hash = "sha256-gFPWiRVl6IKHS2XB21HFvzEABet4i4usNUY5B0M1CpA=";
+    hash = "sha256-24CgNXkGQubxslylG8ZMyi7rGqXHZg/UwTJaorvKHYE=";
   };
 
-  patches = [
-    # Fix tests with GNU MPC 1.4.0
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-calculator/-/commit/c9bf69ce3688390a584ca7571ea5fcda5aea8863.patch";
-      hash = "sha256-FoV6SUprVdNcRORpoi+bNMTjzMM8bmXuze+6C9lqF8E=";
-    })
-  ];
-
   nativeBuildInputs = [
     appstream
     blueprint-compiler
