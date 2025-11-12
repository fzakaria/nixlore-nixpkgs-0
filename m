From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbe: migrate to pkgs/by-name and modernize derivation
Date: Wed, 12 Nov 2025 01:03:43 +0000
Message-ID: <460821.patch.b08c312cde72@nixpkgs.nixlore.dev>
In-Reply-To: <460821@nixpkgs.nixlore.dev>
References: <460821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460821/commits/b08c312cde724bee684e95423f521e58f938b023
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Moved package from pkgs/games/the-butterfly-effect/default.nix
  to pkgs/by-name/tb/tbe/package.nix
- Switched from mkDerivation rec to stdenv.mkDerivation with finalAttrs
- Updated fetchFromGitHub to use `hash` instead of `sha256`
- Consolidated Qt dependencies under libsForQt5
- Adjusted meta attributes to use lib.* directly
- Removed old entry from all-packages.nix
---
 pkgs/by-name/tb/tbe/package.nix             | 61 +++++++++++++++++++++
 pkgs/games/the-butterfly-effect/default.nix | 61 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/tb/tbe/package.nix
 delete mode 100644 pkgs/games/the-butterfly-effect/default.nix

diff --git a/pkgs/by-name/tb/tbe/package.nix b/pkgs/by-name/tb/tbe/package.nix
new file mode 100644
index 000000000000..2e69e17b32b3
--- /dev/null
+++ b/pkgs/by-name/tb/tbe/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tbe";
+  version = "0.9.3.1";
+
+  src = fetchFromGitHub {
+    owner = "kaa-ching";
+    repo = "tbe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UnvFr/ofk6CgtBv6ua8XjZAWScFGfeNx+is5Q8Zl4qk=";
+  };
+
+  postPatch = ''
+    sed '1i#include <vector>' -i src/model/World.h
+
+    # fix translations not building: https://gitlab.kitware.com/cmake/cmake/-/issues/21931
+    substituteInPlace i18n/CMakeLists.txt --replace qt5_create_translation qt_add_translation
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace src/Box2D/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ (with libsForQt5; [
+    qttools
+    wrapQtAppsHook
+  ]);
+
+  buildInputs = with libsForQt5; [
+    qtbase
+    qtsvg
+  ];
+  strictDeps = true;
+
+  installPhase = ''
+    make DESTDIR=.. install
+    mkdir -p $out/bin
+    cp ../usr/games/tbe $out/bin
+    cp -r ../usr/share $out/
+  '';
+
+  meta = {
+    description = "Physics-based game vaguely similar to Incredible Machine";
+    mainProgram = "tbe";
+    homepage = "http://the-butterfly-effect.org/";
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+  };
+})
diff --git a/pkgs/games/the-butterfly-effect/default.nix b/pkgs/games/the-butterfly-effect/default.nix
deleted file mode 100644
index 2c242faa2194..000000000000
--- a/pkgs/games/the-butterfly-effect/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  qttools,
-  wrapQtAppsHook,
-  qtbase,
-  qtsvg,
-}:
-
-mkDerivation rec {
-  pname = "tbe";
-  version = "0.9.3.1";
-
-  src = fetchFromGitHub {
-    owner = "kaa-ching";
-    repo = "tbe";
-    tag = "v${version}";
-    sha256 = "1ag2cp346f9bz9qy6za6q54id44d2ypvkyhvnjha14qzzapwaysj";
-  };
-
-  postPatch = ''
-    sed '1i#include <vector>' -i src/model/World.h
-
-    # fix translations not building: https://gitlab.kitware.com/cmake/cmake/-/issues/21931
-    substituteInPlace i18n/CMakeLists.txt --replace qt5_create_translation qt_add_translation
-
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required (VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace src/Box2D/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qtsvg
-  ];
-  strictDeps = true;
-
-  installPhase = ''
-    make DESTDIR=.. install
-    mkdir -p $out/bin
-    cp ../usr/games/tbe $out/bin
-    cp -r ../usr/share $out/
-  '';
-
-  meta = with lib; {
-    description = "Physics-based game vaguely similar to Incredible Machine";
-    mainProgram = "tbe";
-    homepage = "http://the-butterfly-effect.org/";
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-    license = licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc39c1553d5a..870df36051ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13195,8 +13195,6 @@ with pkgs;
     lua = lua5_2;
   };
 
-  tbe = libsForQt5.callPackage ../games/the-butterfly-effect { };
-
   teeworlds-server = teeworlds.override { buildClient = false; };
 
   tengine = callPackage ../servers/http/tengine {
