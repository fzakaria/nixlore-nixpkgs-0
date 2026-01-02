From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memento: moved to by-name
Date: Fri, 02 Jan 2026 22:43:14 +0000
Message-ID: <476399.patch.809daf193c94@nixpkgs.nixlore.dev>
In-Reply-To: <476399@nixpkgs.nixlore.dev>
References: <476399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476399/commits/809daf193c943f86ca46b107297cec0e15ed0435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/memento/default.nix | 107 --------------------
 pkgs/by-name/me/memento/package.nix         | 104 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   3 -
 3 files changed, 104 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/video/memento/default.nix
 create mode 100644 pkgs/by-name/me/memento/package.nix

diff --git a/pkgs/applications/video/memento/default.nix b/pkgs/applications/video/memento/default.nix
deleted file mode 100644
index bf52b7c5a449..000000000000
--- a/pkgs/applications/video/memento/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qt6,
-  wrapQtAppsHook,
-
-  # before that => zeal
-  sqlite,
-  json_c,
-  libzip,
-  mpv,
-  yt-dlp,
-  makeWrapper,
-  qcoro,
-  withOcr ? false,
-  python3,
-}:
-let
-  libmocr = stdenv.mkDerivation {
-    pname = "libmocr";
-    version = "unstable-2023-11-15"; # Placeholder version
-
-    src = fetchFromGitHub {
-      owner = "ripose-jp";
-      repo = "libmocr";
-      rev = "24ec081102208d0ff6954c3003df2fb691713bd5";
-      hash = "sha256-58W/LBJ+wIxQtutoXqq6TzpExbUBV3NfAfXTIl43ARg=";
-    };
-
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [
-      qt6.qtbase
-      python3
-    ];
-    dontWrapQtApps = true;
-    meta = with lib; {
-      description = "A library for Manga OCR";
-      homepage = "https://github.com/ripose-jp/libmocr";
-      license = licenses.gpl2;
-      platforms = platforms.linux;
-    };
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "memento";
-  version = "1.7.0";
-
-  src = fetchFromGitHub {
-    owner = "ripose-jp";
-    repo = "Memento";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6ipzorykt9GoGTHTTLCyDf7vXx9mT5AITKA9pyQ3GwI=";
-  };
-
-  cmakeFlags = [
-    (lib.cmakeBool "SYSTEM_QCORO" true)
-    (lib.cmakeBool "SYSTEM_MOCR" true)
-  ]
-  ++ lib.optionals withOcr [
-    (lib.cmakeBool "OCR_SUPPORT" true)
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qtwayland
-    sqlite
-    json_c
-    libzip
-    qcoro
-  ]
-
-  ++ lib.optionals withOcr [ libmocr ];
-
-  propagatedBuildInputs = [ mpv ];
-
-  preFixup =
-    let
-      pyEnv = python3.withPackages (p: [
-        p.manga-ocr
-        p.jaconv
-      ]);
-    in
-    ''
-      wrapProgram "$out/bin/memento" \
-        --prefix PATH : "${yt-dlp}/bin" ${lib.optionalString withOcr "--suffix PYTHONPATH : \"${pyEnv}/${pyEnv.sitePackages}\""}
-    '';
-
-  passthru.libmocr = libmocr;
-
-  meta = {
-    description = "Mpv-based video player for studying Japanese";
-    homepage = "https://ripose-jp.github.io/Memento/";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ teto ];
-    platforms = lib.platforms.linux;
-    mainProgram = "memento";
-  };
-})
diff --git a/pkgs/by-name/me/memento/package.nix b/pkgs/by-name/me/memento/package.nix
new file mode 100644
index 000000000000..d36c21ac3bca
--- /dev/null
+++ b/pkgs/by-name/me/memento/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6Packages,
+
+  sqlite,
+  json_c,
+  libzip,
+  mpv,
+  yt-dlp,
+  makeWrapper,
+  withOcr ? false,
+  python3,
+}:
+let
+  libmocr = stdenv.mkDerivation {
+    pname = "libmocr";
+    version = "0-unstable-2023-11-15";
+
+    src = fetchFromGitHub {
+      owner = "ripose-jp";
+      repo = "libmocr";
+      rev = "24ec081102208d0ff6954c3003df2fb691713bd5";
+      hash = "sha256-58W/LBJ+wIxQtutoXqq6TzpExbUBV3NfAfXTIl43ARg=";
+    };
+
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [
+      qt6Packages.qtbase
+      python3
+    ];
+    dontWrapQtApps = true;
+    meta = {
+      description = "A library for Manga OCR";
+      homepage = "https://github.com/ripose-jp/libmocr";
+      license = lib.licenses.gpl2;
+      platforms = lib.platforms.linux;
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "memento";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "ripose-jp";
+    repo = "Memento";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6ipzorykt9GoGTHTTLCyDf7vXx9mT5AITKA9pyQ3GwI=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "SYSTEM_QCORO" true)
+    (lib.cmakeBool "SYSTEM_MOCR" true)
+  ]
+  ++ lib.optionals withOcr [
+    (lib.cmakeBool "OCR_SUPPORT" true)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+    qt6Packages.qtwayland
+    sqlite
+    json_c
+    libzip
+    qt6Packages.qcoro
+  ]
+
+  ++ lib.optionals withOcr [ libmocr ];
+
+  propagatedBuildInputs = [ mpv ];
+
+  preFixup =
+    let
+      pyEnv = python3.withPackages (p: [
+        p.manga-ocr
+        p.jaconv
+      ]);
+    in
+    ''
+      wrapProgram "$out/bin/memento" \
+        --prefix PATH : "${yt-dlp}/bin" ${lib.optionalString withOcr "--suffix PYTHONPATH : \"${pyEnv}/${python3.sitePackages}\""}
+    '';
+
+  passthru.libmocr = libmocr;
+
+  meta = {
+    description = "Mpv-based video player for studying Japanese";
+    homepage = "https://ripose-jp.github.io/Memento/";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ teto ];
+    platforms = lib.platforms.linux;
+    mainProgram = "memento";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e641a167e423..cf38b22b13ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11337,9 +11337,6 @@ with pkgs;
     withConplay = false;
   };
 
-  # a somewhat more maintained fork of ympd
-  memento = qt6Packages.callPackage ../applications/video/memento { };
-
   mplayer = callPackage ../applications/video/mplayer (
     {
       libdvdnav = libdvdnav_4_2_1;
