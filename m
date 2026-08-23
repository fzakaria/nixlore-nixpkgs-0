From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gplates: 2.5.0-dev3 -> 2.6.0-unstable-2026-08-18
Date: Sun, 23 Aug 2026 14:26:53 +0000
Message-ID: <555754.patch.e096e18aa687@nixpkgs.nixlore.dev>
In-Reply-To: <555754@nixpkgs.nixlore.dev>
References: <555754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555754/commits/e096e18aa6878c5cdca972c282c5d1e0b13f56db
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gplates/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
index c633abc22243..4bc28098d800 100644
--- a/pkgs/by-name/gp/gplates/package.nix
+++ b/pkgs/by-name/gp/gplates/package.nix
@@ -16,7 +16,8 @@
   mpfr,
   proj,
   python3,
-  libsForQt5,
+  qt6Packages,
+  gtk3,
 }:
 
 let
@@ -35,20 +36,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gplates";
-  version = "2.5.0-dev3";
+  version = "2.6.0-47";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "GPlates";
     repo = "GPlates";
-    rev = "e3ec5a4ee58147d21d8b42050c4c7e78f861f21c";
-    hash = "sha256-/y+fozK6DvoVuS1I1ZdWtRwy+M/XRFyLDWHcUFu2++M=";
+    tag = "GPlates-${finalAttrs.version}";
+    hash = "sha256-sKhOMZm5ctXTxq0sLw1iDaqxf76yw4iFEorQ8jupGHk=";
   };
 
   nativeBuildInputs = [
     cmake
     doxygen
     graphviz
-    libsForQt5.wrapQtAppsHook
+    python
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -57,16 +62,25 @@ stdenv.mkDerivation (finalAttrs: {
     gdal
     glew
     gmp
+    gtk3
     libGL
     libGLU
     libsm
     mpfr
     proj
     python
-    libsForQt5.qtxmlpatterns
-    libsForQt5.qwt
+    qt6Packages.qt5compat
+    qt6Packages.qwt
   ];
 
+  preFixup = ''
+    qtWrapperArgs+=(
+      --set PYTHONHOME "${python}"
+      --set PYTHONPATH "${python}/${python.sitePackages}"
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+  '';
+
   meta = {
     description = "Desktop software for the interactive visualisation of plate-tectonics";
     mainProgram = "gplates";
