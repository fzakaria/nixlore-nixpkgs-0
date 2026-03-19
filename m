From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_070/100]_localsearch:_3.10.2_=E2=86=92_3.11.0?=
Date: Thu, 19 Mar 2026 11:26:54 +0000
Message-ID: <501286.patch.58f993a8da2c@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/58f993a8da2cf20a4ecfd45f65c00387d81d0bb7
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/localsearch/-/compare/3.10.2...3.11.0
---
 pkgs/by-name/lo/localsearch/package.nix       | 16 +++++---------
 ...racker-landlock-nix-store-permission.patch | 22 +++++++++----------
 2 files changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/lo/localsearch/package.nix b/pkgs/by-name/lo/localsearch/package.nix
index ce66abd31727..98fd11954709 100644
--- a/pkgs/by-name/lo/localsearch/package.nix
+++ b/pkgs/by-name/lo/localsearch/package.nix
@@ -8,7 +8,7 @@
   gettext,
   itstool,
   libxslt,
-  gexiv2,
+  gexiv2_0_16,
   tinysparql,
   meson,
   mesonEmulatorHook,
@@ -27,11 +27,8 @@
   icu,
   json-glib,
   libcue,
-  libexif,
   libgsf,
-  libgudev,
   libgxps,
-  libiptcdata,
   libjpeg,
   libosinfo,
   libpng,
@@ -40,6 +37,7 @@
   libuuid,
   libwebp,
   libxml2,
+  libzip,
   poppler,
   systemd,
   taglib,
@@ -50,11 +48,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "localsearch";
-  version = "3.10.2";
+  version = "3.11.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/localsearch/${lib.versions.majorMinor finalAttrs.version}/localsearch-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tN2JyF12YXEButTsmjNnj2MexQMumIDrQj3OUuh4ooU=";
+    hash = "sha256-xndHYai59KBvaBLxyAeL7i6TfWXjdsPSM4t4mT5fRmY=";
   };
 
   patches = [
@@ -87,17 +85,14 @@ stdenv.mkDerivation (finalAttrs: {
     exempi
     ffmpeg
     giflib
-    gexiv2
+    gexiv2_0_16
     totem-pl-parser
     tinysparql
     icu
     json-glib
     libcue
-    libexif
     libgsf
-    libgudev
     libgxps
-    libiptcdata
     libjpeg
     libosinfo
     libpng
@@ -105,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
     libwebp
     libxml2
+    libzip
     poppler
     taglib
   ]
diff --git a/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch b/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch
index a38e37fa222a..38e6b40a7d01 100644
--- a/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch
+++ b/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch
@@ -1,15 +1,15 @@
 diff --git a/src/common/tracker-landlock.c b/src/common/tracker-landlock.c
-index f26791d73..f03e8ddb9 100644
+index a3f390585..3629107e7 100644
 --- a/src/common/tracker-landlock.c
 +++ b/src/common/tracker-landlock.c
-@@ -185,6 +185,10 @@ gboolean
- tracker_landlock_init (const gchar * const *indexed_folders)
- {
- 	TrackerLandlockRule stock_rules[] = {
+@@ -192,6 +192,10 @@ tracker_landlock_init (const gchar         *executable_name,
+ 		  (LANDLOCK_ACCESS_FS_EXECUTE |
+ 		   LANDLOCK_ACCESS_FS_READ_FILE |
+ 		   LANDLOCK_ACCESS_FS_READ_DIR) },
 +		{ "/nix/store",
-+		 (LANDLOCK_ACCESS_FS_EXECUTE |
-+		  LANDLOCK_ACCESS_FS_READ_FILE |
-+		  LANDLOCK_ACCESS_FS_READ_DIR) },
- 		/* Allow access to the executable itself */
- 		{ LIBEXECDIR "/localsearch-extractor-3",
- 		  LANDLOCK_ACCESS_FS_READ_FILE |
++		  (LANDLOCK_ACCESS_FS_EXECUTE |
++		   LANDLOCK_ACCESS_FS_READ_FILE |
++		   LANDLOCK_ACCESS_FS_READ_DIR) },
+ #if INTPTR_MAX == INT64_MAX
+ 		{ "/usr/lib64",
+ 		  (LANDLOCK_ACCESS_FS_EXECUTE |
