From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] dopewars: fix build with gcc15
Date: Thu, 26 Mar 2026 05:40:23 +0000
Message-ID: <503601.patch.312e4af562f3@nixpkgs.nixlore.dev>
In-Reply-To: <503601@nixpkgs.nixlore.dev>
References: <503601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503601/commits/312e4af562f3cfc23e64883f40ab9490355b50fc
X-GitHub-Login: OpalBolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopewars/0002-fix_gcc15.patch | 26 +++++++++++++++++++
 pkgs/by-name/do/dopewars/package.nix          |  8 ++++--
 2 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/do/dopewars/0002-fix_gcc15.patch

diff --git a/pkgs/by-name/do/dopewars/0002-fix_gcc15.patch b/pkgs/by-name/do/dopewars/0002-fix_gcc15.patch
new file mode 100644
index 000000000000..594cc5aa5081
--- /dev/null
+++ b/pkgs/by-name/do/dopewars/0002-fix_gcc15.patch
@@ -0,0 +1,26 @@
+diff --git a/src/gtkport/itemfactory.c b/src/gtkport/itemfactory.c
+index b7a8c3f..980682c 100644
+--- a/src/gtkport/itemfactory.c
++++ b/src/gtkport/itemfactory.c
+@@ -217,7 +217,7 @@ void dp_gtk_item_factory_create_item(DPGtkItemFactory *ifactory,
+   new_child->widget = menu_item;
+   if (entry->callback) {
+     g_signal_connect(G_OBJECT(menu_item), "activate",
+-                     entry->callback, callback_data);
++                     G_CALLBACK(entry->callback), callback_data);
+   }
+ 
+   if (parent) {
+diff --git a/src/gtkport/itemfactory.h b/src/gtkport/itemfactory.h
+index a1d5b1d..2702595 100644
+--- a/src/gtkport/itemfactory.h
++++ b/src/gtkport/itemfactory.h
+@@ -59,7 +59,7 @@ GtkItemFactory *dp_gtk_item_factory_new(const gchar *path,
+ 
+ typedef gchar *(*DPGtkTranslateFunc) (const gchar *path, gpointer func_data);
+ 
+-typedef void (*DPGtkItemFactoryCallback) ();
++typedef void (*DPGtkItemFactoryCallback) (GtkWidget *widget, gpointer data);
+ 
+ typedef struct _DPGtkItemFactoryEntry DPGtkItemFactoryEntry;
+ typedef struct _DPGtkItemFactory DPGtkItemFactory;
diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
index ab3f7603b86c..7b9dea613aed 100644
--- a/pkgs/by-name/do/dopewars/package.nix
+++ b/pkgs/by-name/do/dopewars/package.nix
@@ -34,8 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
-  # remove the denied setting of setuid bit permission
-  patches = [ ./0001-remove_setuid.patch ];
+  patches = [
+    # remove the denied setting of setuid bit permission
+    ./0001-remove_setuid.patch
+    # fix compilation errors with gcc15
+    ./0002-fix_gcc15.patch
+  ];
 
   # run dopewars with -f so that it finds its scoreboard file in ~/.local/share
   postInstall = ''
