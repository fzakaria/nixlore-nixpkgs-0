From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] openscad-unstable: use libsForQt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:38 +0000
Message-ID: <528188.patch.40b97a463938@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/40b97a4639388e9ea2eafcb8cb6e4ed9092b4743
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 79 +++++++++----------
 1 file changed, 38 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 269851c6005b..c249fbde359a 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -72,52 +72,49 @@ clangStdenv.mkDerivation rec {
     bison
     cmake
     flex
-    libsForQt5.qt5.wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
     llvmPackages.bintools
     wrapGAppsHook3
     ninja
     pkg-config
   ];
-  buildInputs =
-    with libsForQt5;
-    with qt5;
-    [
-      catch2_3
-      clipper2
-      glm
-      onetbb
-      mimalloc
-      boost
-      cairo
-      cgal
-      double-conversion
-      eigen
-      fontconfig
-      freetype
-      glib
-      gmp
-      opencsg
-      harfbuzz
-      hidapi
-      lib3mf
-      libspnav
-      libzip
-      manifold
-      mpfr
-      qscintilla
-      qtbase
-      qtmultimedia
-    ]
-    ++ lib.optionals clangStdenv.hostPlatform.isLinux [
-      libxdmcp
-      libice
-      libsm
-      wayland
-      wayland-protocols
-      qtwayland
-      libGLU
-    ]
-    ++ lib.optional clangStdenv.hostPlatform.isDarwin qtmacextras;
+  buildInputs = [
+    catch2_3
+    clipper2
+    glm
+    onetbb
+    mimalloc
+    boost
+    cairo
+    cgal
+    double-conversion
+    eigen
+    fontconfig
+    freetype
+    glib
+    gmp
+    opencsg
+    harfbuzz
+    hidapi
+    lib3mf
+    libspnav
+    libzip
+    manifold
+    mpfr
+    libsForQt5.qscintilla
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+    libxdmcp
+    libice
+    libsm
+    wayland
+    wayland-protocols
+    libsForQt5.qtwayland
+    libGLU
+  ]
+  ++ lib.optional clangStdenv.hostPlatform.isDarwin libsForQt5.qtmacextras;
   cmakeFlags = [
     "-DEXPERIMENTAL=ON" # enable experimental options
     "-DSNAPSHOT=ON" # nightly icons
