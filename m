From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] datovka: migrate to by-name
Date: Sun, 05 Apr 2026 12:46:51 +0000
Message-ID: <506935.patch.ca99a0b04cd9@nixpkgs.nixlore.dev>
In-Reply-To: <506935@nixpkgs.nixlore.dev>
References: <506935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506935/commits/ca99a0b04cd92ada6bba417d8a915935e7f1057d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/datovka/default.nix            | 46 -------------------
 pkgs/by-name/da/datovka/package.nix           | 42 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/networking/datovka/default.nix
 create mode 100644 pkgs/by-name/da/datovka/package.nix

diff --git a/pkgs/applications/networking/datovka/default.nix b/pkgs/applications/networking/datovka/default.nix
deleted file mode 100644
index 56f49b92f8dd..000000000000
--- a/pkgs/applications/networking/datovka/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  wrapQtAppsHook,
-  libxml2,
-  libdatovka,
-  qmake,
-  qtbase,
-  qtwebsockets,
-  qtsvg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "datovka";
-  version = "4.28.0";
-
-  src = fetchurl {
-    url = "https://gitlab.nic.cz/datovka/datovka/-/archive/v${version}/datovka-v${version}.tar.gz";
-    sha256 = "sha256-vTfmJEwbfaPFnZE8o3YnZhjwfMZ0At7eZ0iMoh4/HQE=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libdatovka
-    qmake
-    qtbase
-    qtsvg
-    libxml2
-    qtwebsockets
-  ];
-
-  meta = {
-    description = "Client application for operating Czech government-provided Databox infomation system";
-    homepage = "https://www.datovka.cz/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.mmahut ];
-    platforms = lib.platforms.linux;
-    mainProgram = "datovka";
-  };
-}
diff --git a/pkgs/by-name/da/datovka/package.nix b/pkgs/by-name/da/datovka/package.nix
new file mode 100644
index 000000000000..7a6abbeb1ccd
--- /dev/null
+++ b/pkgs/by-name/da/datovka/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libxml2,
+  libdatovka,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "datovka";
+  version = "4.28.0";
+
+  src = fetchurl {
+    url = "https://gitlab.nic.cz/datovka/datovka/-/archive/v${version}/datovka-v${version}.tar.gz";
+    sha256 = "sha256-vTfmJEwbfaPFnZE8o3YnZhjwfMZ0At7eZ0iMoh4/HQE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libdatovka
+    libsForQt5.qmake
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libxml2
+    libsForQt5.qtwebsockets
+  ];
+
+  meta = {
+    description = "Client application for operating Czech government-provided Databox infomation system";
+    homepage = "https://www.datovka.cz/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.mmahut ];
+    platforms = lib.platforms.linux;
+    mainProgram = "datovka";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b74acf1f8d7..b50e84550196 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1694,8 +1694,6 @@ with pkgs;
 
   datasette = with python3Packages; toPythonApplication datasette;
 
-  datovka = libsForQt5.callPackage ../applications/networking/datovka { };
-
   diagrams-builder = callPackage ../tools/graphics/diagrams-builder {
     inherit (haskellPackages) ghcWithPackages diagrams-builder;
   };
