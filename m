From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] cool-retro-term: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:41 +0000
Message-ID: <469165.patch.9ea93118de0a@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/9ea93118de0a583c70343c4be86fab55cec79b6f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cool-retro-term/default.nix               | 64 -------------------
 pkgs/by-name/co/cool-retro-term/package.nix   | 62 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/terminal-emulators/cool-retro-term/default.nix
 create mode 100644 pkgs/by-name/co/cool-retro-term/package.nix

diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
deleted file mode 100644
index 2e91884aa2d2..000000000000
--- a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  mkDerivation,
-  qtbase,
-  qmltermwidget,
-  qtquickcontrols2,
-  qtgraphicaleffects,
-  qmake,
-  nixosTests,
-}:
-
-mkDerivation rec {
-  version = "1.2.0";
-  pname = "cool-retro-term";
-
-  src = fetchFromGitHub {
-    owner = "Swordfish90";
-    repo = "cool-retro-term";
-    tag = version;
-    hash = "sha256-PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
-  };
-
-  patchPhase = ''
-    sed -i -e '/qmltermwidget/d' cool-retro-term.pro
-  '';
-
-  buildInputs = [
-    qtbase
-    qmltermwidget
-    qtquickcontrols2
-    qtgraphicaleffects
-  ];
-
-  nativeBuildInputs = [ qmake ];
-
-  installFlags = [ "INSTALL_ROOT=$(out)" ];
-
-  preFixup = ''
-    mv $out/usr/share $out/share
-    mv $out/usr/bin $out/bin
-    rmdir $out/usr
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ln -s $out/bin/cool-retro-term.app/Contents/MacOS/cool-retro-term $out/bin/cool-retro-term
-  '';
-
-  passthru.tests.test = nixosTests.terminal-emulators.cool-retro-term;
-
-  meta = {
-    description = "Terminal emulator which mimics the old cathode display";
-    longDescription = ''
-      cool-retro-term is a terminal emulator which tries to mimic the look and
-      feel of the old cathode tube screens. It has been designed to be
-      eye-candy, customizable, and reasonably lightweight.
-    '';
-    homepage = "https://github.com/Swordfish90/cool-retro-term";
-    license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; linux ++ darwin;
-    maintainers = [ ];
-    mainProgram = "cool-retro-term";
-  };
-}
diff --git a/pkgs/by-name/co/cool-retro-term/package.nix b/pkgs/by-name/co/cool-retro-term/package.nix
new file mode 100644
index 000000000000..233b7674108a
--- /dev/null
+++ b/pkgs/by-name/co/cool-retro-term/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.2.0";
+  pname = "cool-retro-term";
+
+  src = fetchFromGitHub {
+    owner = "Swordfish90";
+    repo = "cool-retro-term";
+    tag = version;
+    hash = "sha256-PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
+  };
+
+  patchPhase = ''
+    sed -i -e '/qmltermwidget/d' cool-retro-term.pro
+  '';
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qmltermwidget
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtgraphicaleffects
+  ];
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  installFlags = [ "INSTALL_ROOT=$(out)" ];
+
+  preFixup = ''
+    mv $out/usr/share $out/share
+    mv $out/usr/bin $out/bin
+    rmdir $out/usr
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ln -s $out/bin/cool-retro-term.app/Contents/MacOS/cool-retro-term $out/bin/cool-retro-term
+  '';
+
+  passthru.tests.test = nixosTests.terminal-emulators.cool-retro-term;
+
+  meta = {
+    description = "Terminal emulator which mimics the old cathode display";
+    longDescription = ''
+      cool-retro-term is a terminal emulator which tries to mimic the look and
+      feel of the old cathode tube screens. It has been designed to be
+      eye-candy, customizable, and reasonably lightweight.
+    '';
+    homepage = "https://github.com/Swordfish90/cool-retro-term";
+    license = lib.licenses.gpl3Plus;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = [ ];
+    mainProgram = "cool-retro-term";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f83727d2cb2..6f1d1d9381d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1414,8 +1414,6 @@ with pkgs;
 
   ### APPLICATIONS/TERMINAL-EMULATORS
 
-  cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
-
   kitty = callPackage ../by-name/ki/kitty/package.nix {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
