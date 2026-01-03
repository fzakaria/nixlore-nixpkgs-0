From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uget: fix build with gcc15
Date: Sat, 03 Jan 2026 05:29:57 +0000
Message-ID: <476509.patch.6bce8eed9c46@nixpkgs.nixlore.dev>
In-Reply-To: <476509@nixpkgs.nixlore.dev>
References: <476509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476509/commits/6bce8eed9c46735a057010e0fbf96ff6e6c9b957
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...etting_dialog_new-declaration-with-d.patch | 26 +++++++++++++++++++
 pkgs/by-name/ug/uget/package.nix              |  7 +++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ug/uget/fix-match-ugtk_setting_dialog_new-declaration-with-d.patch

diff --git a/pkgs/by-name/ug/uget/fix-match-ugtk_setting_dialog_new-declaration-with-d.patch b/pkgs/by-name/ug/uget/fix-match-ugtk_setting_dialog_new-declaration-with-d.patch
new file mode 100644
index 000000000000..27e819a5205b
--- /dev/null
+++ b/pkgs/by-name/ug/uget/fix-match-ugtk_setting_dialog_new-declaration-with-d.patch
@@ -0,0 +1,26 @@
+From 3a63063a5722947e8089d33ebdaf3ef6b293e2b3 Mon Sep 17 00:00:00 2001
+From: Moraxyc <i@qaq.li>
+Date: Sat, 3 Jan 2026 13:24:27 +0800
+Subject: [PATCH] fix: match ugtk_setting_dialog_new declaration with
+ definition
+
+---
+ ui-gtk/UgtkSettingDialog.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/ui-gtk/UgtkSettingDialog.h b/ui-gtk/UgtkSettingDialog.h
+index 750949e..0e82638 100644
+--- a/ui-gtk/UgtkSettingDialog.h
++++ b/ui-gtk/UgtkSettingDialog.h
+@@ -75,7 +75,7 @@ struct UgtkSettingDialog
+ 	struct UgtkMediaWebsiteForm   media_website;
+ };
+ 
+-UgtkSettingDialog*  ugtk_setting_dialog_new ();
++UgtkSettingDialog*  ugtk_setting_dialog_new (const gchar* title, GtkWindow* parent);
+ void                ugtk_setting_dialog_free (UgtkSettingDialog* sdialog);
+ 
+ void  ugtk_setting_dialog_run (UgtkSettingDialog* dialog, UgtkApp* app);
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/ug/uget/package.nix b/pkgs/by-name/ug/uget/package.nix
index d78dfbfe13f9..386081d06732 100644
--- a/pkgs/by-name/ug/uget/package.nix
+++ b/pkgs/by-name/ug/uget/package.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
     sha256 = "0jchvgkkphhwp2z7vd4axxr9ns8b6vqc22b2z8a906qm8916wd8i";
   };
 
+  patches = [
+    # Fix build with gcc15
+    #   UgtkMenubar.c:188:19: error: too many arguments to function 'ugtk_setting_dialog_new'; expected 0, have 2
+    #   UgtkSettingDialog.c:50:21: error: conflicting types for 'ugtk_setting_dialog_new'; have 'UgtkSettingDialog *(const gchar *, GtkWindow *)' {aka 'UgtkSettingDialog *(const char *, struct _GtkWindow *)'}
+    ./fix-match-ugtk_setting_dialog_new-declaration-with-d.patch
+  ];
+
   # Apply upstream fix for -fno-common toolchains.
   postPatch = ''
     # TODO: remove the replace once upstream fix is released:
