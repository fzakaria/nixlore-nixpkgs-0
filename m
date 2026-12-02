From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutter: fix segfault in `meta_wayland_init_egl`
Date: Wed, 02 Dec 2026 20:58:33 +0000
Message-ID: <596802.patch.787b7cacc9d1@nixpkgs.nixlore.dev>
In-Reply-To: <596802@nixpkgs.nixlore.dev>
References: <596802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596802/commits/787b7cacc9d1ff8aaa1df15f5cb9c697f8207c05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://gitlab.gnome.org/GNOME/mutter/-/work_items/5204
Upstream MR: https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/5470

Fixes https://github.com/NixOS/nixpkgs/issues/587731

(cherry picked from commit 655e0f0c230ff52f94ec345e6ff64f019d755d63)
---
 .../mu/mutter/mutter-fix-cogl-segfault.patch  | 35 +++++++++++++++++++
 pkgs/by-name/mu/mutter/package.nix            |  7 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/mu/mutter/mutter-fix-cogl-segfault.patch

diff --git a/pkgs/by-name/mu/mutter/mutter-fix-cogl-segfault.patch b/pkgs/by-name/mu/mutter/mutter-fix-cogl-segfault.patch
new file mode 100644
index 000000000000..fdb54d4d35cc
--- /dev/null
+++ b/pkgs/by-name/mu/mutter/mutter-fix-cogl-segfault.patch
@@ -0,0 +1,35 @@
+From 6081255a7fee3f2bfa0b1351a29cf7a3c3e26a0d Mon Sep 17 00:00:00 2001
+From: Thomas Booker <tw.booker@outlook.com>
+Date: Thu, 12 Nov 2026 21:55:37 +1300
+Subject: [PATCH] cogl: Fix possible null error return in set_egl_error
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+If set_egl_error gets EGL_SUCCESS it should still set error so that
+subsequent functions don't derefence a null pointer.
+
+Closes: #5204
+
+Co-authored-by: Michel Dänzer <mdaenzer@redhat.com>
+Co-authored-by: Tom Hunze <dev@thunze.de>
+---
+ cogl/cogl/cogl-renderer-egl.c | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/cogl/cogl/cogl-renderer-egl.c b/cogl/cogl/cogl-renderer-egl.c
+index a997b3d654..851ddbcfdd 100644
+--- a/cogl/cogl/cogl-renderer-egl.c
++++ b/cogl/cogl/cogl-renderer-egl.c
+@@ -104,8 +104,6 @@ set_egl_error (GError **error)
+     return;
+ 
+   error_number = eglGetError ();
+-  if (error_number == EGL_SUCCESS)
+-    return;
+ 
+   g_set_error_literal (error, COGL_EGL_ERROR,
+                        error_number,
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 5eb40334fa31..1c5c095cd287 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -85,6 +85,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DTEdh5AdvLlFGPuJME/r4whSzl2KS++p+H6Fxo7O794=";
   };
 
+  patches = [
+    # Fix segfault in `meta_wayland_init_egl`
+    # Upstream issue: https://gitlab.gnome.org/GNOME/mutter/-/work_items/5204
+    # Upstream MR: https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/5470
+    ./mutter-fix-cogl-segfault.patch
+  ];
+
   mesonFlags = [
     "-Dinstalled_tests=false" # TODO: enable these
     "-Dtests=disabled"
