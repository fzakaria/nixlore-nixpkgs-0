From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/67] gtk-engine-murrine: remove
Date: Wed, 22 Jul 2026 15:58:07 +0000
Message-ID: <544598.patch.7269a8b61908@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/7269a8b61908fde8bf1571208215b91dcb8110b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on GTK2, which is being removed. Last change upstream in 2016
and the repo there is archived.

https://gitlab.gnome.org/Archive/murrine
---
 .../missing-prototypes.diff                   | 33 -----------------
 .../by-name/gt/gtk-engine-murrine/package.nix | 37 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff
 delete mode 100644 pkgs/by-name/gt/gtk-engine-murrine/package.nix

diff --git a/pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff b/pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff
deleted file mode 100644
index 4fb936bcc0b3..000000000000
--- a/pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/src/murrine_rc_style.h b/src/murrine_rc_style.h
-index 8e3d7a8..2823e7a 100644
---- a/src/murrine_rc_style.h
-+++ b/src/murrine_rc_style.h
-@@ -154,5 +154,6 @@ struct _MurrineRcStyleClass
- };
- 
- GType murrine_rc_style_get_type	(void);
-+void murrine_rc_style_register_types (GTypeModule *module);
- 
- #endif /* MURRINE_RC_STYLE_H */
-diff --git a/src/murrine_style.h b/src/murrine_style.h
-index 33ae51c..1646e6d 100644
---- a/src/murrine_style.h
-+++ b/src/murrine_style.h
-@@ -102,5 +102,6 @@ struct _MurrineStyleClass
- };
- 
- GType murrine_style_get_type (void);
-+void murrine_style_register_types (GTypeModule *module);
- 
- #endif /* MURRINE_STYLE_H */
-diff --git a/src/support.h b/src/support.h
-index e141067..4bf824e 100644
---- a/src/support.h
-+++ b/src/support.h
-@@ -149,4 +149,6 @@ G_GNUC_INTERNAL void murrine_get_notebook_tab_position (GtkWidget *widget,
-                                                         gboolean  *start,
-                                                         gboolean  *end);
- 
-+gboolean murrine_widget_is_ltr (GtkWidget *widget);
-+gboolean murrine_object_is_a (const GObject * object, const gchar * type_name);
- #endif /* SUPPORT_H */
diff --git a/pkgs/by-name/gt/gtk-engine-murrine/package.nix b/pkgs/by-name/gt/gtk-engine-murrine/package.nix
deleted file mode 100644
index ac3ad11a672a..000000000000
--- a/pkgs/by-name/gt/gtk-engine-murrine/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  gtk2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk-engine-murrine";
-  version = "0.98.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtk-engine-murrine/${lib.versions.majorMinor finalAttrs.version}/gtk-engine-murrine-${finalAttrs.version}.tar.xz";
-    sha256 = "129cs5bqw23i76h3nmc29c9mqkm9460iwc8vkl7hs4xr07h8mip9";
-  };
-
-  patches = [
-    # add prototypes to fix gcc-14 implicit-function-declaration errors
-    ./missing-prototypes.diff
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-  buildInputs = [ gtk2 ];
-
-  meta = {
-    description = "Very flexible theme engine";
-    homepage = "https://gitlab.gnome.org/Archive/murrine";
-    license = lib.licenses.lgpl3;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2f10acf59b4f..fdf28bca49b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1043,6 +1043,7 @@ mapAliases {
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gssdp = throw "'gssdp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using `gssdp_1_6` instead"; # Added 2026-06-07
   gtdialog = throw "'gtdialog' has been removed, as it depended on GTK 2. Consider using 'yad' or 'zenity' instead."; # Added 2026-05-22
+  gtk-engine-murrine = throw "'gtk-engine-murrine' has been removed, as it depended on GTK2."; # Added 2026-07-22
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   gtkgnutella = gtk-gnutella; # Added 2026-05-21
