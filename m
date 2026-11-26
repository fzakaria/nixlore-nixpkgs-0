From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] openscad-unstable: use qt6
Date: Thu, 26 Nov 2026 19:48:23 +0000
Message-ID: <593792.patch.8075c1d1b20b@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/8075c1d1b20b34ee25bdd44ea66ccedca82a1c06
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index a9d31e52f073..9753dfdca1c9 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -28,7 +28,7 @@
   libGLU,
   libice,
   libsm,
-  libsForQt5,
+  qt6Packages,
   libspnav,
   libzip,
   manifold,
@@ -76,12 +76,13 @@ clangStdenv.mkDerivation rec {
     bison
     cmake
     flex
-    libsForQt5.wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
     llvmPackages.bintools
     wrapGAppsHook3
     ninja
     pkg-config
   ];
+
   buildInputs = [
     catch2_3
     clipper2
@@ -105,9 +106,10 @@ clangStdenv.mkDerivation rec {
     libzip
     manifold
     mpfr
-    libsForQt5.qscintilla
-    libsForQt5.qtbase
-    libsForQt5.qtmultimedia
+    qt6Packages.qt5compat
+    qt6Packages.qtbase
+    qt6Packages.qscintilla
+    qt6Packages.qtmultimedia
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     libxdmcp
@@ -115,10 +117,9 @@ clangStdenv.mkDerivation rec {
     libsm
     wayland
     wayland-protocols
-    libsForQt5.qtwayland
+    qt6Packages.qtwayland
     libGLU
-  ]
-  ++ lib.optional clangStdenv.hostPlatform.isDarwin libsForQt5.qtmacextras;
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "EXPERIMENTAL" true) # enable experimental options
@@ -126,6 +127,7 @@ clangStdenv.mkDerivation rec {
     (lib.cmakeBool "USE_BUILTIN_OPENCSG" false)
     (lib.cmakeBool "USE_BUILTIN_MANIFOLD" false)
     (lib.cmakeBool "USE_BUILTIN_CLIPPER2" false)
+    (lib.cmakeBool "USE_QT6" true)
     # Derive version from our unstable date
     (lib.cmakeFeature "OPENSCAD_VERSION" "${
       builtins.replaceStrings [ "-" ] [ "." ] unstable_date
@@ -134,10 +136,6 @@ clangStdenv.mkDerivation rec {
     # IPO
     (lib.cmakeBool "CMAKE_INTERPROCEDURAL_OPTIMIZATION" true)
 
-    # The sources enable this for only apple. We turn it off globally anyway to stay
-    # consistent.
-    (lib.cmakeBool "USE_QT6" false)
-
     # For tests
     (lib.cmakeFeature "VENV_DIR" "${python3withPackages}")
     (lib.cmakeFeature "VENV_BIN_PATH" "${python3withPackages}/bin")
