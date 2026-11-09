From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] variety: 0.9.0-b1 -> 0.9.2
Date: Mon, 09 Nov 2026 18:14:52 +0000
Message-ID: <585616.patch.4a89e6f51961@nixpkgs.nixlore.dev>
In-Reply-To: <585616@nixpkgs.nixlore.dev>
References: <585616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585616/commits/4a89e6f51961f79775f9b9c713ec4354112d1487
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variety/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index 5ded3a85b428..adbe7bef81dc 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -6,7 +6,6 @@
   gobject-introspection,
   gtk3,
   hicolor-icon-theme,
-  intltool,
   libnotify,
   librsvg,
   runtimeShell,
@@ -22,18 +21,17 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "variety";
-  version = "0.9.0-b1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "varietywalls";
     repo = "variety";
     tag = finalAttrs.version;
-    hash = "sha256-uDQZfWY0RuTsdD/IxpjzSTMMtNq632VAwAjB+CeUIbw=";
+    hash = "sha256-RIbGBlsaI87F+FSfoww8OxXSqA9G6sEkjHwZc6rUBu4=";
   };
 
   nativeBuildInputs = [
-    intltool
     wrapGAppsHook3
     gobject-introspection
   ];
@@ -58,14 +56,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
       beautifulsoup4
       configobj
       dbus-python
-      distutils-extra
       httplib2
       lxml
+      packaging
       pillow
       pycairo
       pygobject3
       requests
-      setuptools
     ]
     ++ lib.optional fehSupport feh
     ++ lib.optional imagemagickSupport imagemagick;
@@ -91,7 +88,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postInstall = ''
     mkdir -p $out/share/applications
-    intltool-merge --desktop-style po variety.desktop.in $out/share/applications/variety.desktop
+    cp variety.desktop $out/share/applications/variety.desktop
 
     mkdir -p $out/share/icons/hicolor/scalable/apps
     cp variety/data/icons/scalable/apps/variety.svg $out/share/icons/hicolor/scalable/apps/variety.svg
@@ -115,7 +112,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       Variety also includes a range of image effects, such as oil painting and
       blur, as well as options to layer quotes and a clock onto the background.
     '';
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       p3psi
       zfnmxt
