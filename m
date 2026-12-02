From: "Guekka" <39066502+Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3: backport Wayland monitor cleanup
Date: Wed, 02 Dec 2026 14:42:55 +0000
Message-ID: <596651.patch.d42c9808e600@nixpkgs.nixlore.dev>
In-Reply-To: <596651@nixpkgs.nixlore.dev>
References: <596651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596651/commits/d42c9808e600b8f5c960de06f330cb36628c1bdf
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk3/package.nix              |  3 +++
 .../gtk3-wayland-monitor-lifetime.patch       | 20 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtk3/patches/gtk3-wayland-monitor-lifetime.patch

diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
index cd16a9e5b312..50d6a20cb12a 100644
--- a/pkgs/by-name/gt/gtk3/package.nix
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -97,6 +97,9 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./patches/3.0-immodules.cache.patch
     ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
+    # Backport this upstream fix until it is included in a GTK 3 release.
+    # https://gitlab.gnome.org/GNOME/gtk/-/commit/692439ec8d41008f9d9726359013f44d8473ad7b
+    ./patches/gtk3-wayland-monitor-lifetime.patch
     # Backport of MR 5531 to fix sincos detection with clang
     # Adds proper headers and -D_GNU_SOURCE to function checks
     # MR 5531 was only merged into GTK 4, never backported to gtk-3-24
diff --git a/pkgs/by-name/gt/gtk3/patches/gtk3-wayland-monitor-lifetime.patch b/pkgs/by-name/gt/gtk3/patches/gtk3-wayland-monitor-lifetime.patch
new file mode 100644
index 000000000000..9ad4d0311120
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3/patches/gtk3-wayland-monitor-lifetime.patch
@@ -0,0 +1,20 @@
+From 692439ec8d41008f9d9726359013f44d8473ad7b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Jonas=20=C3=85dahl?= <jadahl@gmail.com>
+Date: Sun, 7 Jun 2026 10:14:35 +0200
+Subject: [PATCH] monitor/wayland: Don't leak zxdg_output_v1 proxy
+
+Part-of: <https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/10014>
+---
+ gdk/wayland/gdkmonitor-wayland.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/gdk/wayland/gdkmonitor-wayland.c b/gdk/wayland/gdkmonitor-wayland.c
+index 68591df55b2..8aa6e5731f7 100644
+--- a/gdk/wayland/gdkmonitor-wayland.c
++++ b/gdk/wayland/gdkmonitor-wayland.c
+@@ -38,6 +38,7 @@ gdk_wayland_monitor_finalize (GObject *object)
+   g_free (monitor->name);
+   wl_output_destroy (monitor->output);
++  g_clear_pointer (&monitor->xdg_output, zxdg_output_v1_destroy);
+   G_OBJECT_CLASS (gdk_wayland_monitor_parent_class)->finalize (object);
+ }
