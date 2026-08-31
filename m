From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-manager: fix build issue
Date: Mon, 31 Aug 2026 10:50:41 +0000
Message-ID: <558348.patch.a37d4b841f9c@nixpkgs.nixlore.dev>
In-Reply-To: <558348@nixpkgs.nixlore.dev>
References: <558348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558348/commits/a37d4b841f9ccdd40b98690239be945e8fcb8f52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0658f7b584acabe6c007d3e964c29310a51016cc)
---
 ...ation-error-with-newer-vala-versions.patch | 37 +++++++++++++++++++
 pkgs/by-name/fo/font-manager/package.nix      |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fo/font-manager/fix-compilation-error-with-newer-vala-versions.patch

diff --git a/pkgs/by-name/fo/font-manager/fix-compilation-error-with-newer-vala-versions.patch b/pkgs/by-name/fo/font-manager/fix-compilation-error-with-newer-vala-versions.patch
new file mode 100644
index 000000000000..4b1ab5fda768
--- /dev/null
+++ b/pkgs/by-name/fo/font-manager/fix-compilation-error-with-newer-vala-versions.patch
@@ -0,0 +1,37 @@
+From e2ad529a88929bbc76906ac78260dacf4d8c8c6b Mon Sep 17 00:00:00 2001
+From: Jan Baier <jan.baier@amagical.net>
+Date: Fri, 1 May 2026 17:25:25 +0200
+Subject: [PATCH] Fix compilation error with newer Vala versions
+
+Fixes #467
+---
+ src/font-manager/Collections.vala | 2 +-
+ src/font-manager/FontList.vala    | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/font-manager/Collections.vala b/src/font-manager/Collections.vala
+index 5e7f5cdb..43531e54 100644
+--- a/src/font-manager/Collections.vala
++++ b/src/font-manager/Collections.vala
+@@ -523,7 +523,7 @@ namespace FontManager {
+             var row = ((CollectionListRow) source.widget);
+             var drag_icon = new Gtk.Label(row.item_label.label);
+             drag_icon.add_css_class("FontManagerListRowDrag");
+-            var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
++            var gtk_drag_icon = new Gtk.DragIcon.get_for_drag(drag);
+             gtk_drag_icon.set_child(drag_icon);
+             return;
+         }
+diff --git a/src/font-manager/FontList.vala b/src/font-manager/FontList.vala
+index c8b170cb..9720dc2b 100644
+--- a/src/font-manager/FontList.vala
++++ b/src/font-manager/FontList.vala
+@@ -669,7 +669,7 @@ namespace FontManager {
+             widget_set_name(drag_count, "FontManagerListDragCount");
+             drag_icon.add_overlay(drag_count);
+             drag_count.set_label(selected_items.length.to_string());
+-            var gtk_drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
++            var gtk_drag_icon = new Gtk.DragIcon.get_for_drag(drag);
+             gtk_drag_icon.set_child(drag_icon);
+             return;
+         }
diff --git a/pkgs/by-name/fo/font-manager/package.nix b/pkgs/by-name/fo/font-manager/package.nix
index 67b1d25e985b..cddd1493fdbd 100644
--- a/pkgs/by-name/fo/font-manager/package.nix
+++ b/pkgs/by-name/fo/font-manager/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/FontManager/font-manager/commit/cc0c148d90741e39615e3380d283f684a052dd94.patch";
       hash = "sha256-bRn+jVjBu6ZqmQCErgcqxv6OyFa4hkPYB5bvK7rEibA=";
     })
+    # TODO: drop this patch when merged upstream and released, see https://github.com/FontManager/font-manager/pull/468
+    ./fix-compilation-error-with-newer-vala-versions.patch
   ];
 
   nativeBuildInputs = [
