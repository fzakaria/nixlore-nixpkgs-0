From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] texworks: move to by-name, modernize
Date: Sat, 03 Jan 2026 01:41:49 +0000
Message-ID: <476463.patch.2b076df97f63@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/2b076df97f638827d006f763002fa84466e8f3b3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/texworks/default.nix | 61 -------------------
 pkgs/by-name/te/texworks/package.nix          | 58 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/editors/texworks/default.nix
 create mode 100644 pkgs/by-name/te/texworks/package.nix

diff --git a/pkgs/applications/editors/texworks/default.nix b/pkgs/applications/editors/texworks/default.nix
deleted file mode 100644
index 43753c97f1ad..000000000000
--- a/pkgs/applications/editors/texworks/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  hunspell,
-  poppler,
-  qt5compat,
-  qttools,
-  qtwayland,
-  withLua ? true,
-  lua,
-  withPython ? true,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "texworks";
-  version = "0.6.10";
-
-  src = fetchFromGitHub {
-    owner = "TeXworks";
-    repo = "texworks";
-    rev = "release-${version}";
-    sha256 = "sha256-tC3ADD35yrmwBJQ8JaXdr8trVf6WLt1r2/euzt0mvN8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    hunspell
-    poppler
-    qt5compat
-    qttools
-  ]
-  ++ lib.optional withLua lua
-  ++ lib.optional withPython python3
-  ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
-
-  cmakeFlags = [
-    "-DQT_DEFAULT_MAJOR_VERSION=6"
-  ]
-  ++ lib.optional withLua "-DWITH_LUA=ON"
-  ++ lib.optional withPython "-DWITH_PYTHON=ON";
-
-  meta = {
-    changelog = "https://github.com/TeXworks/texworks/blob/${src.rev}/NEWS";
-    description = "Simple TeX front-end program inspired by TeXShop";
-    homepage = "http://www.tug.org/texworks/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "texworks";
-  };
-}
diff --git a/pkgs/by-name/te/texworks/package.nix b/pkgs/by-name/te/texworks/package.nix
new file mode 100644
index 000000000000..8f4fb723e5be
--- /dev/null
+++ b/pkgs/by-name/te/texworks/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6,
+  qt6Packages,
+  hunspell,
+  withLua ? true,
+  lua,
+  withPython ? true,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "texworks";
+  version = "0.6.10";
+
+  src = fetchFromGitHub {
+    owner = "TeXworks";
+    repo = "texworks";
+    rev = "release-${finalAttrs.version}";
+    sha256 = "sha256-tC3ADD35yrmwBJQ8JaXdr8trVf6WLt1r2/euzt0mvN8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    hunspell
+    qt6Packages.poppler
+    qt6.qt5compat
+    qt6.qttools
+  ]
+  ++ lib.optional withLua lua
+  ++ lib.optional withPython python3
+  ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
+
+  cmakeFlags = [
+    "-DQT_DEFAULT_MAJOR_VERSION=6"
+  ]
+  ++ lib.optional withLua "-DWITH_LUA=ON"
+  ++ lib.optional withPython "-DWITH_PYTHON=ON";
+
+  meta = {
+    changelog = "https://github.com/TeXworks/texworks/blob/${finalAttrs.src.rev}/NEWS";
+    description = "Simple TeX front-end program inspired by TeXShop";
+    homepage = "http://www.tug.org/texworks/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    platforms = lib.platforms.linux;
+    mainProgram = "texworks";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a90f8fced27..554dc5d71d46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3656,8 +3656,6 @@ with pkgs;
     extraFonts = true;
   };
 
-  texworks = qt6Packages.callPackage ../applications/editors/texworks { };
-
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
 
   tinc = callPackage ../tools/networking/tinc { };
