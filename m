From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] copyq: move to by-name
Date: Sat, 03 Jan 2026 01:42:01 +0000
Message-ID: <476463.patch.e23cbf4bcb63@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/e23cbf4bcb63d80d867d50ee91bd6c0962872d55
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/copyq/default.nix | 76 ------------------------
 pkgs/by-name/co/copyq/package.nix        | 71 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 71 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/misc/copyq/default.nix
 create mode 100644 pkgs/by-name/co/copyq/package.nix

diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
deleted file mode 100644
index d0f69520f4cc..000000000000
--- a/pkgs/applications/misc/copyq/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  cmake,
-  ninja,
-  qtbase,
-  qtsvg,
-  qttools,
-  qtdeclarative,
-  libXfixes,
-  libXtst,
-  qtwayland,
-  wayland,
-  pkg-config,
-  wrapQtAppsHook,
-  kdePackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "CopyQ";
-  version = "13.0.0";
-
-  src = fetchFromGitHub {
-    owner = "hluk";
-    repo = "CopyQ";
-    rev = "v${version}";
-    hash = "sha256-wxjUL5mGXAMNVGP+dAh1NrE9tw71cJW9zmLsaCVphTo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    kdePackages.extra-cmake-modules
-    wrapQtAppsHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qttools
-    qtdeclarative
-    libXfixes
-    libXtst
-    qtwayland
-    wayland
-    kdePackages.kconfig
-    kdePackages.kstatusnotifieritem
-    kdePackages.knotifications
-    kdePackages.kguiaddons
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "WITH_QT6" true)
-  ];
-
-  patches = [
-    # https://github.com/hluk/CopyQ/pull/3268
-    (fetchpatch2 {
-      url = "https://github.com/hluk/CopyQ/commit/103903593c37c9db5406d276e0097fbf18d2a8c4.patch?full_index=1";
-      hash = "sha256-zywE6ntMw+WvTyilXwvd4lfQRAAB9R/AGpwtwwPFZZE=";
-    })
-  ];
-
-  meta = {
-    homepage = "https://hluk.github.io/CopyQ";
-    description = "Clipboard Manager with Advanced Features";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ artturin ];
-    # NOTE: CopyQ supports windows and osx, but I cannot test these.
-    platforms = lib.platforms.linux;
-    mainProgram = "copyq";
-  };
-}
diff --git a/pkgs/by-name/co/copyq/package.nix b/pkgs/by-name/co/copyq/package.nix
new file mode 100644
index 000000000000..b1b3e65f8d63
--- /dev/null
+++ b/pkgs/by-name/co/copyq/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  ninja,
+  qt6,
+  libXfixes,
+  libXtst,
+  wayland,
+  pkg-config,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "CopyQ";
+  version = "13.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hluk";
+    repo = "CopyQ";
+    rev = "v${version}";
+    hash = "sha256-wxjUL5mGXAMNVGP+dAh1NrE9tw71cJW9zmLsaCVphTo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtdeclarative
+    libXfixes
+    libXtst
+    qt6.qtwayland
+    wayland
+    kdePackages.kconfig
+    kdePackages.kstatusnotifieritem
+    kdePackages.knotifications
+    kdePackages.kguiaddons
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_QT6" true)
+  ];
+
+  patches = [
+    # https://github.com/hluk/CopyQ/pull/3268
+    (fetchpatch2 {
+      url = "https://github.com/hluk/CopyQ/commit/103903593c37c9db5406d276e0097fbf18d2a8c4.patch?full_index=1";
+      hash = "sha256-zywE6ntMw+WvTyilXwvd4lfQRAAB9R/AGpwtwwPFZZE=";
+    })
+  ];
+
+  meta = {
+    homepage = "https://hluk.github.io/CopyQ";
+    description = "Clipboard Manager with Advanced Features";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ artturin ];
+    # NOTE: CopyQ supports windows and osx, but I cannot test these.
+    platforms = lib.platforms.linux;
+    mainProgram = "copyq";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b39b1e084db..fe4c18c89433 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9946,8 +9946,6 @@ with pkgs;
 
   confclerk = libsForQt5.callPackage ../applications/misc/confclerk { };
 
-  copyq = qt6Packages.callPackage ../applications/misc/copyq { };
-
   codeblocksFull = codeblocks.override { contribPlugins = true; };
 
   cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
