From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cpupower-gui: remove postinstall script
Date: Fri, 21 Aug 2026 11:55:22 +0000
Message-ID: <555034.patch.849bdd89a0a5@nixpkgs.nixlore.dev>
In-Reply-To: <555034@nixpkgs.nixlore.dev>
References: <555034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555034/commits/849bdd89a0a5dd860a4085b029b03da84ff64d37
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations outputs are the same before and after
---
 pkgs/by-name/cp/cpupower-gui/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cp/cpupower-gui/package.nix b/pkgs/by-name/cp/cpupower-gui/package.nix
index 65a32ad9288c..bb339176061d 100644
--- a/pkgs/by-name/cp/cpupower-gui/package.nix
+++ b/pkgs/by-name/cp/cpupower-gui/package.nix
@@ -4,12 +4,10 @@
   fetchFromGitHub,
   fetchpatch,
   appstream-glib,
-  desktop-file-utils,
   gettext,
   glib,
   gobject-introspection,
   gtk3,
-  hicolor-icon-theme,
   libappindicator,
   libhandy,
   meson,
@@ -51,11 +49,9 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = [
     appstream-glib
-    desktop-file-utils # needed for update-desktop-database
     gettext
     glib # needed for glib-compile-schemas
     gobject-introspection # need for gtk namespace to be available
-    hicolor-icon-theme # needed for postinstall script
     meson
     ninja
     pkg-config
@@ -79,8 +75,15 @@ python3Packages.buildPythonApplication rec {
     "-Dsystemddir=${placeholder "out"}/lib/systemd"
   ];
 
-  preConfigure = ''
-    patchShebangs build-aux/meson/postinstall.py
+  # Drop the post-install script; NixOS updates desktop database and icon cache itself
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "meson.add_install_script('build-aux/meson/postinstall.py')" ""
+  '';
+
+  # glib's setup hook only relocates the schemas, it does not compile them
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
   dontWrapGApps = true;
