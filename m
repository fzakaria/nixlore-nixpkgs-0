From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xournalpp: modernize
Date: Mon, 02 Mar 2026 07:03:43 +0000
Message-ID: <495722.patch.7bc4661b0abc@nixpkgs.nixlore.dev>
In-Reply-To: <495722@nixpkgs.nixlore.dev>
References: <495722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495722/commits/7bc4661b0abc55adb84b0559316c24c6cfa65300
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xournalpp/package.nix | 45 +++++++++++++--------------
 1 file changed, 21 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 56657672070d..37760fc9dff3 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -31,14 +31,14 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xournalpp";
   version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "xournalpp";
     repo = "xournalpp";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AHW3LfGAXoP9F3EJiRgVBQ9NuYdVJrh0cQKSEiG48rc=";
   };
 
@@ -50,26 +50,23 @@ stdenv.mkDerivation rec {
     help2man
   ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-    ]
-    ++ [
-      glib
-      gsettings-desktop-schemas
-      gtk3
-      gtksourceview4
-      librsvg
-      libsndfile
-      libxml2
-      libzip
-      pcre
-      poppler
-      portaudio
-      qpdf
-      zlib
-    ]
-    ++ lib.optional withLua lua5_3;
+  buildInputs = [
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    gtksourceview4
+    librsvg
+    libsndfile
+    libxml2
+    libzip
+    pcre
+    poppler
+    portaudio
+    qpdf
+    zlib
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
+  ++ lib.optional withLua lua5_3;
 
   buildFlags = [ "translations" ];
 
@@ -84,7 +81,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Xournal++ is a handwriting Notetaking software with PDF annotation support";
     homepage = "https://xournalpp.github.io/";
-    changelog = "https://github.com/xournalpp/xournalpp/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/xournalpp/xournalpp/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       iedame
@@ -93,4 +90,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = "xournalpp";
   };
-}
+})
