From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grig: drop
Date: Fri, 14 Aug 2026 00:50:26 +0000
Message-ID: <552486.patch.93c1f4ba8826@nixpkgs.nixlore.dev>
In-Reply-To: <552486@nixpkgs.nixlore.dev>
References: <552486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552486/commits/93c1f4ba8826502130f29fd9fe0ab7d8becb11cc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grig depends on the deprecated gtk 2 engine, which is being removed from
nixpkgs. debian dropped it for similar reasons. while upstream appears
to be maintained, an issue about porting to gtk 3 has been open since
early 2023, with the last major code contributions to that effort being
around the same time. the maintainer said in may 2026 that they don't
have the capacity to do new development, mostly just maintenance, so
unfortunately it seems unlikely that this will change in the near
future.
---
 .../grig/0001-Fix-grig-for-hamlib-4.6.2.patch | 34 ------------
 pkgs/by-name/gr/grig/package.nix              | 53 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch
 delete mode 100644 pkgs/by-name/gr/grig/package.nix

diff --git a/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch b/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch
deleted file mode 100644
index 5c754660bef1..000000000000
--- a/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/src/rig-selector.c b/src/rig-selector.c
-index 425d41a..e040c0e 100644
---- a/src/rig-selector.c
-+++ b/src/rig-selector.c
-@@ -46,7 +46,7 @@ static void add     (GtkWidget *, gpointer);
- static void delete  (GtkWidget *, gpointer);
- static void edit    (GtkWidget *, gpointer);
- static void cancel  (GtkWidget *, gpointer);
--static void connect (GtkWidget *, gpointer);
-+static void connectrig (GtkWidget *, gpointer);
- static void selection_changed (GtkTreeSelection *sel, gpointer data);
- 
- static void render_civ (GtkTreeViewColumn *col,
-@@ -191,7 +191,7 @@ rig_selector_execute ()
-     g_signal_connect (G_OBJECT (cancbut), "clicked",
-                       G_CALLBACK (cancel), window);
-     g_signal_connect (G_OBJECT (conbut), "clicked",
--                      G_CALLBACK (connect), window);
-+                      G_CALLBACK (connectrig), window);
-     g_signal_connect (G_OBJECT (delbut), "clicked",
-                       G_CALLBACK (delete), NULL);
-     g_signal_connect (G_OBJECT (newbut), "clicked",
-@@ -439,7 +439,7 @@ static void cancel (GtkWidget *button, gpointer window)
-  * simply destroys the rig selector window and whereby control is returned
-  * to the main() function.
-  */
--static void connect (GtkWidget *button, gpointer window)
-+static void connectrig (GtkWidget *button, gpointer window)
- {
-     
-     
--- 
-2.47.0
-
diff --git a/pkgs/by-name/gr/grig/package.nix b/pkgs/by-name/gr/grig/package.nix
deleted file mode 100644
index b1b250723845..000000000000
--- a/pkgs/by-name/gr/grig/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  wrapGAppsHook3,
-  gtk2,
-  hamlib_4,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "grig";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "fillods";
-    repo = "grig";
-    rev = "GRIG-${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    sha256 = "sha256-OgIgHW9NMW/xSSti3naIR8AQWUtNSv5bYdOcObStBlM=";
-  };
-
-  patches = [
-    # https://github.com/fillods/grig/issues/22
-    ./0001-Fix-grig-for-hamlib-4.6.2.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    hamlib_4
-    gtk2
-  ];
-
-  meta = {
-    description = "Simple Ham Radio control (CAT) program based on Hamlib";
-    mainProgram = "grig";
-    longDescription = ''
-      Grig is a graphical user interface for the Ham Radio Control Libraries.
-      It is intended to be simple and generic, presenting the user with the
-      same interface regardless of which radio they use.
-    '';
-    homepage = "https://groundstation.sourceforge.net/grig/";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      mafo
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d2ebe0f946ff..2ce1b3ab7c1f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1051,6 +1051,7 @@ mapAliases {
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   graphite-gtk-theme = throw "'graphite-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  grig = throw "'grig' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-14
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grip = throw "'grip' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-30
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
