From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ostinato: migrate to by-name
Date: Fri, 26 Jun 2026 17:21:25 +0000
Message-ID: <535747.patch.1a4dd4c9842d@nixpkgs.nixlore.dev>
In-Reply-To: <535747@nixpkgs.nixlore.dev>
References: <535747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535747/commits/1a4dd4c9842ddea5fea3330ff6f08cb89b71b85f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../networking/ostinato/default.nix           | 97 -------------------
 .../networking/ostinato/drone_ini.patch       | 14 ---
 pkgs/by-name/os/ostinato/drone_ini.patch      | 14 +++
 pkgs/by-name/os/ostinato/package.nix          | 94 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 108 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/applications/networking/ostinato/default.nix
 delete mode 100644 pkgs/applications/networking/ostinato/drone_ini.patch
 create mode 100644 pkgs/by-name/os/ostinato/drone_ini.patch
 create mode 100644 pkgs/by-name/os/ostinato/package.nix

diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
deleted file mode 100644
index a921d13a83fe..000000000000
--- a/pkgs/applications/networking/ostinato/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  qmake,
-  copyDesktopItems,
-  wrapQtAppsHook,
-  makeDesktopItem,
-  qtbase,
-  qtscript,
-  protobuf_21,
-  libpcap,
-  wireshark,
-  gzip,
-  diffutils,
-  gawk,
-  libnl,
-}:
-let
-  protobuf = protobuf_21;
-in
-stdenv.mkDerivation rec {
-  pname = "ostinato";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "pstavirs";
-    repo = "ostinato";
-    rev = "v${version}";
-    sha256 = "sha256-/fPUxGeh5Cc3rb+1mR0chkiFPw5m+O6KtWDvzLn0iYo=";
-  };
-
-  ostinatoIcon = fetchurl {
-    url = "https://ostinato.org/images/site-logo.png";
-    sha256 = "f5c067823f2934e4d358d76f65a343efd69ad783a7aeabd7ab4ce3cd03490d70";
-  };
-
-  buildInputs = [
-    qtbase
-    protobuf
-    libpcap
-    qtscript
-    libnl
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    qmake
-    wrapQtAppsHook
-  ];
-
-  patches = [ ./drone_ini.patch ];
-  prePatch = ''
-    sed -i 's|/usr/include/libnl3|${libnl.dev}/include/libnl3|' server/drone.pro
-  '';
-
-  desktopItems = lib.singleton (makeDesktopItem {
-    name = "ostinato";
-    desktopName = "Ostinato";
-    genericName = "Packet/Traffic Generator and Analyzer";
-    comment = "Network packet and traffic generator and analyzer with a friendly GUI";
-    categories = [ "Network" ];
-    startupNotify = true;
-    exec = "@out@/bin/ostinato";
-    icon = ostinatoIcon;
-    extraConfig = {
-      "GenericName[it]" = "Generatore ed Analizzatore di pacchetti di rete";
-      "Comment[it]" = "Generatore ed Analizzatore di pacchetti di rete con interfaccia amichevole";
-    };
-  });
-
-  preFixup = ''
-    substituteInPlace $out/share/applications/ostinato.desktop \
-      --subst-var out
-
-    cat > $out/bin/ostinato.ini <<EOF
-    WiresharkPath=${wireshark}/bin/wireshark
-    TsharkPath=${wireshark}/bin/tshark
-    GzipPath=${gzip}/bin/gzip
-    DiffPath=${diffutils}/bin/diff
-    AwkPath=${gawk}/bin/awk
-    EOF
-  '';
-
-  # `cd common; qmake ostproto.pro; make pdmlreader.o`:
-  # pdmlprotocol.h:23:25: fatal error: protocol.pb.h: No such file or directory
-  enableParallelBuilding = false;
-
-  meta = {
-    description = "Packet traffic generator and analyzer";
-    homepage = "https://ostinato.org/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ rick68 ];
-    platforms = with lib.platforms; linux ++ darwin ++ cygwin;
-  };
-}
diff --git a/pkgs/applications/networking/ostinato/drone_ini.patch b/pkgs/applications/networking/ostinato/drone_ini.patch
deleted file mode 100644
index 5818f4e94c30..000000000000
--- a/pkgs/applications/networking/ostinato/drone_ini.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff -Nru ostinato-414d89860de0987843295d149bcabeac7c6fd9e5/server/drone_main.cpp ostinato-414d89860de0987843295d149bcabeac7c6fd9e5.new/server/drone_main.cpp
---- ostinato-414d89860de0987843295d149bcabeac7c6fd9e5/server/drone_main.cpp	2015-12-24 16:46:35.000000000 +0800
-+++ ostinato-414d89860de0987843295d149bcabeac7c6fd9e5.new/server/drone_main.cpp	2015-12-30 20:59:04.319199699 +0800
-@@ -62,8 +62,8 @@
-     /* (Portable Mode) If we have a .ini file in the same directory as the 
-        executable, we use that instead of the platform specific location
-        and format for the settings */
--    QString portableIni = QCoreApplication::applicationDirPath() 
--            + "/drone.ini";
-+    QString portableIni = argc > 2 ? argv[2] :
-+            QCoreApplication::applicationDirPath() + "/drone.ini";
-     if (QFile::exists(portableIni))
-         appSettings = new QSettings(portableIni, QSettings::IniFormat);
-     else
diff --git a/pkgs/by-name/os/ostinato/drone_ini.patch b/pkgs/by-name/os/ostinato/drone_ini.patch
new file mode 100644
index 000000000000..5818f4e94c30
--- /dev/null
+++ b/pkgs/by-name/os/ostinato/drone_ini.patch
@@ -0,0 +1,14 @@
+diff -Nru ostinato-414d89860de0987843295d149bcabeac7c6fd9e5/server/drone_main.cpp ostinato-414d89860de0987843295d149bcabeac7c6fd9e5.new/server/drone_main.cpp
+--- ostinato-414d89860de0987843295d149bcabeac7c6fd9e5/server/drone_main.cpp	2015-12-24 16:46:35.000000000 +0800
++++ ostinato-414d89860de0987843295d149bcabeac7c6fd9e5.new/server/drone_main.cpp	2015-12-30 20:59:04.319199699 +0800
+@@ -62,8 +62,8 @@
+     /* (Portable Mode) If we have a .ini file in the same directory as the 
+        executable, we use that instead of the platform specific location
+        and format for the settings */
+-    QString portableIni = QCoreApplication::applicationDirPath() 
+-            + "/drone.ini";
++    QString portableIni = argc > 2 ? argv[2] :
++            QCoreApplication::applicationDirPath() + "/drone.ini";
+     if (QFile::exists(portableIni))
+         appSettings = new QSettings(portableIni, QSettings::IniFormat);
+     else
diff --git a/pkgs/by-name/os/ostinato/package.nix b/pkgs/by-name/os/ostinato/package.nix
new file mode 100644
index 000000000000..a2940e3f4a41
--- /dev/null
+++ b/pkgs/by-name/os/ostinato/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  qt5,
+  copyDesktopItems,
+  makeDesktopItem,
+  protobuf_21,
+  libpcap,
+  wireshark,
+  gzip,
+  diffutils,
+  gawk,
+  libnl,
+}:
+let
+  protobuf = protobuf_21;
+
+  ostinatoIcon = fetchurl {
+    url = "https://ostinato.org/images/site-logo.png";
+    sha256 = "f5c067823f2934e4d358d76f65a343efd69ad783a7aeabd7ab4ce3cd03490d70";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "ostinato";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "pstavirs";
+    repo = "ostinato";
+    rev = "v${version}";
+    sha256 = "sha256-/fPUxGeh5Cc3rb+1mR0chkiFPw5m+O6KtWDvzLn0iYo=";
+  };
+
+  buildInputs = [
+    qt5.qtbase
+    protobuf
+    libpcap
+    qt5.qtscript
+    libnl
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  patches = [ ./drone_ini.patch ];
+  prePatch = ''
+    sed -i 's|/usr/include/libnl3|${libnl.dev}/include/libnl3|' server/drone.pro
+  '';
+
+  desktopItems = lib.singleton (makeDesktopItem {
+    name = "ostinato";
+    desktopName = "Ostinato";
+    genericName = "Packet/Traffic Generator and Analyzer";
+    comment = "Network packet and traffic generator and analyzer with a friendly GUI";
+    categories = [ "Network" ];
+    startupNotify = true;
+    exec = "@out@/bin/ostinato";
+    icon = ostinatoIcon;
+    extraConfig = {
+      "GenericName[it]" = "Generatore ed Analizzatore di pacchetti di rete";
+      "Comment[it]" = "Generatore ed Analizzatore di pacchetti di rete con interfaccia amichevole";
+    };
+  });
+
+  preFixup = ''
+    substituteInPlace $out/share/applications/ostinato.desktop \
+      --subst-var out
+
+    cat > $out/bin/ostinato.ini <<EOF
+    WiresharkPath=${wireshark}/bin/wireshark
+    TsharkPath=${wireshark}/bin/tshark
+    GzipPath=${gzip}/bin/gzip
+    DiffPath=${diffutils}/bin/diff
+    AwkPath=${gawk}/bin/awk
+    EOF
+  '';
+
+  # `cd common; qmake ostproto.pro; make pdmlreader.o`:
+  # pdmlprotocol.h:23:25: fatal error: protocol.pb.h: No such file or directory
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "Packet traffic generator and analyzer";
+    homepage = "https://ostinato.org/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rick68 ];
+    platforms = with lib.platforms; linux ++ darwin ++ cygwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23e7642ec1c7..eac80393c4c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9198,8 +9198,6 @@ with pkgs;
 
   ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
 
-  ostinato = libsForQt5.callPackage ../applications/networking/ostinato { };
-
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
   pijuice = with python3Packages; toPythonApplication pijuice;
