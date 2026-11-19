From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopewars: 1.6.2 -> 1.7.0
Date: Thu, 19 Nov 2026 10:05:50 +0000
Message-ID: <590315.patch.4ee9860335b4@nixpkgs.nixlore.dev>
In-Reply-To: <590315@nixpkgs.nixlore.dev>
References: <590315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590315/commits/4ee9860335b45a85d0e40025b869e8106ed258c4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/do/dopewars/0002-fix_gcc15.patch | 26 -------------------
 pkgs/by-name/do/dopewars/package.nix          |  6 ++---
 2 files changed, 2 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/do/dopewars/0002-fix_gcc15.patch

diff --git a/pkgs/by-name/do/dopewars/0002-fix_gcc15.patch b/pkgs/by-name/do/dopewars/0002-fix_gcc15.patch
deleted file mode 100644
index 594cc5aa5081..000000000000
--- a/pkgs/by-name/do/dopewars/0002-fix_gcc15.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/gtkport/itemfactory.c b/src/gtkport/itemfactory.c
-index b7a8c3f..980682c 100644
---- a/src/gtkport/itemfactory.c
-+++ b/src/gtkport/itemfactory.c
-@@ -217,7 +217,7 @@ void dp_gtk_item_factory_create_item(DPGtkItemFactory *ifactory,
-   new_child->widget = menu_item;
-   if (entry->callback) {
-     g_signal_connect(G_OBJECT(menu_item), "activate",
--                     entry->callback, callback_data);
-+                     G_CALLBACK(entry->callback), callback_data);
-   }
- 
-   if (parent) {
-diff --git a/src/gtkport/itemfactory.h b/src/gtkport/itemfactory.h
-index a1d5b1d..2702595 100644
---- a/src/gtkport/itemfactory.h
-+++ b/src/gtkport/itemfactory.h
-@@ -59,7 +59,7 @@ GtkItemFactory *dp_gtk_item_factory_new(const gchar *path,
- 
- typedef gchar *(*DPGtkTranslateFunc) (const gchar *path, gpointer func_data);
- 
--typedef void (*DPGtkItemFactoryCallback) ();
-+typedef void (*DPGtkItemFactoryCallback) (GtkWidget *widget, gpointer data);
- 
- typedef struct _DPGtkItemFactoryEntry DPGtkItemFactoryEntry;
- typedef struct _DPGtkItemFactory DPGtkItemFactory;
diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
index 0722c693adf1..1ff1f23ae80b 100644
--- a/pkgs/by-name/do/dopewars/package.nix
+++ b/pkgs/by-name/do/dopewars/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dopewars";
-  version = "1.6.2";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "benmwebb";
     repo = "dopewars";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CpgqRYmrfOFxhC7yAS2OqRBi4r3Vesq3+7a0q5rc3vM=";
+    hash = "sha256-SDrYkASLqr/wXyRmu449OeBCBsZSHZCrIO0MUnND+Ho=";
   };
 
   nativeBuildInputs = [
@@ -37,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # remove the denied setting of setuid bit permission
     ./0001-remove_setuid.patch
-    # fix compilation errors with gcc15
-    ./0002-fix_gcc15.patch
   ];
 
   preConfigure = ''
