From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] gnome-initial-setup: 50.1 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:01 +0000
Message-ID: <559510.patch.373a8e057cfe@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/373a8e057cfe3b563156142c9bae08d3ec2d3354
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-initial-setup/-/compare/50.1...51.rc
---
 .../gnome-initial-setup/0001-fix-paths.patch  | 36 ++++---------------
 .../gn/gnome-initial-setup/package.nix        |  4 +--
 2 files changed, 9 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch b/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
index f429b4830144..40b8649db98d 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
+++ b/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
@@ -1,32 +1,14 @@
-From 1ae0eca39ba6af27f37e2fe81395b91a2761a408 Mon Sep 17 00:00:00 2001
-Message-Id: <1ae0eca39ba6af27f37e2fe81395b91a2761a408.1600627676.git-series.worldofpeace@protonmail.ch>
-From: WORLDofPEACE <worldofpeace@protonmail.ch>
-Date: Sun, 20 Sep 2020 14:46:59 -0400
-Subject: [PATCH] fix paths
-
----
- gnome-initial-setup/pages/keyboard/cc-input-chooser.c | 6 +++---
- gnome-initial-setup/pages/timezone/tz.h               | 4 ++--
- 3 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/gnome-initial-setup/pages/keyboard/cc-input-chooser.c b/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
-index 196abf6..613d0e5 100644
 --- a/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
 +++ b/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
-@@ -177,9 +177,9 @@ preview_cb (GtkLabel       *label,
- 		return TRUE;
- 
- 	if (variant[0])
--		commandline = g_strdup_printf ("tecla \"%s+%s\"", layout, variant);
-+		commandline = g_strdup_printf ("@tecla@/bin/tecla \"%s+%s\"", layout, variant);
+@@ -185,7 +185,7 @@
  	else
--		commandline = g_strdup_printf ("tecla %s", layout);
-+		commandline = g_strdup_printf ("@tecla@/bin/tecla %s", layout);
- 	g_spawn_command_line_async (commandline, NULL);
- 	g_free (commandline);
+ 		layout_variant = g_strdup (layout);
+ 
+-	argv[0] = "tecla";
++	argv[0] = "@tecla@/bin/tecla";
+ 	argv[1] = layout_variant;
+ 	argv[2] = NULL;
  
-diff --git a/gnome-initial-setup/pages/timezone/tz.h b/gnome-initial-setup/pages/timezone/tz.h
-index a2376f8..5cb7bc9 100644
 --- a/gnome-initial-setup/pages/timezone/tz.h
 +++ b/gnome-initial-setup/pages/timezone/tz.h
 @@ -28,7 +28,7 @@
@@ -38,7 +20,3 @@ index a2376f8..5cb7bc9 100644
  #else
  #  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab"
  #endif
-
-base-commit: 5132e206a6bf81964450561d68473ac015760455
--- 
-git-series 0.9.1
diff --git a/pkgs/by-name/gn/gnome-initial-setup/package.nix b/pkgs/by-name/gn/gnome-initial-setup/package.nix
index 734644ba3fd6..687d9d33bd6f 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/package.nix
+++ b/pkgs/by-name/gn/gnome-initial-setup/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-initial-setup";
-  version = "50.1";
+  version = "51.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-initial-setup/${lib.versions.major finalAttrs.version}/gnome-initial-setup-${finalAttrs.version}.tar.xz";
-    hash = "sha256-su0FI1iW9H9VJJirWrKfVQHmqMQe5kXyqRhiCx3pHmA=";
+    hash = "sha256-EFegQJQGgl6tm1MW3lANnkgHH54V5WC/ourqLhpEgNM=";
   };
 
   patches = [
