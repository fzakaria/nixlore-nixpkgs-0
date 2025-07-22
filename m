From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] valeronoi: migrate to by-name
Date: Tue, 22 Jul 2025 16:32:47 +0000
Message-ID: <427499.patch.e2a7498c98eb@nixpkgs.nixlore.dev>
In-Reply-To: <427499@nixpkgs.nixlore.dev>
References: <427499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427499/commits/e2a7498c98ebc06c66ef4664a84b3bb9635bf53c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valeronoi/package.nix | 55 +++++++++++++++++++++++++++
 pkgs/tools/misc/valeronoi/default.nix | 55 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/va/valeronoi/package.nix
 delete mode 100644 pkgs/tools/misc/valeronoi/default.nix

diff --git a/pkgs/by-name/va/valeronoi/package.nix b/pkgs/by-name/va/valeronoi/package.nix
new file mode 100644
index 000000000000..9b43a8387dd7
--- /dev/null
+++ b/pkgs/by-name/va/valeronoi/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cgal,
+  cmake,
+  gpp,
+  mpfr,
+  qtbase,
+  qtimageformats,
+  qtsvg,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "valeronoi";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "ccoors";
+    repo = pname;
+    tag = "v${version}";
+    sha256 = "sha256-5KXVSIqWDkXnpO+qgBzFtbJb444RW8dIVXp8Y/aAOrk=";
+  };
+
+  buildInputs = [
+    boost
+    cgal
+    gpp
+    mpfr
+    qtbase
+    qtimageformats
+    qtsvg
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/ccoors/Valeronoi/";
+    description = "WiFi mapping companion app for Valetudo";
+    license = licenses.gpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [
+      nova-madeline
+      maeve
+    ];
+    mainProgram = "valeronoi";
+  };
+}
diff --git a/pkgs/tools/misc/valeronoi/default.nix b/pkgs/tools/misc/valeronoi/default.nix
deleted file mode 100644
index 9b43a8387dd7..000000000000
--- a/pkgs/tools/misc/valeronoi/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  cgal,
-  cmake,
-  gpp,
-  mpfr,
-  qtbase,
-  qtimageformats,
-  qtsvg,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "valeronoi";
-  version = "0.2.2";
-
-  src = fetchFromGitHub {
-    owner = "ccoors";
-    repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-5KXVSIqWDkXnpO+qgBzFtbJb444RW8dIVXp8Y/aAOrk=";
-  };
-
-  buildInputs = [
-    boost
-    cgal
-    gpp
-    mpfr
-    qtbase
-    qtimageformats
-    qtsvg
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/ccoors/Valeronoi/";
-    description = "WiFi mapping companion app for Valetudo";
-    license = licenses.gpl3Only;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
-      nova-madeline
-      maeve
-    ];
-    mainProgram = "valeronoi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdbc642c239a..a18f1a44bae0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1156,8 +1156,6 @@ with pkgs;
 
   ufolint = with python3Packages; toPythonApplication ufolint;
 
-  valeronoi = qt6Packages.callPackage ../tools/misc/valeronoi { };
-
   veikk-linux-driver-gui = libsForQt5.callPackage ../tools/misc/veikk-linux-driver-gui { };
 
   ventoy-full = ventoy.override {
