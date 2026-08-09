From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] gigedit: drop gtkmm2 dependency, use gtkmm3
Date: Sun, 09 Aug 2026 15:06:51 +0000
Message-ID: <550819.patch.3828117f53d8@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/3828117f53d82c09dd7c06e9838c9a4ee70d327d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 is deprecated.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/gi/gigedit/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gigedit/package.nix b/pkgs/by-name/gi/gigedit/package.nix
index e2d69f0f8cf7..a130f0d085a6 100644
--- a/pkgs/by-name/gi/gigedit/package.nix
+++ b/pkgs/by-name/gi/gigedit/package.nix
@@ -10,17 +10,13 @@
   which,
   docbook_xml_dtd_45,
   docbook_xsl,
-  gtkmm2,
-  pangomm_2_42,
+  gtkmm3,
   libgig,
   libsndfile,
   libxslt,
   linuxsampler,
 }:
 
-let
-  gtkmm2_with_pango242 = gtkmm2.override { pangomm = pangomm_2_42; };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gigedit";
   version = "1.2.1";
@@ -44,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     docbook_xml_dtd_45
     docbook_xsl
-    gtkmm2_with_pango242
+    gtkmm3
     libgig
     libsndfile
     libxslt
