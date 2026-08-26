From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-manager: fix build
Date: Wed, 26 Aug 2026 22:06:20 +0000
Message-ID: <556842.patch.3f8a5f6ab10b@nixpkgs.nixlore.dev>
In-Reply-To: <556842@nixpkgs.nixlore.dev>
References: <556842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556842/commits/3f8a5f6ab10ba81deef8ff9b5cea51cab4260f15
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A font-manager` from x86_64-linux.
---
 pkgs/by-name/fo/font-manager/package.nix      |  4 ++
 ...ation-error-with-newer-Vala-versions.patch | 37 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fo/font-manager/pr-468-Fix-compilation-error-with-newer-Vala-versions.patch

diff --git a/pkgs/by-name/fo/font-manager/package.nix b/pkgs/by-name/fo/font-manager/package.nix
index 67b1d25e985b..0283a32d0e12 100644
--- a/pkgs/by-name/fo/font-manager/package.nix
+++ b/pkgs/by-name/fo/font-manager/package.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/FontManager/font-manager/commit/cc0c148d90741e39615e3380d283f684a052dd94.patch";
       hash = "sha256-bRn+jVjBu6ZqmQCErgcqxv6OyFa4hkPYB5bvK7rEibA=";
     })
+    # Build fix for https://github.com/FontManager/font-manager/issues/467
+    # Vendored from https://github.com/FontManager/font-manager/pull/468
+    # Drop or switch to `fetchpatch` once upstream merges a fix.
+    ./pr-468-Fix-compilation-error-with-newer-Vala-versions.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/fo/font-manager/pr-468-Fix-compilation-error-with-newer-Vala-versions.patch b/pkgs/by-name/fo/font-manager/pr-468-Fix-compilation-error-with-newer-Vala-versions.patch
new file mode 100644
index 000000000000..570682b89157
--- /dev/null
+++ b/pkgs/by-name/fo/font-manager/pr-468-Fix-compilation-error-with-newer-Vala-versions.patch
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
+index 5e7f5cdbfe4cd7a36358866e7f65b12accd7f697..43531e5413d3a35023b4233bd225cd140f18bdb1 100644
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
+index c8b170cb1cc8160883c94fe035a4e7d625b81173..9720dc2bc6c2ca65f5c77db2a85638f65166fddc 100644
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
