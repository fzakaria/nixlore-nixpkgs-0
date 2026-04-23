From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gerbv: migrate to by-name
Date: Thu, 23 Apr 2026 01:03:13 +0000
Message-ID: <512610.patch.b695c080716d@nixpkgs.nixlore.dev>
In-Reply-To: <512610@nixpkgs.nixlore.dev>
References: <512610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512610/commits/b695c080716d14ac9bdfe7e62776608abc0c3b60
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...0001-fix-invalid-function-signatures.patch | 93 -------------------
 .../science/electronics/gerbv/default.nix     | 61 ------------
 ...0001-fix-invalid-function-signatures.patch | 93 +++++++++++++++++++
 pkgs/by-name/ge/gerbv/package.nix             | 61 ++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 154 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/gerbv/0001-fix-invalid-function-signatures.patch
 delete mode 100644 pkgs/applications/science/electronics/gerbv/default.nix
 create mode 100644 pkgs/by-name/ge/gerbv/0001-fix-invalid-function-signatures.patch
 create mode 100644 pkgs/by-name/ge/gerbv/package.nix

diff --git a/pkgs/applications/science/electronics/gerbv/0001-fix-invalid-function-signatures.patch b/pkgs/applications/science/electronics/gerbv/0001-fix-invalid-function-signatures.patch
deleted file mode 100644
index 4bd435a9fa9b..000000000000
--- a/pkgs/applications/science/electronics/gerbv/0001-fix-invalid-function-signatures.patch
+++ /dev/null
@@ -1,93 +0,0 @@
-From ef744d7b8a663f5b9a3e40233eccf8243773e864 Mon Sep 17 00:00:00 2001
-From: Samuel Rounce <me@samuelrounce.co.uk>
-Date: Fri, 23 Jan 2026 01:55:55 +0000
-Subject: [PATCH] fix invalid function signatures
-
----
- src/attribute.c |  4 ++--
- src/callbacks.c | 12 ++++++------
- 2 files changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/src/attribute.c b/src/attribute.c
-index 67a622d..6d207bb 100644
---- a/src/attribute.c
-+++ b/src/attribute.c
-@@ -193,7 +193,7 @@ static void
- ghid_spin_button (GtkWidget * box, GtkWidget ** spin_button, gfloat value,
- 		  gfloat low, gfloat high, gfloat step0, gfloat step1,
- 		  gint digits, gint width,
--		  void (*cb_func) (), gpointer data, gboolean right_align,
-+		  void (*cb_func) (GtkWidget *, void *), gpointer data, gboolean right_align,
- 		  gchar * string)
- {
-   GtkWidget *hbox = NULL, *label, *spin_but;
-@@ -248,7 +248,7 @@ ghid_check_button_connected (GtkWidget * box,
- 			     gboolean expand,
- 			     gboolean fill,
- 			     gint pad,
--			     void (*cb_func) (),
-+			     void (*cb_func) (GtkToggleButton *, gboolean *),
- 			     gpointer data, gchar * string)
- {
-   GtkWidget *b;
-diff --git a/src/callbacks.c b/src/callbacks.c
-index 6b4c90e..9428bde 100644
---- a/src/callbacks.c
-+++ b/src/callbacks.c
-@@ -1066,7 +1066,7 @@ callbacks_toggle_layer_visibility_activate (GtkMenuItem *menuitem, gpointer user
- 	if (screenRenderInfo.renderType <= GERBV_RENDER_TYPE_GDK_XOR) {
- 		render_refresh_rendered_image_on_screen ();
- 	} else {
--		render_recreate_composite_surface (screen.drawing_area);
-+		render_recreate_composite_surface ();
- 		callbacks_force_expose_event_for_screen ();
- 	}
- }
-@@ -2185,7 +2185,7 @@ callbacks_layer_tree_visibility_toggled (gint index)
- 	if (screenRenderInfo.renderType <= GERBV_RENDER_TYPE_GDK_XOR) {
- 		render_refresh_rendered_image_on_screen ();
- 	} else {
--		render_recreate_composite_surface (screen.drawing_area);
-+		render_recreate_composite_surface ();
- 		callbacks_force_expose_event_for_screen ();
- 	}
- }
-@@ -2437,7 +2437,7 @@ callbacks_remove_layer_button_clicked (GtkButton *button, gpointer user_data)
- 		if (screenRenderInfo.renderType <= GERBV_RENDER_TYPE_GDK_XOR) {
- 			render_refresh_rendered_image_on_screen ();
- 		} else {
--			render_recreate_composite_surface (screen.drawing_area);
-+			render_recreate_composite_surface ();
- 			callbacks_force_expose_event_for_screen ();
- 		}
- 	}
-@@ -2468,7 +2468,7 @@ callbacks_move_layer_down_button_clicked  (GtkButton *button, gpointer   user_da
- 			render_refresh_rendered_image_on_screen ();
- 		}
- 		else {
--			render_recreate_composite_surface (screen.drawing_area);
-+			render_recreate_composite_surface ();
- 			callbacks_force_expose_event_for_screen ();
- 		}
- 	}
-@@ -2497,7 +2497,7 @@ callbacks_move_layer_up_button_clicked  (GtkButton *button, gpointer   user_data
- 			render_refresh_rendered_image_on_screen();
- 		}
- 		else {
--			render_recreate_composite_surface (screen.drawing_area);
-+			render_recreate_composite_surface ();
- 			callbacks_force_expose_event_for_screen ();
- 		}
- 	}
-@@ -2525,7 +2525,7 @@ void callbacks_layer_tree_row_inserted (GtkTreeModel *tree_model, GtkTreePath  *
- 				render_refresh_rendered_image_on_screen();
- 			}
- 			else {
--				render_recreate_composite_surface (screen.drawing_area);
-+				render_recreate_composite_surface ();
- 				callbacks_force_expose_event_for_screen ();
- 			}
- 			/* select the new line */
--- 
-2.52.0
-
diff --git a/pkgs/applications/science/electronics/gerbv/default.nix b/pkgs/applications/science/electronics/gerbv/default.nix
deleted file mode 100644
index 46a51950cda4..000000000000
--- a/pkgs/applications/science/electronics/gerbv/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoconf,
-  automake,
-  autoreconfHook,
-  cairo,
-  fetchFromGitHub,
-  gettext,
-  gtk2-x11,
-  libtool,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gerbv";
-  version = "2.10.0";
-
-  src = fetchFromGitHub {
-    owner = "gerbv";
-    repo = "gerbv";
-    tag = "v${version}";
-    hash = "sha256-sr48RGLYcMKuyH9p+5BhnR6QpKBvNOqqtRryw3+pbBk=";
-  };
-
-  patches = [
-    ./0001-fix-invalid-function-signatures.patch
-  ];
-
-  postPatch = ''
-    sed -i '/AC_INIT/s/m4_esyscmd.*/${version}])/' configure.ac
-  '';
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    gettext
-    gtk2-x11
-    libtool
-  ];
-
-  configureFlags = [
-    "--disable-update-desktop-database"
-  ];
-
-  meta = {
-    description = "Gerber (RS-274X) viewer";
-    mainProgram = "gerbv";
-    homepage = "https://gerbv.github.io/";
-    changelog = "https://github.com/gerbv/gerbv/releases/tag/v${version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ mog ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ge/gerbv/0001-fix-invalid-function-signatures.patch b/pkgs/by-name/ge/gerbv/0001-fix-invalid-function-signatures.patch
new file mode 100644
index 000000000000..4bd435a9fa9b
--- /dev/null
+++ b/pkgs/by-name/ge/gerbv/0001-fix-invalid-function-signatures.patch
@@ -0,0 +1,93 @@
+From ef744d7b8a663f5b9a3e40233eccf8243773e864 Mon Sep 17 00:00:00 2001
+From: Samuel Rounce <me@samuelrounce.co.uk>
+Date: Fri, 23 Jan 2026 01:55:55 +0000
+Subject: [PATCH] fix invalid function signatures
+
+---
+ src/attribute.c |  4 ++--
+ src/callbacks.c | 12 ++++++------
+ 2 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/src/attribute.c b/src/attribute.c
+index 67a622d..6d207bb 100644
+--- a/src/attribute.c
++++ b/src/attribute.c
+@@ -193,7 +193,7 @@ static void
+ ghid_spin_button (GtkWidget * box, GtkWidget ** spin_button, gfloat value,
+ 		  gfloat low, gfloat high, gfloat step0, gfloat step1,
+ 		  gint digits, gint width,
+-		  void (*cb_func) (), gpointer data, gboolean right_align,
++		  void (*cb_func) (GtkWidget *, void *), gpointer data, gboolean right_align,
+ 		  gchar * string)
+ {
+   GtkWidget *hbox = NULL, *label, *spin_but;
+@@ -248,7 +248,7 @@ ghid_check_button_connected (GtkWidget * box,
+ 			     gboolean expand,
+ 			     gboolean fill,
+ 			     gint pad,
+-			     void (*cb_func) (),
++			     void (*cb_func) (GtkToggleButton *, gboolean *),
+ 			     gpointer data, gchar * string)
+ {
+   GtkWidget *b;
+diff --git a/src/callbacks.c b/src/callbacks.c
+index 6b4c90e..9428bde 100644
+--- a/src/callbacks.c
++++ b/src/callbacks.c
+@@ -1066,7 +1066,7 @@ callbacks_toggle_layer_visibility_activate (GtkMenuItem *menuitem, gpointer user
+ 	if (screenRenderInfo.renderType <= GERBV_RENDER_TYPE_GDK_XOR) {
+ 		render_refresh_rendered_image_on_screen ();
+ 	} else {
+-		render_recreate_composite_surface (screen.drawing_area);
++		render_recreate_composite_surface ();
+ 		callbacks_force_expose_event_for_screen ();
+ 	}
+ }
+@@ -2185,7 +2185,7 @@ callbacks_layer_tree_visibility_toggled (gint index)
+ 	if (screenRenderInfo.renderType <= GERBV_RENDER_TYPE_GDK_XOR) {
+ 		render_refresh_rendered_image_on_screen ();
+ 	} else {
+-		render_recreate_composite_surface (screen.drawing_area);
++		render_recreate_composite_surface ();
+ 		callbacks_force_expose_event_for_screen ();
+ 	}
+ }
+@@ -2437,7 +2437,7 @@ callbacks_remove_layer_button_clicked (GtkButton *button, gpointer user_data)
+ 		if (screenRenderInfo.renderType <= GERBV_RENDER_TYPE_GDK_XOR) {
+ 			render_refresh_rendered_image_on_screen ();
+ 		} else {
+-			render_recreate_composite_surface (screen.drawing_area);
++			render_recreate_composite_surface ();
+ 			callbacks_force_expose_event_for_screen ();
+ 		}
+ 	}
+@@ -2468,7 +2468,7 @@ callbacks_move_layer_down_button_clicked  (GtkButton *button, gpointer   user_da
+ 			render_refresh_rendered_image_on_screen ();
+ 		}
+ 		else {
+-			render_recreate_composite_surface (screen.drawing_area);
++			render_recreate_composite_surface ();
+ 			callbacks_force_expose_event_for_screen ();
+ 		}
+ 	}
+@@ -2497,7 +2497,7 @@ callbacks_move_layer_up_button_clicked  (GtkButton *button, gpointer   user_data
+ 			render_refresh_rendered_image_on_screen();
+ 		}
+ 		else {
+-			render_recreate_composite_surface (screen.drawing_area);
++			render_recreate_composite_surface ();
+ 			callbacks_force_expose_event_for_screen ();
+ 		}
+ 	}
+@@ -2525,7 +2525,7 @@ void callbacks_layer_tree_row_inserted (GtkTreeModel *tree_model, GtkTreePath  *
+ 				render_refresh_rendered_image_on_screen();
+ 			}
+ 			else {
+-				render_recreate_composite_surface (screen.drawing_area);
++				render_recreate_composite_surface ();
+ 				callbacks_force_expose_event_for_screen ();
+ 			}
+ 			/* select the new line */
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/ge/gerbv/package.nix b/pkgs/by-name/ge/gerbv/package.nix
new file mode 100644
index 000000000000..1d7c53812a38
--- /dev/null
+++ b/pkgs/by-name/ge/gerbv/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+  autoreconfHook,
+  cairo,
+  fetchFromGitHub,
+  gettext,
+  gtk2-x11,
+  libtool,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gerbv";
+  version = "2.10.0";
+
+  src = fetchFromGitHub {
+    owner = "gerbv";
+    repo = "gerbv";
+    tag = "v${version}";
+    hash = "sha256-sr48RGLYcMKuyH9p+5BhnR6QpKBvNOqqtRryw3+pbBk=";
+  };
+
+  patches = [
+    ./0001-fix-invalid-function-signatures.patch
+  ];
+
+  postPatch = ''
+    sed -i '/AC_INIT/s/m4_esyscmd.*/${version}])/' configure.ac
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    (cairo.override { x11Support = true; })
+    gettext
+    gtk2-x11
+    libtool
+  ];
+
+  configureFlags = [
+    "--disable-update-desktop-database"
+  ];
+
+  meta = {
+    description = "Gerber (RS-274X) viewer";
+    mainProgram = "gerbv";
+    homepage = "https://gerbv.github.io/";
+    changelog = "https://github.com/gerbv/gerbv/releases/tag/v${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ mog ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aabb698ddef4..a8942e5dd3e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10471,10 +10471,6 @@ with pkgs;
   simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
   simulide_1_2_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.2.0"; };
 
-  gerbv = callPackage ../applications/science/electronics/gerbv {
-    cairo = cairo.override { x11Support = true; };
-  };
-
   # this is the same but without the (sizable) 3D models library
   kicad-small = kicad.override {
     pname = "kicad-small";
