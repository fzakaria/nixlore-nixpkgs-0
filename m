From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pentobi: migrate to pkgs/by-name
Date: Wed, 22 Oct 2025 00:52:30 +0000
Message-ID: <454406.patch.2f5bb30ea0ef@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406/commits/2f5bb30ea0ef4023033fef40022b4c33f37779ea
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pentobi/package.nix | 58 ++++++++++++++++++++++++++
 pkgs/games/pentobi/default.nix      | 64 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 58 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/pe/pentobi/package.nix
 delete mode 100644 pkgs/games/pentobi/default.nix

diff --git a/pkgs/by-name/pe/pentobi/package.nix b/pkgs/by-name/pe/pentobi/package.nix
new file mode 100644
index 000000000000..6fd3c7c59a62
--- /dev/null
+++ b/pkgs/by-name/pe/pentobi/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  appstream,
+  fetchFromGitHub,
+  cmake,
+  librsvg,
+  itstool,
+  libsForQt5,
+  docbook_xsl,
+}:
+
+stdenv.mkDerivation rec {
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
+    libsForQt5.qttools
+  ];
+  buildInputs = [
+    appstream
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtwebview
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
+  meta = with lib; {
+    description = "Computer opponent for the board game Blokus";
+    homepage = "https://pentobi.sourceforge.io";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/pentobi/default.nix b/pkgs/games/pentobi/default.nix
deleted file mode 100644
index cbcddf570b03..000000000000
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
-  meta = with lib; {
-    description = "Computer opponent for the board game Blokus";
-    homepage = "https://pentobi.sourceforge.io";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a58e74d6413..05aa93c7ec70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13433,8 +13433,6 @@ with pkgs;
 
   path-of-building = qt6Packages.callPackage ../games/path-of-building { };
 
-  pentobi = libsForQt5.callPackage ../games/pentobi { };
-
   pokerth = libsForQt5.callPackage ../games/pokerth {
     protobuf = protobuf_21;
   };
