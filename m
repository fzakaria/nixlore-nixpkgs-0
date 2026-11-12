From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gwyddion: move patches uppwards a bit
Date: Thu, 12 Nov 2026 11:09:14 +0000
Message-ID: <587132.patch.55127f1229f8@nixpkgs.nixlore.dev>
In-Reply-To: <587132@nixpkgs.nixlore.dev>
References: <587132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587132/commits/55127f1229f8a15a70d7a878f06619f87b457f54
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make version bumps that include patches addition / removal have
a diff hunk that includes both changes together. Also, make it
easier for reviewers to spot that a patch is kept as included
when it should have in fact disappear along with the version
bump.
---
 pkgs/by-name/gw/gwyddion/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 08b0dbd696f6..e3ff3d9124d6 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -32,10 +32,17 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "gwyddion";
   version = "2.71";
+
   src = fetchurl {
     url = "mirror://sourceforge/gwyddion/gwyddion-${finalAttrs.version}.tar.xz";
     hash = "sha256-LfchvvzL5NXuK6Vksy5pNB+M4d5jfiBFg4oJotRrXbo=";
   };
+  patches = [
+    # Corrects problems with python support, but should apply cleanly
+    # regardless of whether python support is enabled, and have no effects if
+    # it is disabled.
+    ./codegen.patch
+  ];
 
   nativeBuildInputs = [
     pkg-config
@@ -60,10 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional zlibSupport zlib
   ++ lib.optional libzipSupport libzip;
 
-  # This patch corrects problems with python support, but should apply cleanly
-  # regardless of whether python support is enabled, and have no effects if
-  # it is disabled.
-  patches = [ ./codegen.patch ];
   meta = {
     homepage = "http://gwyddion.net/";
 
