From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] megapixels: 1.8.3 -> 2.0.0
Date: Tue, 18 Nov 2025 17:59:44 +0000
Message-ID: <462954.patch.effd26906266@nixpkgs.nixlore.dev>
In-Reply-To: <462954@nixpkgs.nixlore.dev>
References: <462954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462954/commits/effd269062661634a0de5805cef748b88ab377ad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/megapixels-org/Megapixels/-/compare/1.8.3...2.0.0

Changelog: https://gitlab.com/megapixels-org/Megapixels/-/tags/2.0.0
---
 pkgs/by-name/me/megapixels/package.nix        | 22 ++++++++++++-------
 ...rs-in-NixOS-specific-global-location.patch | 22 ++++++++++---------
 2 files changed, 26 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
index 2bc12b537c87..31d55d2dcd30 100644
--- a/pkgs/by-name/me/megapixels/package.nix
+++ b/pkgs/by-name/me/megapixels/package.nix
@@ -9,7 +9,10 @@
   wrapGAppsHook4,
   feedbackd,
   gtk4,
+  libdng,
   libepoxy,
+  libmegapixels,
+  libpulseaudio,
   xorg,
   zbar,
   tiffSupport ? true,
@@ -38,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "megapixels";
-  version = "1.8.3";
+  version = "2.0.0";
 
   src = fetchFromGitLab {
     owner = "megapixels-org";
     repo = "Megapixels";
-    rev = finalAttrs.version;
-    hash = "sha256-ZXr0gmO72zKHwORn4p8zKuGcdICvb5+L/Q9d/ty8zwA=";
+    tag = finalAttrs.version;
+    hash = "sha256-tuAMp92166WZJfGIEzEWal9BExzQJoYodd2uZHhqEuQ=";
   };
 
   nativeBuildInputs = [
@@ -58,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     feedbackd
     gtk4
+    libdng
     libepoxy
+    libmegapixels
+    libpulseaudio
     xorg.libXrandr
     zbar
   ];
@@ -81,16 +87,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  meta = with lib; {
+  meta = {
     description = "GTK4 camera application that knows how to deal with the media request api";
     homepage = "https://gitlab.com/megapixels-org/Megapixels";
-    changelog = "https://gitlab.com/megapixels-org/Megapixels/-/tags/${finalAttrs.version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [
+    changelog = "https://gitlab.com/megapixels-org/Megapixels/-/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
       dotlambda
       Luflosi
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "megapixels";
   };
 })
diff --git a/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch b/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch
index 85320316de02..160eae14790d 100644
--- a/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch
+++ b/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch
@@ -1,27 +1,29 @@
+diff --git a/src/process_pipeline.c b/src/process_pipeline.c
+index 4b37afb..81e5252 100644
 --- a/src/process_pipeline.c
 +++ b/src/process_pipeline.c
-@@ -179,10 +179,10 @@ mp_process_find_all_processors(GtkListStore *store)
+@@ -91,10 +91,10 @@ mp_process_find_all_processors(GtkListStore *store)
                          store, &iter, 0, buffer, 1, "(built-in) postprocess.sh", -1);
          }
  
 -        // Find extra packaged postprocessor scripts
 -        // These should be packaged in
 -        // /usr/share/megapixels/postprocessor.d/executable
--        sprintf(buffer, "%s/megapixels/postprocessor.d", DATADIR);
+-        snprintf(buffer, sizeof(buffer), "%s/megapixels/postprocessor.d", DATADIR);
 +        // Find extra system postprocessor scripts
 +        // These should be accessible in
 +        // /run/current-system/sw/share/megapixels/postprocessor.d/executable
-+        sprintf(buffer, "/run/current-system/sw/share/megapixels/postprocessor.d");
++        snprintf(buffer, sizeof(buffer), "/run/current-system/sw/share/megapixels/postprocessor.d");
          DIR *d;
          struct dirent *dir;
          d = opendir(buffer);
-@@ -192,8 +192,7 @@ mp_process_find_all_processors(GtkListStore *store)
-                                 continue;
+@@ -105,8 +105,7 @@ mp_process_find_all_processors(GtkListStore *store)
                          }
-                         sprintf(buffer,
--                                "%s/megapixels/postprocessor.d/%s",
--                                DATADIR,
-+                                "/run/current-system/sw/share/megapixels/postprocessor.d/%s",
-                                 dir->d_name);
+                         snprintf(buffer,
+ 				 sizeof(buffer),
+-                                 "%s/megapixels/postprocessor.d/%s",
+-                                 DATADIR,
++                                 "/run/current-system/sw/share/megapixels/postprocessor.d/%s",
+                                  dir->d_name);
                          gtk_list_store_insert(store, &iter, -1);
                          gtk_list_store_set(
