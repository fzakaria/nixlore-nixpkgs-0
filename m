From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] linvstmanager: move to by-name/
Date: Tue, 21 Oct 2025 00:10:47 +0000
Message-ID: <454032.patch.153be6ef09d9@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/153be6ef09d94cfbea09d3ed3d5a3cb313e6bf24
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/linvstmanager/default.nix           | 43 -------------------
 pkgs/by-name/li/linvstmanager/package.nix     | 42 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/audio/linvstmanager/default.nix
 create mode 100644 pkgs/by-name/li/linvstmanager/package.nix

diff --git a/pkgs/applications/audio/linvstmanager/default.nix b/pkgs/applications/audio/linvstmanager/default.nix
deleted file mode 100644
index 6da4c7fcc626..000000000000
--- a/pkgs/applications/audio/linvstmanager/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "linvstmanager";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "Goli4thus";
-    repo = "linvstmanager";
-    rev = "v${version}";
-    hash = "sha256-K6eugimMy/MZgHYkg+zfF8DDqUuqqoeymxHtcFGu2Uk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = with lib; {
-    description = "Graphical companion application for various bridges like LinVst, etc";
-    mainProgram = "linvstmanager";
-    homepage = "https://github.com/Goli4thus/linvstmanager";
-    license = with licenses; [ gpl3 ];
-    platforms = platforms.linux;
-    maintainers = [ maintainers.GabrielDougherty ];
-  };
-}
diff --git a/pkgs/by-name/li/linvstmanager/package.nix b/pkgs/by-name/li/linvstmanager/package.nix
new file mode 100644
index 000000000000..5358d1d975d7
--- /dev/null
+++ b/pkgs/by-name/li/linvstmanager/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linvstmanager";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Goli4thus";
+    repo = "linvstmanager";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-K6eugimMy/MZgHYkg+zfF8DDqUuqqoeymxHtcFGu2Uk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  meta = {
+    description = "Graphical companion application for various bridges like LinVst, etc";
+    mainProgram = "linvstmanager";
+    homepage = "https://github.com/Goli4thus/linvstmanager";
+    license = with lib.licenses; [ gpl3 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ GabrielDougherty ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c253431db594..38daf75b0be8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11271,8 +11271,6 @@ with pkgs;
 
   linssid = libsForQt5.callPackage ../applications/networking/linssid { };
 
-  linvstmanager = qt5.callPackage ../applications/audio/linvstmanager { };
-
   deadd-notification-center = haskell.lib.compose.justStaticExecutables (
     haskellPackages.callPackage ../applications/misc/deadd-notification-center { }
   );
