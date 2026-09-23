From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lomiri.lomiri: 0.6.1 -> 0.6.2
Date: Wed, 23 Sep 2026 13:37:58 +0000
Message-ID: <566204.patch.bbbea849a3db@nixpkgs.nixlore.dev>
In-Reply-To: <566204@nixpkgs.nixlore.dev>
References: <566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566204/commits/bbbea849a3dbe3e5cf6cc442efe8d7d8bc358066
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix                        | 17 +++++
 .../lomiri/applications/lomiri/default.nix    | 62 ++++++++++---------
 2 files changed, 51 insertions(+), 28 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index ace66a668f34..f759f06928b6 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -292,6 +292,9 @@ let
             services.displayManager.defaultSession = lib.mkForce "lomiri";
 
             # Not setting wallpaper, as it breaks indicator OCR(?)
+            environment.variables = {
+              LOMIRI_RUNNING_IN_VM = "1";
+            };
           };
 
         enableOCR = true;
@@ -385,6 +388,10 @@ in
             greeters.lomiri.enable = true;
           };
           services.displayManager.defaultSession = lib.mkForce "none+icewm";
+
+          environment.variables = {
+            LOMIRI_RUNNING_IN_VM = "1";
+          };
         };
 
       enableOCR = true;
@@ -486,6 +493,10 @@ in
                 inherit (alacritty) meta;
               })
             ];
+
+            variables = {
+              LOMIRI_RUNNING_IN_VM = "1";
+            };
           };
 
           programs.dconf.profiles.user.databases = [
@@ -624,6 +635,8 @@ in
             etc."${wallpaperName}".source = wallpaperFile pkgs;
 
             variables = {
+              LOMIRI_RUNNING_IN_VM = "1";
+
               # So we can test what lomiri-content-hub is working behind the scenes
               LOMIRI_CONTENT_HUB_LOGGING_LEVEL = "2";
             };
@@ -780,6 +793,10 @@ in
 
             environment.etc."${wallpaperName}".source = wallpaperFile pkgs;
 
+            environment.variables = {
+              LOMIRI_RUNNING_IN_VM = "1";
+            };
+
             programs.dconf.profiles.user.databases = [
               (lomiriWallpaperDconfSettings pkgs)
             ];
diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
index 7309b76d3b8e..bab35adbb875 100644
--- a/pkgs/desktops/lomiri/applications/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri/default.nix
@@ -63,13 +63,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri";
     tag = finalAttrs.version;
-    hash = "sha256-BzkQNvQLDzeai8b3qZytmq6F/PwiRJ/F0XCB+NiKpm0=";
+    hash = "sha256-bjaZj78XZntYAZn8wZUgky4m4D56AZ9JgV7B43ZCNqc=";
   };
 
   patches = [
@@ -99,8 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Reduce desyncing of cursor
     (fetchpatch {
       name = "1005-lomiri-cursor-always-follow-cursor-position-from-mir.patch";
-      url = "https://salsa.debian.org/ubports-team/lomiri/-/raw/f3ba943006f5469a8a7aa24f232d6383afb3bc74/debian/patches/1005_cursor-always-follow-cursor-position-from-mir.patch";
-      hash = "sha256-FYWRHt3//gm3jT9dr35tH4PlZssMMA/zBhjkszgqTYo=";
+      url = "https://salsa.debian.org/ubports-team/lomiri/-/raw/84cde8264050d7c7995dc317a3f3d6688e80c839/debian/patches/1005_cursor-always-follow-cursor-position-from-mir.patch";
+      hash = "sha256-BDu3/XWG5GLXWleEJ1yXfuAKxzhojtyiTl2Iae01AI0=";
     })
 
     ./9901-lomiri-Disable-Wizard.patch
@@ -109,37 +109,43 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postPatch = ''
+  postPatch =
     # Written with a different qtmir branch in mind, but different branch breaks compat with some patches
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'qt5mir2server' 'qtmirserver'
-
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'qt5mir2server' 'qtmirserver'
+    ''
     # Need to replace prefix
-    substituteInPlace data/systemd-user/CMakeLists.txt \
-      --replace-fail 'pkg_get_variable(SYSTEMD_USER_UNIT_DIR systemd systemd_user_unit_dir)' 'pkg_get_variable(SYSTEMD_USER_UNIT_DIR systemd systemd_user_unit_dir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'
-
+    + ''
+      substituteInPlace data/systemd-user/CMakeLists.txt \
+        --replace-fail 'pkg_get_variable(SYSTEMD_USER_UNIT_DIR systemd systemd_user_unit_dir)' 'pkg_get_variable(SYSTEMD_USER_UNIT_DIR systemd systemd_user_unit_dir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'
+    ''
     # Don't embed full paths into regular desktop files (but do embed them into lightdm greeter one)
-    substituteInPlace data/{indicators-client,lomiri}.desktop.in.in \
-      --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/' ""
-
+    + ''
+      substituteInPlace data/{indicators-client,lomiri}.desktop.in.in \
+        --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/' ""
+    ''
     # Exclude tests that don't compile (Mir headers these relied on were removed in mir 2.9)
     # fatal error: mirtest/mir/test/doubles/stub_surface.h: No such file or directory
-    substituteInPlace tests/mocks/CMakeLists.txt \
-      --replace-fail 'add_subdirectory(QtMir/Application)' ""
-
+    + ''
+      substituteInPlace tests/mocks/CMakeLists.txt \
+        --replace-fail 'add_subdirectory(QtMir/Application)' ""
+    ''
     # Seems like the Debian patch that added this didn't read the lightdm greeter entry properly, so everything gets passed twice
-    substituteInPlace data/lomiri-greeter.desktop.in.in \
-      --replace-fail 'lomiri-greeter-wrapper @CMAKE_INSTALL_FULL_BINDIR@/lomiri --mode=greeter' 'lomiri-greeter-wrapper'
-    substituteInPlace data/lomiri-greeter-wrapper \
-      --replace-fail 'LOMIRI_BINARY:-lomiri' "LOMIRI_BINARY:-$out/bin/lomiri"
-
+    + ''
+      substituteInPlace data/lomiri-greeter.desktop.in.in \
+        --replace-fail 'lomiri-greeter-wrapper @CMAKE_INSTALL_FULL_BINDIR@/lomiri --mode=greeter' 'lomiri-greeter-wrapper'
+      substituteInPlace data/lomiri-greeter-wrapper \
+        --replace-fail 'LOMIRI_BINARY:-lomiri' "LOMIRI_BINARY:-$out/bin/lomiri"
+    ''
     # Look up default wallpaper in current system
-    substituteInPlace plugins/Utils/constants.cpp \
-      --replace-fail '/usr/share/backgrounds' '/run/current-system/sw/share/wallpapers'
-  ''
-  + lib.optionalString finalAttrs.finalPackage.doCheck ''
-    patchShebangs tests/whitespace/check_whitespace.py
-  '';
+    + ''
+      substituteInPlace plugins/Utils/constants.cpp \
+        --replace-fail '/usr/share/backgrounds' '/run/current-system/sw/share/wallpapers'
+    ''
+    + lib.optionalString finalAttrs.finalPackage.doCheck ''
+      patchShebangs tests/whitespace/check_whitespace.py
+    '';
 
   strictDeps = true;
 
