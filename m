From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_080/100]_gdk-pixbuf:_2.42.12_=E2=86=92_2.43.5?=
Date: Sat, 04 Oct 2025 22:30:04 +0000
Message-ID: <448659.patch.464287ff22fc@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/464287ff22fcdc5373b6a70fe2be0305bb54c976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/compare/2.42.12...2.43.5
---
 .../libraries/gdk-pixbuf/default.nix          |  8 ++---
 .../libraries/gdk-pixbuf/static-deps.patch    | 31 -------------------
 2 files changed, 4 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/libraries/gdk-pixbuf/static-deps.patch

diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index d1bebbdbbb3c..3dab817d4b35 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdk-pixbuf";
-  version = "2.42.12";
+  version = "2.43.5";
 
   outputs = [
     "out"
@@ -44,14 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
     in
     fetchurl {
       url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-      hash = "sha256-uVBbNEW5p+SM7TR2DDvLc+lm3zrJTJWhSMtmmrdI48c=";
+      hash = "sha256-pyPsJChCf4V7hyffu+nat3FCoT+20MR/lSIiUa42/xU=";
     };
 
   patches = [
     # Move installed tests to a separate output
     ./installed-tests-path.patch
-
-    ./static-deps.patch
   ];
 
   # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
@@ -90,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dgio_sniffing=false"
+    "-Dandroid=disabled"
+    "-Dglycin=disabled"
     (lib.mesonBool "gtk_doc" withIntrospection)
     (lib.mesonEnable "introspection" withIntrospection)
     (lib.mesonEnable "others" true)
diff --git a/pkgs/development/libraries/gdk-pixbuf/static-deps.patch b/pkgs/development/libraries/gdk-pixbuf/static-deps.patch
deleted file mode 100644
index da52e432b4e7..000000000000
--- a/pkgs/development/libraries/gdk-pixbuf/static-deps.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 1b7cac1cbdb7078f575a3222be451a9bf1ac35ec Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Wed, 31 Jan 2024 15:33:02 +0100
-Subject: [PATCH] build: add missing dependency to gdkpixbuf_dep
-
-This should match the dependencies passed to the library() call that
-creates gdkpixbuf.  Otherwise, linking the gdkpixbuf_bin executables
-will fail if -Ddefault_library=static, because static libraries don't
-carry dependency information themselves.
----
-Link: https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/merge_requests/161
-
- gdk-pixbuf/meson.build | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/gdk-pixbuf/meson.build b/gdk-pixbuf/meson.build
-index a11926eee..450484d68 100644
---- a/gdk-pixbuf/meson.build
-+++ b/gdk-pixbuf/meson.build
-@@ -269,7 +269,7 @@ endif
- gdkpixbuf_dep = declare_dependency(
-   link_with: gdkpixbuf,
-   include_directories: root_inc,
--  dependencies: gdk_pixbuf_deps,
-+  dependencies: [ gdk_pixbuf_deps, included_loaders_deps ],
-   sources: [ gdkpixbuf_enum_h, built_girs ],
- )
- meson.override_dependency('gdk-pixbuf-2.0', gdkpixbuf_dep)
--- 
-GitLab
-
