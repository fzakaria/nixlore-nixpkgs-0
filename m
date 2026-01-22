From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] pentobi: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:49 +0000
Message-ID: <482587.patch.a556751ebb99@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/a556751ebb99011ab6ec786637aea5b18a8d27f4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pe/pentobi/package.nix | 57 +++++++++++++++++++++++++
 pkgs/games/pentobi/default.nix      | 64 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 57 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/pe/pentobi/package.nix
 delete mode 100644 pkgs/games/pentobi/default.nix

diff --git a/pkgs/by-name/pe/pentobi/package.nix b/pkgs/by-name/pe/pentobi/package.nix
new file mode 100644
index 000000000000..816a3901cd7a
--- /dev/null
+++ b/pkgs/by-name/pe/pentobi/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  qt5,
+  appstream,
+  fetchFromGitHub,
+  cmake,
+  librsvg,
+  itstool,
+  docbook_xsl,
+}:
+
+qt5.mkDerivation rec {
+  version = "20.0";
+  pname = "pentobi";
+
+  src = fetchFromGitHub {
+    owner = "enz";
+    repo = "pentobi";
+    rev = "v${version}";
+    sha256 = "sha256-DQM3IJ0pRkX4OsrjZGROg50LfKb621UnpvtqSjxchz8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    docbook_xsl
+    qt5.qttools
+  ];
+  buildInputs = [
+    appstream
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtquickcontrols2
+    qt5.qtwebview
+    itstool
+    librsvg
+  ];
+
+  patchPhase = ''
+    substituteInPlace pentobi_thumbnailer/CMakeLists.txt --replace "/manpages" "/share/xml/docbook-xsl/manpages/"
+    substituteInPlace pentobi/unix/CMakeLists.txt --replace "/manpages" "/share/xml/docbook-xsl/manpages/"
+    substituteInPlace pentobi/docbook/CMakeLists.txt --replace "/html" "/share/xml/docbook-xsl/html"
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_VERBOSE_MAKEFILE=1"
+    "-DDOCBOOKXSL_DIR=${docbook_xsl}"
+    "-DMETAINFO_ITS=${appstream}/share/gettext/its/metainfo.its"
+  ];
+
+  meta = {
+    description = "Computer opponent for the board game Blokus";
+    homepage = "https://pentobi.sourceforge.io";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/pentobi/default.nix b/pkgs/games/pentobi/default.nix
deleted file mode 100644
index 657891db9af6..000000000000
--- a/pkgs/games/pentobi/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  appstream,
-  fetchFromGitHub,
-  cmake,
-  gettext,
-  libxslt,
-  librsvg,
-  itstool,
-  qtbase,
-  qtquickcontrols2,
-  qtsvg,
-  qttools,
-  qtwebview,
-  docbook_xsl,
-}:
-
-mkDerivation rec {
-  version = "20.0";
-  pname = "pentobi";
-
-  src = fetchFromGitHub {
-    owner = "enz";
-    repo = "pentobi";
-    rev = "v${version}";
-    sha256 = "sha256-DQM3IJ0pRkX4OsrjZGROg50LfKb621UnpvtqSjxchz8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    docbook_xsl
-    qttools
-  ];
-  buildInputs = [
-    appstream
-    qtbase
-    qtsvg
-    qtquickcontrols2
-    qtwebview
-    itstool
-    librsvg
-  ];
-
-  patchPhase = ''
-    substituteInPlace pentobi_thumbnailer/CMakeLists.txt --replace "/manpages" "/share/xml/docbook-xsl/manpages/"
-    substituteInPlace pentobi/unix/CMakeLists.txt --replace "/manpages" "/share/xml/docbook-xsl/manpages/"
-    substituteInPlace pentobi/docbook/CMakeLists.txt --replace "/html" "/share/xml/docbook-xsl/html"
-  '';
-
-  cmakeFlags = [
-    "-DCMAKE_VERBOSE_MAKEFILE=1"
-    "-DDOCBOOKXSL_DIR=${docbook_xsl}"
-    "-DMETAINFO_ITS=${appstream}/share/gettext/its/metainfo.its"
-  ];
-
-  meta = {
-    description = "Computer opponent for the board game Blokus";
-    homepage = "https://pentobi.sourceforge.io";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9db1b475a7a..4456a23934ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12349,8 +12349,6 @@ with pkgs;
 
   papermc = papermcServers.papermc;
 
-  pentobi = libsForQt5.callPackage ../games/pentobi { };
-
   pokerth = libsForQt5.callPackage ../games/pokerth {
     protobuf = protobuf_21;
   };
