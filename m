From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] qtpass: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:32 +0000
Message-ID: <469165.patch.cddd1f1ffc6a@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/cddd1f1ffc6a0115720907c99d178bdf879e4301
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtpass/default.nix | 87 -----------------------
 pkgs/by-name/qt/qtpass/package.nix        | 83 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 83 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/applications/misc/qtpass/default.nix
 create mode 100644 pkgs/by-name/qt/qtpass/package.nix

diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
deleted file mode 100644
index 60cfc60bd138..000000000000
--- a/pkgs/applications/misc/qtpass/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  git,
-  gnupg,
-  pass,
-  pwgen,
-  qrencode,
-  qtbase,
-  qtsvg,
-  qttools,
-  qmake,
-  wrapQtAppsHook,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qtpass";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "IJHack";
-    repo = "QtPass";
-    rev = "v${version}";
-    sha256 = "sha256-oKLLmsuXD2Hb2LQ4tcJP2gpR6eLaM/JzDhRcRSpUPYI=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/qtpass.cpp \
-      --replace "/usr/bin/qrencode" "${qrencode}/bin/qrencode"
-  '';
-
-  buildInputs = [
-    git
-    gnupg
-    pass
-    qtbase
-    qtsvg
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-    wrapQtAppsHook
-    makeWrapper
-  ];
-
-  qmakeFlags = [
-    # setup hook only sets QMAKE_LRELEASE, set QMAKE_LUPDATE too:
-    "QMAKE_LUPDATE=${qttools.dev}/bin/lupdate"
-  ];
-
-  qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        git
-        gnupg
-        pass
-        pwgen
-      ]
-    }"
-  ];
-
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-    mkdir -p $out/Applications
-    cp -r main/QtPass.app $out/Applications
-    makeWrapper $out/Applications/QtPass.app/Contents/MacOS/QtPass $out/bin/qtpass
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    install -D qtpass.desktop -t $out/share/applications
-    install -D artwork/icon.svg $out/share/icons/hicolor/scalable/apps/qtpass-icon.svg
-    install -D qtpass.1 -t $out/share/man/man1
-  '';
-
-  meta = with lib; {
-    description = "Multi-platform GUI for pass, the standard unix password manager";
-    mainProgram = "qtpass";
-    homepage = "https://qtpass.org";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.hrdinka ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
new file mode 100644
index 000000000000..bfe9f0238874
--- /dev/null
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  libsForQt5,
+  git,
+  gnupg,
+  pass,
+  pwgen,
+  qrencode,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qtpass";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "IJHack";
+    repo = "QtPass";
+    rev = "v${version}";
+    sha256 = "sha256-oKLLmsuXD2Hb2LQ4tcJP2gpR6eLaM/JzDhRcRSpUPYI=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/qtpass.cpp \
+      --replace "/usr/bin/qrencode" "${qrencode}/bin/qrencode"
+  '';
+
+  buildInputs = [
+    git
+    gnupg
+    pass
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+    makeWrapper
+  ];
+
+  qmakeFlags = [
+    # setup hook only sets QMAKE_LRELEASE, set QMAKE_LUPDATE too:
+    "QMAKE_LUPDATE=${libsForQt5.qttools.dev}/bin/lupdate"
+  ];
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        git
+        gnupg
+        pass
+        pwgen
+      ]
+    }"
+  ];
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r main/QtPass.app $out/Applications
+    makeWrapper $out/Applications/QtPass.app/Contents/MacOS/QtPass $out/bin/qtpass
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    install -D qtpass.desktop -t $out/share/applications
+    install -D artwork/icon.svg $out/share/icons/hicolor/scalable/apps/qtpass-icon.svg
+    install -D qtpass.1 -t $out/share/man/man1
+  '';
+
+  meta = with lib; {
+    description = "Multi-platform GUI for pass, the standard unix password manager";
+    mainProgram = "qtpass";
+    homepage = "https://qtpass.org";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.hrdinka ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84448f2750a6..4226903662bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11866,8 +11866,6 @@ with pkgs;
 
   qtemu = libsForQt5.callPackage ../applications/virtualization/qtemu { };
 
-  qtpass = libsForQt5.callPackage ../applications/misc/qtpass { };
-
   quassel = libsForQt5.callPackage ../applications/networking/irc/quassel { };
 
   quasselClient = quassel.override {
