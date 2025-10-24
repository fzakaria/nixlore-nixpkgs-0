From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] pegasus-frontend: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:20 +0000
Message-ID: <455402.patch.9cc67cbcdc08@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/9cc67cbcdc08538e2f6e87167ef505deda68cf88
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 50 ++++++++++++++++++
 pkgs/games/pegasus-frontend/default.nix      | 53 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 50 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/pe/pegasus-frontend/package.nix
 delete mode 100644 pkgs/games/pegasus-frontend/default.nix

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
new file mode 100644
index 000000000000..942dc0b24d22
--- /dev/null
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  SDL2,
+  sqlite,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "pegasus-frontend";
+  version = "0-unstable-2024-11-11";
+
+  src = fetchFromGitHub {
+    owner = "mmatyas";
+    repo = "pegasus-frontend";
+    rev = "54362976fd4c6260e755178d97e9db51f7a896af";
+    fetchSubmodules = true;
+    hash = "sha256-DqtkvDg0oQL9hGB+6rNXe3sDBywvnqy9N31xfyl6nbI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    (with libsForQt5; [
+      qtbase
+      qtmultimedia
+      qtsvg
+      qtgraphicaleffects
+      qtx11extras
+    ])
+    ++ [
+      sqlite
+      SDL2
+    ];
+
+  meta = {
+    description = "Cross platform, customizable graphical frontend for launching emulators and managing your game collection";
+    mainProgram = "pegasus-fe";
+    homepage = "https://pegasus-frontend.org/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ tengkuizdihar ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
deleted file mode 100644
index 3f5244273c8b..000000000000
--- a/pkgs/games/pegasus-frontend/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  qtbase,
-  qtgraphicaleffects,
-  qtmultimedia,
-  qtsvg,
-  qttools,
-  qtx11extras,
-  SDL2,
-  sqlite,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "pegasus-frontend";
-  version = "0-unstable-2024-11-11";
-
-  src = fetchFromGitHub {
-    owner = "mmatyas";
-    repo = "pegasus-frontend";
-    rev = "54362976fd4c6260e755178d97e9db51f7a896af";
-    fetchSubmodules = true;
-    hash = "sha256-DqtkvDg0oQL9hGB+6rNXe3sDBywvnqy9N31xfyl6nbI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtsvg
-    qtgraphicaleffects
-    qtx11extras
-    sqlite
-    SDL2
-  ];
-
-  meta = with lib; {
-    description = "Cross platform, customizable graphical frontend for launching emulators and managing your game collection";
-    mainProgram = "pegasus-fe";
-    homepage = "https://pegasus-frontend.org/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ tengkuizdihar ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb91e16c9856..a7704edd6662 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3568,8 +3568,6 @@ with pkgs;
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
-  pegasus-frontend = libsForQt5.callPackage ../games/pegasus-frontend { };
-
   pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
 
   nifskope = libsForQt5.callPackage ../tools/graphics/nifskope { };
