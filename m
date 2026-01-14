From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] q4wine: migrate to by-name
Date: Wed, 14 Jan 2026 00:32:14 +0000
Message-ID: <479881.patch.bad67f4f1ac7@nixpkgs.nixlore.dev>
In-Reply-To: <479881@nixpkgs.nixlore.dev>
References: <479881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479881/commits/bad67f4f1ac73ad1ffab0f8828fa47cafdf9e5e0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/q4wine/default.nix | 63 -----------------------
 pkgs/by-name/q4/q4wine/package.nix        | 60 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 60 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/misc/q4wine/default.nix
 create mode 100644 pkgs/by-name/q4/q4wine/package.nix

diff --git a/pkgs/applications/misc/q4wine/default.nix b/pkgs/applications/misc/q4wine/default.nix
deleted file mode 100644
index 5a93c793e10f..000000000000
--- a/pkgs/applications/misc/q4wine/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  sqlite,
-  qtbase,
-  qtsvg,
-  qttools,
-  wrapQtAppsHook,
-  icoutils, # build and runtime deps.
-  wget,
-  fuseiso,
-  wine,
-  which, # runtime deps.
-}:
-
-stdenv.mkDerivation rec {
-  pname = "q4wine";
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "brezerk";
-    repo = "q4wine";
-    rev = "v${version}";
-    sha256 = "sha256-5rj+EDsOZib78gWT003a4IN23cZQftnhVggIdLN6f7I=";
-  };
-
-  buildInputs = [
-    sqlite
-    icoutils
-    qtbase
-    qtsvg
-    qttools
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  # Add runtime deps.
-  postInstall = ''
-    wrapProgram $out/bin/q4wine \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          icoutils
-          wget
-          fuseiso
-          wine
-          which
-        ]
-      }
-  '';
-
-  meta = {
-    homepage = "https://q4wine.brezblock.org.ua/";
-    description = "Qt GUI for Wine to manage prefixes and applications";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ rkitover ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/q4/q4wine/package.nix b/pkgs/by-name/q4/q4wine/package.nix
new file mode 100644
index 000000000000..23f35e220974
--- /dev/null
+++ b/pkgs/by-name/q4/q4wine/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  sqlite,
+  qt6,
+  icoutils, # build and runtime deps.
+  wget,
+  fuseiso,
+  wine,
+  which, # runtime deps.
+}:
+
+stdenv.mkDerivation rec {
+  pname = "q4wine";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "brezerk";
+    repo = "q4wine";
+    rev = "v${version}";
+    sha256 = "sha256-5rj+EDsOZib78gWT003a4IN23cZQftnhVggIdLN6f7I=";
+  };
+
+  buildInputs = [
+    sqlite
+    icoutils
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  # Add runtime deps.
+  postInstall = ''
+    wrapProgram $out/bin/q4wine \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          icoutils
+          wget
+          fuseiso
+          wine
+          which
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "https://q4wine.brezblock.org.ua/";
+    description = "Qt GUI for Wine to manage prefixes and applications";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ rkitover ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ca745747ca7..a2e1933dc639 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9598,8 +9598,6 @@ with pkgs;
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
-  q4wine = kdePackages.callPackage ../applications/misc/q4wine { };
-
   googleearth-pro = libsForQt5.callPackage ../applications/misc/googleearth-pro { };
 
   gpsbabel-gui = gpsbabel.override {
