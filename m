From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] spotify-qt: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:46 +0000
Message-ID: <453254.patch.a892cc7cd366@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/a892cc7cd3663785fe35229b43c4f9129f51f7e2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/spotify-qt/default.nix | 58 -------------------
 pkgs/by-name/sp/spotify-qt/package.nix        | 56 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/audio/spotify-qt/default.nix
 create mode 100644 pkgs/by-name/sp/spotify-qt/package.nix

diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
deleted file mode 100644
index 5d81c51ddbd7..000000000000
--- a/pkgs/applications/audio/spotify-qt/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  cmake,
-  libxcb,
-  qtbase,
-  qtsvg,
-  wrapQtAppsHook,
-  procps,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "spotify-qt";
-  version = "4.0.1";
-
-  src = fetchFromGitHub {
-    owner = "kraxarn";
-    repo = "spotify-qt";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-R6ucuQdntc1OxDCV8jDAlyjAo/393HN7fjRJH70OdNs=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/spotifyclient/helper.cpp \
-      --replace-fail /usr/bin/ps ${lib.getExe' procps "ps"}
-  '';
-
-  buildInputs = [
-    libxcb
-    qtbase
-    qtsvg
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  cmakeFlags = [ (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "") ];
-
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/bin/spotify-qt.app $out/Applications
-    ln $out/Applications/spotify-qt.app/Contents/MacOS/spotify-qt $out/bin/spotify-qt
-  '';
-
-  meta = with lib; {
-    description = "Lightweight unofficial Spotify client using Qt";
-    mainProgram = "spotify-qt";
-    homepage = "https://github.com/kraxarn/spotify-qt";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ iivusly ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/sp/spotify-qt/package.nix b/pkgs/by-name/sp/spotify-qt/package.nix
new file mode 100644
index 000000000000..95829d972ec2
--- /dev/null
+++ b/pkgs/by-name/sp/spotify-qt/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  libxcb,
+  procps,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spotify-qt";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "kraxarn";
+    repo = "spotify-qt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R6ucuQdntc1OxDCV8jDAlyjAo/393HN7fjRJH70OdNs=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/spotifyclient/helper.cpp \
+      --replace-fail /usr/bin/ps ${lib.getExe' procps "ps"}
+  '';
+
+  buildInputs = [
+    libxcb
+    kdePackages.qtbase
+    kdePackages.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "") ];
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/spotify-qt.app $out/Applications
+    ln $out/Applications/spotify-qt.app/Contents/MacOS/spotify-qt $out/bin/spotify-qt
+  '';
+
+  meta = {
+    description = "Lightweight unofficial Spotify client using Qt";
+    mainProgram = "spotify-qt";
+    homepage = "https://github.com/kraxarn/spotify-qt";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ iivusly ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6845572ed24..0e794aad93dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12403,8 +12403,6 @@ with pkgs;
 
   sfxr-qt = libsForQt5.callPackage ../applications/audio/sfxr-qt { };
 
-  spotify-qt = qt6Packages.callPackage ../applications/audio/spotify-qt { };
-
   stag = callPackage ../applications/misc/stag {
     curses = ncurses;
   };
