From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] xbindkeys-config: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:19 +0000
Message-ID: <483842.patch.0f3f3b3e2f25@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/0f3f3b3e2f25254121cd028cf147dc988b35175e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../by-name/xb/xbindkeys-config/.editorconfig |   2 +
 pkgs/by-name/xb/xbindkeys-config/package.nix  |  54 +++++++++
 .../xbindkeys-config-patch1.patch             | 108 ++++++++++++++++++
 .../xb/xbindkeys-config/xbindkeys-config.1    |  21 ++++
 pkgs/tools/X11/xbindkeys-config/.editorconfig |   2 -
 pkgs/tools/X11/xbindkeys-config/default.nix   |  55 ---------
 .../xbindkeys-config-patch1.patch             | 108 ------------------
 .../X11/xbindkeys-config/xbindkeys-config.1   |  21 ----
 pkgs/top-level/all-packages.nix               |   4 -
 9 files changed, 185 insertions(+), 190 deletions(-)
 create mode 100644 pkgs/by-name/xb/xbindkeys-config/.editorconfig
 create mode 100644 pkgs/by-name/xb/xbindkeys-config/package.nix
 create mode 100644 pkgs/by-name/xb/xbindkeys-config/xbindkeys-config-patch1.patch
 create mode 100644 pkgs/by-name/xb/xbindkeys-config/xbindkeys-config.1
 delete mode 100644 pkgs/tools/X11/xbindkeys-config/.editorconfig
 delete mode 100644 pkgs/tools/X11/xbindkeys-config/default.nix
 delete mode 100644 pkgs/tools/X11/xbindkeys-config/xbindkeys-config-patch1.patch
 delete mode 100644 pkgs/tools/X11/xbindkeys-config/xbindkeys-config.1

diff --git a/pkgs/by-name/xb/xbindkeys-config/.editorconfig b/pkgs/by-name/xb/xbindkeys-config/.editorconfig
new file mode 100644
index 000000000000..40706d3ac28e
--- /dev/null
+++ b/pkgs/by-name/xb/xbindkeys-config/.editorconfig
@@ -0,0 +1,2 @@
+[xbindkeys-config.1]
+trim_trailing_whitespace = unset
diff --git a/pkgs/by-name/xb/xbindkeys-config/package.nix b/pkgs/by-name/xb/xbindkeys-config/package.nix
new file mode 100644
index 000000000000..ca61178059b1
--- /dev/null
+++ b/pkgs/by-name/xb/xbindkeys-config/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk2,
+  pkg-config,
+  procps,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xbindkeys-config";
+  version = "0.1.3";
+
+  # Workaround build failure on -fno-common toolchains like upstream
+  # gcc-10.
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [ gtk2 ];
+
+  src = fetchurl {
+    url = "mirror://debian/pool/main/x/xbindkeys-config/xbindkeys-config_${version}.orig.tar.gz";
+    sha256 = "1rs3li2hyig6cdzvgqlbz0vw6x7rmgr59qd6m0cvrai8xhqqykda";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    homepage = "https://packages.debian.org/source/xbindkeys-config";
+    description = "Graphical interface for configuring xbindkeys";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ benley ];
+    platforms = with lib.platforms; linux;
+    mainProgram = "xbindkeys-config";
+  };
+
+  patches = [ ./xbindkeys-config-patch1.patch ];
+
+  # killall is dangerous on non-gnu platforms. Use pkill instead.
+  postPatch = ''
+    substituteInPlace middle.c --replace "killall" "pkill -x"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/man/man1
+    gzip -c ${./xbindkeys-config.1} > $out/share/man/man1/xbindkeys-config.1.gz
+    cp xbindkeys_config $out/bin/xbindkeys-config
+    wrapProgram $out/bin/xbindkeys-config --prefix PATH ":" "${procps}/bin"
+  '';
+}
diff --git a/pkgs/by-name/xb/xbindkeys-config/xbindkeys-config-patch1.patch b/pkgs/by-name/xb/xbindkeys-config/xbindkeys-config-patch1.patch
new file mode 100644
index 000000000000..d4620b5d9071
--- /dev/null
+++ b/pkgs/by-name/xb/xbindkeys-config/xbindkeys-config-patch1.patch
@@ -0,0 +1,108 @@
+---
+ Makefile           |  6 +++---
+ menu.c             | 11 ++++++++---
+ middle.c           |  9 +++++++--
+ xbindkeys_config.c |  3 ++-
+ 4 files changed, 20 insertions(+), 9 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 602875c..28e46cd 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,9 +1,9 @@
+ # makefile crée par Laurent VUIBERT
+ 
+-CC=	gcc -O3 -Wall
++CC=	gcc $(CFLAGS)
+ STD=	_GNU_SOURCE
+-GTK=	`gtk-config  --cflags --libs`
+-GTK2=	`gtk-config  --cflags`
++GTK=	`pkg-config  --cflags --libs gtk+-2.0`
++GTK2=	`pkg-config  --cflags gtk+-2.0`
+ OBJS=	xbindkeys_config.o menu.o middle.o speedc.o
+ NOM=    xbindkeys_config
+ 
+diff --git a/menu.c b/menu.c
+index ed3e7ec..f11526d 100644
+--- a/menu.c
++++ b/menu.c
+@@ -283,6 +283,8 @@ void menu_manual (GtkMenuItem *menuitem, gpointer user_data)
+   GtkWidget *window;
+   GtkWidget *text;
+   GtkWidget *vbox;
++  GtkTextBuffer *textbuffer;
++  GtkTextIter iter;
+   
+   window = gtk_window_new( GTK_WINDOW_TOPLEVEL );
+   gtk_window_set_title(GTK_WINDOW(window),
+@@ -293,10 +295,13 @@ void menu_manual (GtkMenuItem *menuitem, gpointer user_data)
+   text = gtk_label_new("\nManual\n");
+   gtk_box_pack_start(GTK_BOX(vbox), text, FALSE, FALSE, 0);
+   
+-  text = gtk_text_new(NULL,NULL);
++/* BDD - FIXME */
++/*  text = gtk_text_new(NULL,NULL); */
++  text = gtk_text_view_new();
++  textbuffer = gtk_text_view_get_buffer (GTK_TEXT_VIEW (text));
++  gtk_text_buffer_get_iter_at_offset (textbuffer, &iter, 0);
+   
+-  
+-  gtk_text_insert (GTK_TEXT(text), NULL, NULL, NULL,
++  gtk_text_buffer_insert (textbuffer, &iter, 
+ 		   MANUAL_TEXT, sizeof(MANUAL_TEXT)-1);
+   gtk_box_pack_start(GTK_BOX(vbox), text, TRUE, TRUE, 0);
+   gtk_widget_set_usize(text,300,250);
+diff --git a/middle.c b/middle.c
+index daa61aa..605ab10 100644
+--- a/middle.c
++++ b/middle.c
+@@ -551,6 +551,8 @@ void view_generated_file()
+   GtkWidget *window;
+   GtkWidget *text;
+   GtkWidget *src;
++  GtkTextBuffer *textbuffer;
++  GtkTextIter iter;
+   char line  [1024];
+ 
+   unlink(TEMP_FILE); 
+@@ -561,11 +563,13 @@ void view_generated_file()
+     gtk_window_set_title(GTK_WINDOW(window), "Generated File");
+     src = gtk_scrolled_window_new ( NULL, NULL );
+     gtk_widget_set_usize(src,500,400);
+-    text = gtk_text_new (NULL, NULL);
++    text = gtk_text_view_new ();
++    textbuffer = gtk_text_view_get_buffer (GTK_TEXT_VIEW (text));
++    gtk_text_buffer_get_iter_at_offset (textbuffer, &iter, 0);
+     gtk_container_add (GTK_CONTAINER(src),  text);
+ 
+     while (fgets (line, sizeof(line), f))
+-      gtk_text_insert (GTK_TEXT(text), NULL, NULL, NULL,
++      gtk_text_buffer_insert (textbuffer, &iter,
+ 		       line, strlen(line));
+ 
+     gtk_container_add(GTK_CONTAINER(window),src);
+@@ -610,6 +614,7 @@ void  save_file(char file_out[])
+   fprintf(f, "# m:xxx + c:xxx \n");
+   fprintf(f, "# Shift+... \n\n\n\n\n");
+ 
++
+   if(gtk_toggle_button_get_active(GTK_TOGGLE_BUTTON(Flag_NumLock)))
+     fprintf(f,"keystate_numlock = enable\n");
+   else 
+diff --git a/xbindkeys_config.c b/xbindkeys_config.c
+index 75bad30..3c02a2b 100644
+--- a/xbindkeys_config.c
++++ b/xbindkeys_config.c
+@@ -95,7 +95,8 @@ int main (int argc, char *argv[])
+      accel_group = gtk_accel_group_new();
+      menu=xbindkeys_config_menu(accel_group);
+      gtk_box_pack_start(GTK_BOX(vbox),menu,FALSE,FALSE,0);
+-     gtk_accel_group_attach(accel_group, GTK_OBJECT(window));
++/* BDD - FIXME - Don't need this? */
++/*     gtk_accel_group_attach(accel_group, GTK_OBJECT(window)); */
+      
+      middle= xbindkeys_config_middle();
+      gtk_box_pack_start(GTK_BOX(vbox),middle,TRUE,TRUE,0);
+-- 
+2.1.3
+
diff --git a/pkgs/by-name/xb/xbindkeys-config/xbindkeys-config.1 b/pkgs/by-name/xb/xbindkeys-config/xbindkeys-config.1
new file mode 100644
index 000000000000..e3f8de1a8046
--- /dev/null
+++ b/pkgs/by-name/xb/xbindkeys-config/xbindkeys-config.1
@@ -0,0 +1,21 @@
+.\" DO NOT MODIFY THIS FILE!  It was generated by help2man 1.27.
+.TH XBINDKEYS_CONFIG "1" "April 2002" "xbindkeys-config" "User Commands"
+.SH NAME
+xbindkeys-config \- GTK+ configuration tool for xbindkeys
+.SH "SYNOPSIS"
+xbindkeys-config 
+[\-\-file|\-f file]
+[\-\-help|\-h]
+[\-\-show|\-s]
+.TP
+\fB\-h\fR, \fB\-\-help\fR
+This Help
+.TP
+\fB\-f\fR, \fB\-\-file\fR
+Use an alternative rc file
+.TP
+\fB\-s\fR, \fB\-\-show\fR
+show only the rc file
+.SH AUTHOR
+This manual page was written by Joerg Jaspert <joerg@debian.org>,
+for the Debian GNU/Linux system (but may be used by others).
diff --git a/pkgs/tools/X11/xbindkeys-config/.editorconfig b/pkgs/tools/X11/xbindkeys-config/.editorconfig
deleted file mode 100644
index 40706d3ac28e..000000000000
--- a/pkgs/tools/X11/xbindkeys-config/.editorconfig
+++ /dev/null
@@ -1,2 +0,0 @@
-[xbindkeys-config.1]
-trim_trailing_whitespace = unset
diff --git a/pkgs/tools/X11/xbindkeys-config/default.nix b/pkgs/tools/X11/xbindkeys-config/default.nix
deleted file mode 100644
index 3a0bb35223cf..000000000000
--- a/pkgs/tools/X11/xbindkeys-config/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk2,
-  pkg-config,
-  procps,
-  makeWrapper,
-  ...
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xbindkeys-config";
-  version = "0.1.3";
-
-  # Workaround build failure on -fno-common toolchains like upstream
-  # gcc-10.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-  buildInputs = [ gtk2 ];
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/x/xbindkeys-config/xbindkeys-config_${version}.orig.tar.gz";
-    sha256 = "1rs3li2hyig6cdzvgqlbz0vw6x7rmgr59qd6m0cvrai8xhqqykda";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    homepage = "https://packages.debian.org/source/xbindkeys-config";
-    description = "Graphical interface for configuring xbindkeys";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ benley ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "xbindkeys-config";
-  };
-
-  patches = [ ./xbindkeys-config-patch1.patch ];
-
-  # killall is dangerous on non-gnu platforms. Use pkill instead.
-  postPatch = ''
-    substituteInPlace middle.c --replace "killall" "pkill -x"
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/man/man1
-    gzip -c ${./xbindkeys-config.1} > $out/share/man/man1/xbindkeys-config.1.gz
-    cp xbindkeys_config $out/bin/xbindkeys-config
-    wrapProgram $out/bin/xbindkeys-config --prefix PATH ":" "${procps}/bin"
-  '';
-}
diff --git a/pkgs/tools/X11/xbindkeys-config/xbindkeys-config-patch1.patch b/pkgs/tools/X11/xbindkeys-config/xbindkeys-config-patch1.patch
deleted file mode 100644
index d4620b5d9071..000000000000
--- a/pkgs/tools/X11/xbindkeys-config/xbindkeys-config-patch1.patch
+++ /dev/null
@@ -1,108 +0,0 @@
----
- Makefile           |  6 +++---
- menu.c             | 11 ++++++++---
- middle.c           |  9 +++++++--
- xbindkeys_config.c |  3 ++-
- 4 files changed, 20 insertions(+), 9 deletions(-)
-
-diff --git a/Makefile b/Makefile
-index 602875c..28e46cd 100644
---- a/Makefile
-+++ b/Makefile
-@@ -1,9 +1,9 @@
- # makefile crée par Laurent VUIBERT
- 
--CC=	gcc -O3 -Wall
-+CC=	gcc $(CFLAGS)
- STD=	_GNU_SOURCE
--GTK=	`gtk-config  --cflags --libs`
--GTK2=	`gtk-config  --cflags`
-+GTK=	`pkg-config  --cflags --libs gtk+-2.0`
-+GTK2=	`pkg-config  --cflags gtk+-2.0`
- OBJS=	xbindkeys_config.o menu.o middle.o speedc.o
- NOM=    xbindkeys_config
- 
-diff --git a/menu.c b/menu.c
-index ed3e7ec..f11526d 100644
---- a/menu.c
-+++ b/menu.c
-@@ -283,6 +283,8 @@ void menu_manual (GtkMenuItem *menuitem, gpointer user_data)
-   GtkWidget *window;
-   GtkWidget *text;
-   GtkWidget *vbox;
-+  GtkTextBuffer *textbuffer;
-+  GtkTextIter iter;
-   
-   window = gtk_window_new( GTK_WINDOW_TOPLEVEL );
-   gtk_window_set_title(GTK_WINDOW(window),
-@@ -293,10 +295,13 @@ void menu_manual (GtkMenuItem *menuitem, gpointer user_data)
-   text = gtk_label_new("\nManual\n");
-   gtk_box_pack_start(GTK_BOX(vbox), text, FALSE, FALSE, 0);
-   
--  text = gtk_text_new(NULL,NULL);
-+/* BDD - FIXME */
-+/*  text = gtk_text_new(NULL,NULL); */
-+  text = gtk_text_view_new();
-+  textbuffer = gtk_text_view_get_buffer (GTK_TEXT_VIEW (text));
-+  gtk_text_buffer_get_iter_at_offset (textbuffer, &iter, 0);
-   
--  
--  gtk_text_insert (GTK_TEXT(text), NULL, NULL, NULL,
-+  gtk_text_buffer_insert (textbuffer, &iter, 
- 		   MANUAL_TEXT, sizeof(MANUAL_TEXT)-1);
-   gtk_box_pack_start(GTK_BOX(vbox), text, TRUE, TRUE, 0);
-   gtk_widget_set_usize(text,300,250);
-diff --git a/middle.c b/middle.c
-index daa61aa..605ab10 100644
---- a/middle.c
-+++ b/middle.c
-@@ -551,6 +551,8 @@ void view_generated_file()
-   GtkWidget *window;
-   GtkWidget *text;
-   GtkWidget *src;
-+  GtkTextBuffer *textbuffer;
-+  GtkTextIter iter;
-   char line  [1024];
- 
-   unlink(TEMP_FILE); 
-@@ -561,11 +563,13 @@ void view_generated_file()
-     gtk_window_set_title(GTK_WINDOW(window), "Generated File");
-     src = gtk_scrolled_window_new ( NULL, NULL );
-     gtk_widget_set_usize(src,500,400);
--    text = gtk_text_new (NULL, NULL);
-+    text = gtk_text_view_new ();
-+    textbuffer = gtk_text_view_get_buffer (GTK_TEXT_VIEW (text));
-+    gtk_text_buffer_get_iter_at_offset (textbuffer, &iter, 0);
-     gtk_container_add (GTK_CONTAINER(src),  text);
- 
-     while (fgets (line, sizeof(line), f))
--      gtk_text_insert (GTK_TEXT(text), NULL, NULL, NULL,
-+      gtk_text_buffer_insert (textbuffer, &iter,
- 		       line, strlen(line));
- 
-     gtk_container_add(GTK_CONTAINER(window),src);
-@@ -610,6 +614,7 @@ void  save_file(char file_out[])
-   fprintf(f, "# m:xxx + c:xxx \n");
-   fprintf(f, "# Shift+... \n\n\n\n\n");
- 
-+
-   if(gtk_toggle_button_get_active(GTK_TOGGLE_BUTTON(Flag_NumLock)))
-     fprintf(f,"keystate_numlock = enable\n");
-   else 
-diff --git a/xbindkeys_config.c b/xbindkeys_config.c
-index 75bad30..3c02a2b 100644
---- a/xbindkeys_config.c
-+++ b/xbindkeys_config.c
-@@ -95,7 +95,8 @@ int main (int argc, char *argv[])
-      accel_group = gtk_accel_group_new();
-      menu=xbindkeys_config_menu(accel_group);
-      gtk_box_pack_start(GTK_BOX(vbox),menu,FALSE,FALSE,0);
--     gtk_accel_group_attach(accel_group, GTK_OBJECT(window));
-+/* BDD - FIXME - Don't need this? */
-+/*     gtk_accel_group_attach(accel_group, GTK_OBJECT(window)); */
-      
-      middle= xbindkeys_config_middle();
-      gtk_box_pack_start(GTK_BOX(vbox),middle,TRUE,TRUE,0);
--- 
-2.1.3
-
diff --git a/pkgs/tools/X11/xbindkeys-config/xbindkeys-config.1 b/pkgs/tools/X11/xbindkeys-config/xbindkeys-config.1
deleted file mode 100644
index e3f8de1a8046..000000000000
--- a/pkgs/tools/X11/xbindkeys-config/xbindkeys-config.1
+++ /dev/null
@@ -1,21 +0,0 @@
-.\" DO NOT MODIFY THIS FILE!  It was generated by help2man 1.27.
-.TH XBINDKEYS_CONFIG "1" "April 2002" "xbindkeys-config" "User Commands"
-.SH NAME
-xbindkeys-config \- GTK+ configuration tool for xbindkeys
-.SH "SYNOPSIS"
-xbindkeys-config 
-[\-\-file|\-f file]
-[\-\-help|\-h]
-[\-\-show|\-s]
-.TP
-\fB\-h\fR, \fB\-\-help\fR
-This Help
-.TP
-\fB\-f\fR, \fB\-\-file\fR
-Use an alternative rc file
-.TP
-\fB\-s\fR, \fB\-\-show\fR
-show only the rc file
-.SH AUTHOR
-This manual page was written by Joerg Jaspert <joerg@debian.org>,
-for the Debian GNU/Linux system (but may be used by others).
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65e66133af50..914025512de8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11666,10 +11666,6 @@ with pkgs;
 
   x32edit = callPackage ../applications/audio/midas/x32edit.nix { };
 
-  xbindkeys-config = callPackage ../tools/X11/xbindkeys-config {
-    gtk = gtk2;
-  };
-
   kodiPackages = recurseIntoAttrs (kodi.packages);
 
   kodi = callPackage ../applications/video/kodi {
