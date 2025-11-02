From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] entangle: Switch to girepository-2.0
Date: Sun, 02 Nov 2025 20:05:52 +0000
Message-ID: <457894.patch.197691f232b6@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/197691f232b6785148a55ab1b23d08d0f0409536
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.

https://github.com/GNOME/glib/commit/f55b18e11e88bd58f20ce9d7f3c29ccf9e17514e
---
 .../en/entangle/girepository-2.0.patch        | 39 +++++++++++++++++++
 pkgs/by-name/en/entangle/package.nix          |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/en/entangle/girepository-2.0.patch

diff --git a/pkgs/by-name/en/entangle/girepository-2.0.patch b/pkgs/by-name/en/entangle/girepository-2.0.patch
new file mode 100644
index 000000000000..7454480bc3fa
--- /dev/null
+++ b/pkgs/by-name/en/entangle/girepository-2.0.patch
@@ -0,0 +1,39 @@
+diff --git a/src/entangle-main.c b/src/entangle-main.c
+index 970bfee..8bc16eb 100644
+--- a/src/entangle-main.c
++++ b/src/entangle-main.c
+@@ -21,7 +21,7 @@
+ #include <locale.h>
+ #include <stdio.h>
+ 
+-#include <girepository.h>
++#include <girepository/girepository.h>
+ #include <glib/gi18n.h>
+ #include <gst/gst.h>
+ #include <gtk/gtk.h>
+@@ -80,7 +80,11 @@ main(int argc, char **argv)
+     gst_init(NULL, NULL);
+ 
+     if (ins) {
+-        g_irepository_dump(ins, NULL);
++        char **ins_args;
++        ins_args = g_strsplit(ins, ",", 2);
++        if (g_strv_length(ins_args) == 2)
++            gi_repository_dump(ins_args[0], ins_args[1], NULL);
++        g_strfreev(ins_args);
+         return 0;
+     }
+ 
+diff --git a/src/frontend/entangle-application.c b/src/frontend/entangle-application.c
+index 3e3e1af..f7c03d5 100644
+--- a/src/frontend/entangle-application.c
++++ b/src/frontend/entangle-application.c
+@@ -470,7 +470,7 @@ entangle_application_init(EntangleApplication *app)
+     app->activeCameras = entangle_camera_list_new_active();
+     app->supportedCameras = entangle_camera_list_new_supported();
+ 
+-    g_irepository_require(g_irepository_get_default(), "Peas", "1.0", 0, NULL);
++    gi_repository_require(gi_repository_dup_default(), "Peas", "1.0", 0, NULL);
+ 
+     userdir =
+         g_build_filename(g_get_user_config_dir(), "entangle/plugins", NULL);
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index bfd5c8dbae19..9ab3e2973b29 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -51,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Switch to girepository-2.0
+    # https://src.fedoraproject.org/rpms/libpeas1/pull-request/3
+    ./girepository-2.0.patch
+
     # Fix build with meson 0.61, can be removed on next update
     # https://gitlab.com/entangle/entangle/-/issues/67
     (fetchpatch {
