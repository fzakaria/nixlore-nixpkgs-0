From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] qgo: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:21 +0000
Message-ID: <455402.patch.87624b203e41@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/87624b203e41248c2ad04352153e1ff73d1740fb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qg/qgo/fix-paths.patch | 50 ++++++++++++++++++++++++++
 pkgs/by-name/qg/qgo/package.nix     | 52 +++++++++++++++++++++++++++
 pkgs/games/qgo/default.nix          | 54 -----------------------------
 pkgs/games/qgo/fix-paths.patch      | 50 --------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 5 files changed, 102 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/by-name/qg/qgo/fix-paths.patch
 create mode 100644 pkgs/by-name/qg/qgo/package.nix
 delete mode 100644 pkgs/games/qgo/default.nix
 delete mode 100644 pkgs/games/qgo/fix-paths.patch

diff --git a/pkgs/by-name/qg/qgo/fix-paths.patch b/pkgs/by-name/qg/qgo/fix-paths.patch
new file mode 100644
index 000000000000..c1d1e399ec1a
--- /dev/null
+++ b/pkgs/by-name/qg/qgo/fix-paths.patch
@@ -0,0 +1,50 @@
+diff --git a/src/defines.h b/src/defines.h
+index 5d40955..82d0627 100644
+--- a/src/defines.h
++++ b/src/defines.h
+@@ -48,7 +48,7 @@
+ * GNUgo default level
+ */
+ #define DEFAULT_ENGINE "gnugo"
+-#define DEFAULT_ENGINE_PATH "/usr/games/"
++#define DEFAULT_ENGINE_PATH ""
+ #define DEFAULT_ENGINE_OPTIONS "--mode gtp --quiet --level 10"
+ 
+ 
+@@ -220,8 +220,8 @@ extern QString applicationPath;
+ 	#define SOUND_PATH_PREFIX			"qGo.app/Contents/Resources/Sounds/"
+     #define TRANSLATIONS_PATH		"qGo.app/Contents/Resources/Translations/"
+ #else
+-    #define SOUND_PATH_PREFIX		"/usr/share/qgo/sounds/"
+-    #define TRANSLATIONS_PATH		"/usr/share/qgo/languages"
++    #define SOUND_PATH_PREFIX		"/@out@/share/qgo/sounds/"
++    #define TRANSLATIONS_PATH		"/@out@/share/qgo/languages"
+ #endif
+ 
+ #endif
+diff --git a/src/src.pro b/src/src.pro
+index f989ce7..b7d691f 100644
+--- a/src/src.pro
++++ b/src/src.pro
+@@ -165,17 +165,17 @@ SOURCES += displayboard.cpp \
+     newgamedialog.cpp
+ 
+ unix*:!macx-* {
+-    QGO_INSTALL_PATH = /usr/share/qgo
+-    QGO_INSTALL_BIN_PATH = /usr/bin
++    QGO_INSTALL_PATH = @out@/share/qgo
++    QGO_INSTALL_BIN_PATH = /@out@/bin
+ 
+-    icon.path = /usr/share/pixmaps
++    icon.path = @out@/share/pixmaps
+     icon.files = resources/pics/qgo.png
+     icon.files += resources/pics/qgo_16x16.xpm
+     icon.files += resources/pics/qgo_32x32.xpm
+     icon.files += resources/pics/qgo_48x48.png
+     icon.files += resources/pics/qgo_48x48.xpm
+     INSTALLS += icon
+-    desktopfile.path = /usr/share/applications
++    desktopfile.path = @out@/share/applications
+     desktopfile.files = qgo.desktop
+     INSTALLS += desktopfile
+ }
diff --git a/pkgs/by-name/qg/qgo/package.nix b/pkgs/by-name/qg/qgo/package.nix
new file mode 100644
index 000000000000..6f3b6384f660
--- /dev/null
+++ b/pkgs/by-name/qg/qgo/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  libsForQt5,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "qgo";
+  version = "unstable-2017-12-18";
+
+  meta = {
+    description = "Go client based on Qt5";
+    mainProgram = "qgo";
+    longDescription = ''
+      qGo is a Go Client based on Qt 5. It supports playing online at
+      IGS-compatible servers (including some special tweaks for WING and LGS,
+      also NNGS was reported to work) and locally against gnugo (or other
+      GTP-compliant engines). It also has rudimentary support for editing SGF
+      files and parital support for CyberORO/WBaduk, Tygem, Tom, and eWeiqi
+      (developers of these backends are currently inactive, everybody is welcome
+      to take them over).
+
+      Go is an ancient Chinese board game. It's called "圍棋(Wei Qi)" in
+      Chinese, "囲碁(Yi Go)" in Japanese, "바둑(Baduk)" in Korean.
+    '';
+    homepage = "https://github.com/pzorin/qgo";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ zalakain ];
+  };
+
+  src = fetchFromGitHub {
+    owner = "pzorin";
+    repo = "qgo";
+    rev = "bef526dda4c79686edd95c88cc68de24f716703c";
+    sha256 = "1xzkayclmhsi07p9mnbf8185jw8n5ikxp2mik3x8qz1i6rmrfl5b";
+  };
+
+  patches = [ ./fix-paths.patch ];
+  postPatch = ''
+    sed -i 's|@out@|'"''${out}"'|g' src/src.pro src/defines.h
+  '';
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+  ];
+}
diff --git a/pkgs/games/qgo/default.nix b/pkgs/games/qgo/default.nix
deleted file mode 100644
index 68b4a9325b38..000000000000
--- a/pkgs/games/qgo/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  qmake,
-  qtbase,
-  qtmultimedia,
-  qttools,
-}:
-
-mkDerivation {
-  pname = "qgo";
-  version = "unstable-2017-12-18";
-
-  meta = with lib; {
-    description = "Go client based on Qt5";
-    mainProgram = "qgo";
-    longDescription = ''
-      qGo is a Go Client based on Qt 5. It supports playing online at
-      IGS-compatible servers (including some special tweaks for WING and LGS,
-      also NNGS was reported to work) and locally against gnugo (or other
-      GTP-compliant engines). It also has rudimentary support for editing SGF
-      files and parital support for CyberORO/WBaduk, Tygem, Tom, and eWeiqi
-      (developers of these backends are currently inactive, everybody is welcome
-      to take them over).
-
-      Go is an ancient Chinese board game. It's called "圍棋(Wei Qi)" in
-      Chinese, "囲碁(Yi Go)" in Japanese, "바둑(Baduk)" in Korean.
-    '';
-    homepage = "https://github.com/pzorin/qgo";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ zalakain ];
-  };
-
-  src = fetchFromGitHub {
-    owner = "pzorin";
-    repo = "qgo";
-    rev = "bef526dda4c79686edd95c88cc68de24f716703c";
-    sha256 = "1xzkayclmhsi07p9mnbf8185jw8n5ikxp2mik3x8qz1i6rmrfl5b";
-  };
-
-  patches = [ ./fix-paths.patch ];
-  postPatch = ''
-    sed -i 's|@out@|'"''${out}"'|g' src/src.pro src/defines.h
-  '';
-  nativeBuildInputs = [
-    qmake
-    qttools
-  ];
-  buildInputs = [
-    qtbase
-    qtmultimedia
-  ];
-}
diff --git a/pkgs/games/qgo/fix-paths.patch b/pkgs/games/qgo/fix-paths.patch
deleted file mode 100644
index c1d1e399ec1a..000000000000
--- a/pkgs/games/qgo/fix-paths.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-diff --git a/src/defines.h b/src/defines.h
-index 5d40955..82d0627 100644
---- a/src/defines.h
-+++ b/src/defines.h
-@@ -48,7 +48,7 @@
- * GNUgo default level
- */
- #define DEFAULT_ENGINE "gnugo"
--#define DEFAULT_ENGINE_PATH "/usr/games/"
-+#define DEFAULT_ENGINE_PATH ""
- #define DEFAULT_ENGINE_OPTIONS "--mode gtp --quiet --level 10"
- 
- 
-@@ -220,8 +220,8 @@ extern QString applicationPath;
- 	#define SOUND_PATH_PREFIX			"qGo.app/Contents/Resources/Sounds/"
-     #define TRANSLATIONS_PATH		"qGo.app/Contents/Resources/Translations/"
- #else
--    #define SOUND_PATH_PREFIX		"/usr/share/qgo/sounds/"
--    #define TRANSLATIONS_PATH		"/usr/share/qgo/languages"
-+    #define SOUND_PATH_PREFIX		"/@out@/share/qgo/sounds/"
-+    #define TRANSLATIONS_PATH		"/@out@/share/qgo/languages"
- #endif
- 
- #endif
-diff --git a/src/src.pro b/src/src.pro
-index f989ce7..b7d691f 100644
---- a/src/src.pro
-+++ b/src/src.pro
-@@ -165,17 +165,17 @@ SOURCES += displayboard.cpp \
-     newgamedialog.cpp
- 
- unix*:!macx-* {
--    QGO_INSTALL_PATH = /usr/share/qgo
--    QGO_INSTALL_BIN_PATH = /usr/bin
-+    QGO_INSTALL_PATH = @out@/share/qgo
-+    QGO_INSTALL_BIN_PATH = /@out@/bin
- 
--    icon.path = /usr/share/pixmaps
-+    icon.path = @out@/share/pixmaps
-     icon.files = resources/pics/qgo.png
-     icon.files += resources/pics/qgo_16x16.xpm
-     icon.files += resources/pics/qgo_32x32.xpm
-     icon.files += resources/pics/qgo_48x48.png
-     icon.files += resources/pics/qgo_48x48.xpm
-     INSTALLS += icon
--    desktopfile.path = /usr/share/applications
-+    desktopfile.path = @out@/share/applications
-     desktopfile.files = qgo.desktop
-     INSTALLS += desktopfile
- }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7704edd6662..9068bf30a766 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13052,8 +13052,6 @@ with pkgs;
 
   fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
 
-  qgo = libsForQt5.callPackage ../games/qgo { };
-
   anki-utils = callPackage ../by-name/an/anki/addons/anki-utils.nix { };
   ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
 
