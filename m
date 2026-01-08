From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] libproxy: enable MinGW
Date: Thu, 08 Jan 2026 16:06:50 +0000
Message-ID: <478115.patch.ba4d4bbc71cf@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/ba4d4bbc71cf655fcd460a6eeeab5054279c9d98
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow Windows in meta.platforms
- Install backend module in bindir (runtime DLL loading on Windows)
- Disable duktape backend on MinGW (not needed for Qt)
Refs: MSYS2 mingw-w64-libproxy.
---
 .../li/libproxy/install-backend-bindir.patch  | 13 +++++++
 pkgs/by-name/li/libproxy/package.nix          | 34 +++++++++++--------
 2 files changed, 33 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/li/libproxy/install-backend-bindir.patch

diff --git a/pkgs/by-name/li/libproxy/install-backend-bindir.patch b/pkgs/by-name/li/libproxy/install-backend-bindir.patch
new file mode 100644
index 000000000000..fa296539c46c
--- /dev/null
+++ b/pkgs/by-name/li/libproxy/install-backend-bindir.patch
@@ -0,0 +1,13 @@
+--- a/src/backend/meson.build
++++ b/src/backend/meson.build
+@@ -38,8 +38,7 @@
+   dependencies: px_backend_deps,
+   c_args: px_backend_c_args,
+   install: true,
+-  install_dir: pkglibdir,
+-  install_rpath: pkglibdir
++  install_dir: get_option('bindir')
+ )
+ 
+ px_backend_dep = declare_dependency(
+
diff --git a/pkgs/by-name/li/libproxy/package.nix b/pkgs/by-name/li/libproxy/package.nix
index 8c641d3770b9..6b3f44765fc8 100644
--- a/pkgs/by-name/li/libproxy/package.nix
+++ b/pkgs/by-name/li/libproxy/package.nix
@@ -41,19 +41,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CSI6GrTDBoYR6RFAQvgNjwzkMk8oXatEMpsv5FYB5eE=";
   };
 
-  patches = [
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # Disable schema presence detection, it would fail because it cannot be autopatched,
-    # and it will be hardcoded by the next patch anyway.
-    ./skip-gsettings-detection.patch
+  patches =
+    # On Windows/MinGW, libproxy loads backend modules via the DLL search path.
+    # Installing the backend into bindir makes it discoverable at runtime (MSYS2 does this).
+    lib.optionals stdenv.hostPlatform.isMinGW [
+      ./install-backend-bindir.patch
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      # Disable schema presence detection, it would fail because it cannot be autopatched,
+      # and it will be hardcoded by the next patch anyway.
+      ./skip-gsettings-detection.patch
 
-    # Hardcode path to Settings schemas for GNOME & related desktops.
-    # Otherwise every app using libproxy would need to be wrapped individually.
-    (replaceVars ./hardcode-gsettings.patch {
-      gds = glib.getSchemaPath gsettings-desktop-schemas;
-    })
-  ];
+      # Hardcode path to Settings schemas for GNOME & related desktops.
+      # Otherwise every app using libproxy would need to be wrapped individually.
+      (replaceVars ./hardcode-gsettings.patch {
+        gds = glib.getSchemaPath gsettings-desktop-schemas;
+      })
+    ];
 
   postPatch = ''
     # Fix running script that will try to install git hooks.
@@ -98,7 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dconfig-gnome=false"
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  # Don't try to run tests when the build machine can't execute host binaries
+  # (e.g. MinGW cross builds).
+  doCheck = !stdenv.hostPlatform.isDarwin && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
@@ -132,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library that provides automatic proxy configuration management";
     homepage = "https://libproxy.github.io/libproxy/";
     license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows;
     badPlatforms = [
       # Mandatory libpxbackend-1.0 shared library.
       lib.systems.inspect.platformPatterns.isStatic
