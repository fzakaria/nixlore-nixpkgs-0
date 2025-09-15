From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seafile-client: migrate to pkgs/by-name
Date: Mon, 15 Sep 2025 02:08:06 +0000
Message-ID: <443042.patch.ad8fd7154957@nixpkgs.nixlore.dev>
In-Reply-To: <443042@nixpkgs.nixlore.dev>
References: <443042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443042/commits/ad8fd71549576a50e4f427d0dd8a26dfe3b79cd1
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seafile-client/default.nix     | 71 -------------------
 pkgs/by-name/se/seafile-client/package.nix    | 68 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 68 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/networking/seafile-client/default.nix
 create mode 100644 pkgs/by-name/se/seafile-client/package.nix

diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
deleted file mode 100644
index 27d346250b17..000000000000
--- a/pkgs/applications/networking/seafile-client/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  qttools,
-  qt5compat,
-  libuuid,
-  seafile-shared,
-  jansson,
-  libsearpc,
-  withShibboleth ? true,
-  qtwebengine,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "seafile-client";
-  version = "9.0.14";
-
-  src = fetchFromGitHub {
-    owner = "haiwen";
-    repo = "seafile-client";
-    rev = "v${version}";
-    hash = "sha256-ZMhU0uXAC3tH1e3ktiHhC5YCDwFOnILretPgjYYa9DQ=";
-  };
-
-  patches = [
-    # https://github.com/NixOS/nixpkgs/issues/442063
-    (fetchpatch {
-      name = "fix_build_with_QT6.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix_build_with_QT6.diff?h=seafile-client&id=8bbd6e5017f03dbb368603b4313738b0d783ca2a";
-      hash = "sha256-N1fepqjTm/M17+TgwNTUecP/wGVlBuZEtTezFgJEeVM=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    libuuid
-    pkg-config
-    cmake
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    qt5compat
-    seafile-shared
-    jansson
-    libsearpc
-  ]
-  ++ lib.optional withShibboleth qtwebengine;
-
-  cmakeFlags = lib.optional withShibboleth "-DBUILD_SHIBBOLETH_SUPPORT=ON";
-
-  qtWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ seafile-shared ]}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/haiwen/seafile-client";
-    description = "Desktop client for Seafile, the Next-generation Open Source Cloud Storage";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      schmittlauch
-    ];
-    mainProgram = "seafile-applet";
-  };
-}
diff --git a/pkgs/by-name/se/seafile-client/package.nix b/pkgs/by-name/se/seafile-client/package.nix
new file mode 100644
index 000000000000..6d01c6b5762c
--- /dev/null
+++ b/pkgs/by-name/se/seafile-client/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  qt6,
+  libuuid,
+  seafile-shared,
+  jansson,
+  libsearpc,
+  withShibboleth ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seafile-client";
+  version = "9.0.14";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafile-client";
+    rev = "v${version}";
+    hash = "sha256-ZMhU0uXAC3tH1e3ktiHhC5YCDwFOnILretPgjYYa9DQ=";
+  };
+
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/442063
+    (fetchpatch {
+      name = "fix_build_with_QT6.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix_build_with_QT6.diff?h=seafile-client&id=8bbd6e5017f03dbb368603b4313738b0d783ca2a";
+      hash = "sha256-N1fepqjTm/M17+TgwNTUecP/wGVlBuZEtTezFgJEeVM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    libuuid
+    pkg-config
+    cmake
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    qt6.qt5compat
+    seafile-shared
+    jansson
+    libsearpc
+  ]
+  ++ lib.optional withShibboleth qt6.qtwebengine;
+
+  cmakeFlags = lib.optional withShibboleth "-DBUILD_SHIBBOLETH_SUPPORT=ON";
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${lib.makeBinPath [ seafile-shared ]}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/haiwen/seafile-client";
+    description = "Desktop client for Seafile, the Next-generation Open Source Cloud Storage";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      schmittlauch
+    ];
+    mainProgram = "seafile-applet";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c124dbfd537..f2148de80af5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12848,8 +12848,6 @@ with pkgs;
 
   scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
 
-  seafile-client = qt6Packages.callPackage ../applications/networking/seafile-client { };
-
   seq66 = qt5.callPackage ../applications/audio/seq66 { };
 
   sfxr-qt = libsForQt5.callPackage ../applications/audio/sfxr-qt { };
