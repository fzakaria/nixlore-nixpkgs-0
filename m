From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] beamerpresenter: move to by-name
Date: Sat, 31 Jan 2026 21:26:51 +0000
Message-ID: <485734.patch.f0450cc21f9c@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/f0450cc21f9cf269fc466f4fd70d5428d7e7cef0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/beamerpresenter/default.nix        | 105 ------------------
 pkgs/by-name/be/beamerpresenter/package.nix   |  99 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  10 +-
 3 files changed, 101 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/applications/office/beamerpresenter/default.nix
 create mode 100644 pkgs/by-name/be/beamerpresenter/package.nix

diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
deleted file mode 100644
index 9aa3b0332879..000000000000
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
-  gst_all_1,
-  qtbase,
-  qtsvg,
-  qtmultimedia,
-  qttools,
-  qtwayland,
-  zlib,
-  # only required when using poppler
-  poppler,
-  # only required when using mupdf
-  freetype,
-  gumbo,
-  jbig2dec,
-  mupdf,
-  openjpeg,
-  # choose renderer: mupdf or poppler or both (not recommended)
-  usePoppler ? false,
-  useMupdf ? true,
-  useExternalRenderer ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "beamerpresenter";
-  version = "0.2.6";
-
-  src = fetchFromGitHub {
-    owner = "beamerpresenter";
-    repo = "BeamerPresenter";
-    rev = "v${version}";
-    hash = "sha256-sPeWlPkWOPfLAoAC/+T7nyhPqvoaZg6aMOIVLjMqd2k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-    wrapQtAppsHook
-  ];
-
-  dontWrapGApps = true;
-
-  buildInputs = [
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    zlib
-    qtbase
-    qtsvg
-    qtmultimedia
-    qttools
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-  ]
-  ++ lib.optionals useMupdf [
-    freetype
-    gumbo
-    jbig2dec
-    mupdf
-    openjpeg
-  ]
-  ++ lib.optionals usePoppler [
-    poppler
-  ];
-
-  cmakeFlags = [
-    "-DGIT_VERSION=OFF"
-    "-DUSE_POPPLER=${if usePoppler then "ON" else "OFF"}"
-    "-DUSE_MUPDF=${if useMupdf then "ON" else "OFF"}"
-    "-DUSE_QTPDF=OFF"
-    "-DLINK_MUPDF_THIRD=OFF"
-    "-DUSE_EXTERNAL_RENDERER=${if useExternalRenderer then "ON" else "OFF"}"
-    "-DLINK_MUJS=OFF"
-    "-DLINK_GUMBO=ON"
-    "-DUSE_TRANSLATIONS=ON"
-    "-DQT_VERSION_MAJOR=${lib.versions.major qtbase.version}"
-  ];
-
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = {
-    description = "Modular multi screen pdf presentation viewer";
-    homepage = "https://github.com/beamerpresenter/BeamerPresenter";
-    license = with lib.licenses; [
-      agpl3Only
-      gpl3Plus
-    ];
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      euxane
-      dotlambda
-    ];
-    mainProgram = "beamerpresenter";
-  };
-}
diff --git a/pkgs/by-name/be/beamerpresenter/package.nix b/pkgs/by-name/be/beamerpresenter/package.nix
new file mode 100644
index 000000000000..365984034f72
--- /dev/null
+++ b/pkgs/by-name/be/beamerpresenter/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  gst_all_1,
+  zlib,
+  qt6,
+  qt6Packages,
+  # only required when using mupdf
+  freetype,
+  gumbo,
+  jbig2dec,
+  mupdf,
+  openjpeg,
+  # choose renderer: mupdf or poppler or both (not recommended)
+  usePoppler ? false,
+  useMupdf ? true,
+  useExternalRenderer ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "beamerpresenter";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "beamerpresenter";
+    repo = "BeamerPresenter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sPeWlPkWOPfLAoAC/+T7nyhPqvoaZg6aMOIVLjMqd2k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+    qt6.wrapQtAppsHook
+  ];
+
+  dontWrapGApps = true;
+
+  buildInputs = [
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    zlib
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtmultimedia
+    qt6.qttools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt6.qtwayland
+  ]
+  ++ lib.optionals useMupdf [
+    freetype
+    gumbo
+    jbig2dec
+    mupdf
+    openjpeg
+  ]
+  ++ lib.optionals usePoppler [
+    qt6Packages.poppler
+  ];
+
+  cmakeFlags = [
+    "-DGIT_VERSION=OFF"
+    "-DUSE_POPPLER=${if usePoppler then "ON" else "OFF"}"
+    "-DUSE_MUPDF=${if useMupdf then "ON" else "OFF"}"
+    "-DUSE_QTPDF=OFF"
+    "-DLINK_MUPDF_THIRD=OFF"
+    "-DUSE_EXTERNAL_RENDERER=${if useExternalRenderer then "ON" else "OFF"}"
+    "-DLINK_MUJS=OFF"
+    "-DLINK_GUMBO=ON"
+    "-DUSE_TRANSLATIONS=ON"
+    "-DQT_VERSION_MAJOR=${lib.versions.major qt6.qtbase.version}"
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Modular multi screen pdf presentation viewer";
+    homepage = "https://github.com/beamerpresenter/BeamerPresenter";
+    license = with lib.licenses; [
+      agpl3Only
+      gpl3Plus
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      euxane
+      dotlambda
+    ];
+    mainProgram = "beamerpresenter";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14baf6464eae..76e7a85c94aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1976,14 +1976,8 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  beamerpresenter = beamerpresenter-mupdf;
-
-  beamerpresenter-mupdf = qt6Packages.callPackage ../applications/office/beamerpresenter {
-    useMupdf = true;
-    usePoppler = false;
-  };
-
-  beamerpresenter-poppler = qt6Packages.callPackage ../applications/office/beamerpresenter {
+  beamerpresenter-mupdf = beamerpresenter;
+  beamerpresenter-poppler = beamerpresenter.override {
     useMupdf = false;
     usePoppler = true;
   };
