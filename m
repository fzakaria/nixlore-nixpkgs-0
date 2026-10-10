From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geeqie: 2.9 -> 3.3
Date: Sat, 10 Oct 2026 21:25:03 +0000
Message-ID: <572606.patch.91f99c55e54c@nixpkgs.nixlore.dev>
In-Reply-To: <572606@nixpkgs.nixlore.dev>
References: <572606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572606/commits/91f99c55e54ceeadff23e2505c20c2a9813014c9
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/ge/geeqie/package.nix   | 35 +++++++++++++++++-----------
 2 files changed, 23 insertions(+), 14 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 28300ed680d5..703b7853d9b8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -50,6 +50,8 @@
   Callers that verify messages must now set `allowed_signature_methods` per message or configure `@Net::OAuth::ALLOWED_SIGNATURE_METHODS`; `verify` otherwise throws an exception.
   See the [upstream changelog](https://metacpan.org/dist/Net-OAuth/changes) for details.
 
+- `geeqie` has been updated to 3.3, which ports it from GTK3 to GTK4. All `--action` command-line parameters have changed and some default shortcuts now follow GNOME conventions. On first start, shortcuts and `geeqierc.xml` are converted one way, and the old file is kept as a backup. Standalone collection windows were removed in 3.2. See the [upstream NEWS](https://github.com/BestImageViewer/geeqie/blob/v3.3/NEWS).
+
 - []{#x86_64-darwin-26.11}
 
   Support for `x86_64-darwin` has been dropped, due to Apple’s deprecation of the platform and limited build infrastructure and developer time.
diff --git a/pkgs/by-name/ge/geeqie/package.nix b/pkgs/by-name/ge/geeqie/package.nix
index c0a945cc229a..cd9e7deaa34a 100644
--- a/pkgs/by-name/ge/geeqie/package.nix
+++ b/pkgs/by-name/ge/geeqie/package.nix
@@ -7,23 +7,22 @@
   ninja,
   xxd,
   gettext,
-  intltool,
-  gtk3,
+  gtk4,
   lcms2,
   exiv2,
-  libchamplain_libsoup3,
-  clutter-gtk,
   ffmpegthumbnailer,
   fbida,
   libarchive,
   djvulibre,
   libheif,
+  libshumate,
+  libspelling,
+  ffmpeg-headless,
   openjpeg,
   libjxl,
   libraw,
   lua5_3,
   poppler,
-  gspell,
   libtiff,
   libwebp,
   gphoto2,
@@ -32,7 +31,7 @@
   exiftool,
   zenity,
   libnotify,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   doxygen,
   nix-update-script,
   openexr,
@@ -41,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geeqie";
-  version = "2.9";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "BestImageViewer";
     repo = "geeqie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6g1aBeQUy9+WMlikAqvlb0NcCT7h0qgBRSsCOdRiZ/E=";
+    hash = "sha256-VS+/K7DBYXh3n39cEG/mODbWmyAzrm6l9zCfSmkNqpM=";
   };
 
   postPatch = ''
@@ -57,8 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     gettext
-    intltool
-    wrapGAppsHook3
+    wrapGAppsHook4
     doxygen
     meson
     ninja
@@ -66,22 +64,22 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
     lcms2
     exiv2
-    libchamplain_libsoup3
-    clutter-gtk
     ffmpegthumbnailer
     fbida
     libarchive
     djvulibre
     libheif
+    libshumate
+    libspelling
+    ffmpeg-headless
     openjpeg
     libjxl
     libraw
     lua5_3
     poppler
-    gspell
     libtiff
     libwebp
     openexr
@@ -149,6 +147,15 @@ stdenv.mkDerivation (finalAttrs: {
             lcms2
           ]
         }:$PATH'
+        # Sets file mtime to the Exif.Image.DateTime of the file.
+        sed -i $out/lib/geeqie/geeqie-exif-datetime-to-file \
+            -e '1 a export PATH=${
+              lib.makeBinPath [
+                zenity
+                exiv2
+                exiftool
+              ]
+            }:$PATH'
   '';
 
   enableParallelBuilding = true;
