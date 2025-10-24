From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] qtads: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:19 +0000
Message-ID: <455402.patch.ca5d528578f5@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/ca5d528578f5d437e942a0cfb2076ecae0079704
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtads/package.nix | 48 +++++++++++++++++++++++++++++++
 pkgs/games/qtads/default.nix      | 48 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/qt/qtads/package.nix
 delete mode 100644 pkgs/games/qtads/default.nix

diff --git a/pkgs/by-name/qt/qtads/package.nix b/pkgs/by-name/qt/qtads/package.nix
new file mode 100644
index 000000000000..ae92c2f70003
--- /dev/null
+++ b/pkgs/by-name/qt/qtads/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  SDL2,
+  fluidsynth,
+  libsndfile,
+  libvorbis,
+  mpg123,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qtads";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "realnc";
+    repo = "qtads";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KIqufpvl7zeUtDBXUOAZxBIbfv+s51DoSaZr3jol+bw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    fluidsynth
+    libsndfile
+    libvorbis
+    mpg123
+    qt5.qtbase
+  ];
+
+  meta = {
+    homepage = "https://realnc.github.io/qtads/";
+    description = "Multimedia interpreter for TADS games";
+    mainProgram = "qtads";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ orivej ];
+  };
+})
diff --git a/pkgs/games/qtads/default.nix b/pkgs/games/qtads/default.nix
deleted file mode 100644
index 90f6652ac658..000000000000
--- a/pkgs/games/qtads/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  SDL2,
-  fluidsynth,
-  libsndfile,
-  libvorbis,
-  mpg123,
-  qtbase,
-}:
-
-mkDerivation rec {
-  pname = "qtads";
-  version = "3.4.0";
-
-  src = fetchFromGitHub {
-    owner = "realnc";
-    repo = "qtads";
-    rev = "v${version}";
-    sha256 = "sha256-KIqufpvl7zeUtDBXUOAZxBIbfv+s51DoSaZr3jol+bw=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-  ];
-
-  buildInputs = [
-    SDL2
-    fluidsynth
-    libsndfile
-    libvorbis
-    mpg123
-    qtbase
-  ];
-
-  meta = with lib; {
-    homepage = "https://realnc.github.io/qtads/";
-    description = "Multimedia interpreter for TADS games";
-    mainProgram = "qtads";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d54e0b19b0..bb91e16c9856 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13191,8 +13191,6 @@ with pkgs;
 
   gscrabble = python3Packages.callPackage ../games/gscrabble { };
 
-  qtads = qt5.callPackage ../games/qtads { };
-
   ibmcloud-cli = callPackage ../tools/admin/ibmcloud-cli { stdenv = stdenvNoCC; };
 
   # used as base package for iortcw forks
