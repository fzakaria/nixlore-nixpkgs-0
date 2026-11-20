From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsettings-desktop-schemas: enable structuredAttrs, use finalAttrs
Date: Fri, 20 Nov 2026 23:56:14 +0000
Message-ID: <591077.patch.89e0044e6ecc@nixpkgs.nixlore.dev>
In-Reply-To: <591077@nixpkgs.nixlore.dev>
References: <591077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591077/commits/89e0044e6ecc1708774f932127b1ef5986bf32d4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsettings-desktop-schemas/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix b/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
index 5775054e8e3b..aa85c61b6338 100644
--- a/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
+++ b/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
@@ -15,12 +15,12 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gsettings-desktop-schemas";
   version = "51.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gsettings-desktop-schemas/${lib.versions.major version}/gsettings-desktop-schemas-${version}.tar.xz";
+    url = "mirror://gnome/sources/gsettings-desktop-schemas/${lib.versions.major finalAttrs.version}/gsettings-desktop-schemas-${finalAttrs.version}.tar.xz";
     hash = "sha256-HiQZpfIdJsMksorhwA4p6Rdei1lv/zhaBMIXKzZlIiY=";
   };
 
@@ -62,14 +62,16 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gsettings-desktop-schemas";
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas";
     description = "Collection of GSettings schemas for settings shared by various components of a desktop";
     license = lib.licenses.lgpl21Plus;
     teams = [ lib.teams.gnome ];
   };
-}
+})
