From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.lomiri-gallery-app: 3.1.1 -> 3.2.1
Date: Mon, 26 Oct 2026 19:25:31 +0000
Message-ID: <579357.patch.8708b91cc81c@nixpkgs.nixlore.dev>
In-Reply-To: <579357@nixpkgs.nixlore.dev>
References: <579357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579357/commits/8708b91cc81c96e65353ac2bff536abcb9305d35
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-gallery-app.nix            | 16 ++++++--
 .../lomiri-gallery-app/default.nix            | 40 ++++++++++++-------
 2 files changed, 37 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/lomiri-gallery-app.nix b/nixos/tests/lomiri-gallery-app.nix
index f0bb00ef35a7..244c37be49c4 100644
--- a/nixos/tests/lomiri-gallery-app.nix
+++ b/nixos/tests/lomiri-gallery-app.nix
@@ -19,6 +19,14 @@ let
 
       let
         format = lib.lists.last (lib.strings.splitString "." file);
+        burgerMenuCategory = lib.lists.head (lib.strings.splitString "/" file);
+        burgerMenuYCoord =
+          {
+            "Pictures" = "180";
+            "Videos" = "220";
+          }
+          .${burgerMenuCategory}
+            or (throw "nixosTests.lomiri-gallery-app.format-${format}: don't know at what Y coordinate the '${burgerMenuCategory} category is");
       in
 
       {
@@ -134,7 +142,7 @@ let
 
           with subtest("lomiri gallery finds files"):
               machine.succeed("lomiri-gallery-app >&2 &")
-              machine.wait_for_console_text("qq= AlbumsOverview") # logged when album page actually gets loaded
+              machine.wait_for_console_text("media files loaded")
               machine.sleep(10)
               machine.send_key("alt-f10")
               machine.sleep(5)
@@ -142,7 +150,7 @@ let
 
               machine.succeed("xdotool mousemove 30 40 click 1") # burger menu for categories
               machine.sleep(2)
-              machine.succeed("xdotool mousemove 30 180 click 1") # photos
+              machine.succeed("xdotool mousemove 30 ${burgerMenuYCoord} click 1") # category for file
               machine.sleep(2)
               machine.screenshot("lomiri-gallery_photos")
 
@@ -240,7 +248,7 @@ in
 
         with subtest("lomiri gallery launches"):
             machine.succeed("lomiri-gallery-app >&2 &")
-            machine.wait_for_console_text("qq= AlbumsOverview") # logged when album page actually gets loaded
+            machine.wait_for_console_text("media files loaded")
             machine.sleep(10)
             machine.send_key("alt-f10")
             machine.sleep(5)
@@ -254,7 +262,7 @@ in
 
         with subtest("lomiri gallery localisation works"):
             machine.succeed("env LANG=de_DE.UTF-8 lomiri-gallery-app >&2 &")
-            machine.wait_for_console_text("qq= AlbumsOverview") # logged when album page actually gets loaded
+            machine.wait_for_console_text("media files loaded")
             machine.sleep(10)
             machine.send_key("alt-f10")
             machine.sleep(5)
diff --git a/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
index 7ab53bf38eb2..9f327f6921de 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
@@ -24,30 +24,40 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-gallery-app";
-  version = "3.1.1";
+  version = "3.2.1";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/apps/lomiri-gallery-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5/mZszPEsSZqgioJ+Mc7+0gEcpUKr7n/LgyXJ20P2Zg=";
+    hash = "sha256-DdZzLhkOu9ZevcFasAVTRE1ocYvhvTz9jX8U0QnwCig=";
   };
 
-  postPatch = ''
+  postPatch =
     # Make splash path in desktop file relative
-    substituteInPlace desktop/lomiri-gallery-app.desktop.in.in \
-      --replace-fail 'X-Lomiri-Splash-Image=@SPLASH@' 'X-Lomiri-Splash-Image=lomiri-app-launch/splash/lomiri-gallery-app.svg'
-
+    ''
+      substituteInPlace desktop/lomiri-gallery-app.desktop.in.in \
+        --replace-fail \
+          'X-Lomiri-Splash-Image=@SPLASH@' \
+          'X-Lomiri-Splash-Image=lomiri-app-launch/splash/lomiri-gallery-app.svg'
+    ''
     # Tried to open videos via 'gio open video://', don't know how this is supposed to be set up yet
     # Just leave it as file:// schema, which resolves fine
-    substituteInPlace rc/qml/MediaViewer/SingleMediaViewer.qml \
-      --replace-fail '"file://", "video://"' '"file://", "file://"'
-
+    + ''
+      substituteInPlace rc/qml/Components/SingleMediaViewer.qml \
+        --replace-fail \
+          '"file://", "video://"' \
+          '"file://", "file://"'
+    ''
     # This makes it harder to see what went wrong in the tests
-    substituteInPlace tests/unittests/mediaobjectfactory/CMakeLists.txt \
-      --replace-fail ' -xunitxml -o test_mediaobjectfactory.xml' ""
-  '';
+    + ''
+      substituteInPlace tests/unittests/mediaobjectfactory/CMakeLists.txt \
+        --replace-fail \
+          ' -xunitxml -o test_mediaobjectfactory.xml' \
+          ""
+    '';
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -75,9 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "CLICK_MODE" false)
-    (lib.cmakeBool "INSTALL_TESTS" false)
-    (lib.cmakeFeature "OpenGL_GL_PREFERENCE" "GLVND")
+    (lib.strings.cmakeBool "CLICK_MODE" false)
+    (lib.strings.cmakeBool "INSTALL_TESTS" false)
+    (lib.strings.cmakeFeature "OpenGL_GL_PREFERENCE" "GLVND")
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
