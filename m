From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evilwm: switch to finalAttrs, use strictDeps and structuredAttrs, move args out of top-level
Date: Mon, 13 Apr 2026 14:27:15 +0000
Message-ID: <509588.patch.a528096b5506@nixpkgs.nixlore.dev>
In-Reply-To: <509588@nixpkgs.nixlore.dev>
References: <509588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509588/commits/a528096b5506a0a95f82ca694910eb9666633051
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../window-managers/evilwm/default.nix          | 17 ++++++++++-------
 pkgs/top-level/all-packages.nix                 |  4 +---
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index 11bbebb5dcd6..0aee1d84b74f 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -7,16 +7,19 @@
   libxrandr,
   libxrender,
   xorgproto,
-  patches ? [ ],
+  config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "evilwm";
   version = "1.5";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://www.6809.org.uk/evilwm/evilwm-${version}.tar.gz";
-    sha256 = "sha256-YQSFJBPm1QZpNh3K3aWiXTnisrDJWmOEAiyQWVeidA8=";
+    url = "https://www.6809.org.uk/evilwm/evilwm-${finalAttrs.version}.tar.gz";
+    hash = "sha256-YQSFJBPm1QZpNh3K3aWiXTnisrDJWmOEAiyQWVeidA8=";
   };
 
   buildInputs = [
@@ -33,8 +36,8 @@ stdenv.mkDerivation rec {
       --replace "CC = gcc" "#CC = gcc"
   '';
 
-  # Allow users set their own list of patches
-  inherit patches;
+  # Allow users to set their own list of patches
+  patches = config.evilwm.patches or [ ];
 
   meta = {
     homepage = "http://www.6809.org.uk/evilwm/";
@@ -49,4 +52,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     mainProgram = "evilwm";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79f255ec1773..191d69b1e3f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8508,9 +8508,7 @@ with pkgs;
 
   drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { withWayland = true; };
 
-  evilwm = callPackage ../applications/window-managers/evilwm {
-    patches = config.evilwm.patches or [ ];
-  };
+  evilwm = callPackage ../applications/window-managers/evilwm { };
 
   eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse { });
 
