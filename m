From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] megasync: add darwin support
Date: Sun, 21 Sep 2025 12:02:17 +0000
Message-ID: <444943.patch.aa252b0eb729@nixpkgs.nixlore.dev>
In-Reply-To: <444943@nixpkgs.nixlore.dev>
References: <444943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444943/commits/aa252b0eb729b5eef28ce7085604ed048baeeaad
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megasync/darwin.nix  |  47 +++++++++
 pkgs/by-name/me/megasync/linux.nix   | 147 ++++++++++++++++++++++++++
 pkgs/by-name/me/megasync/package.nix | 150 +++------------------------
 3 files changed, 207 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/me/megasync/darwin.nix
 create mode 100644 pkgs/by-name/me/megasync/linux.nix

diff --git a/pkgs/by-name/me/megasync/darwin.nix b/pkgs/by-name/me/megasync/darwin.nix
new file mode 100644
index 000000000000..0ab7a0bdadfc
--- /dev/null
+++ b/pkgs/by-name/me/megasync/darwin.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  pname,
+  meta,
+  fetchurl,
+  undmg,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  inherit pname;
+
+  version = "5.16.0.2";
+
+  src =
+    # WARNING: This Wayback Machine URL redirects to the closest timestamp.
+    # Future maintainers must manually check the timestamp exists and exactly matches at:
+    # https://web.archive.org/web/*/https://mega.nz/MEGAsyncSetupArm64.dmg
+    # https://web.archive.org/web/*/https://mega.nz/MEGAsyncSetup.dmg
+    if stdenv.hostPlatform.isAarch64 then
+      (fetchurl {
+        url = "https://web.archive.org/web/20250926041253/https://mega.nz/MEGAsyncSetupArm64.dmg";
+        hash = "sha256-zXkkWIZkZteDC+wnhgU3HoP33AfLm1YOAGWgrkmc4Sg=";
+      })
+    else
+      (fetchurl {
+        url = "https://web.archive.org/web/20250926041517/https://mega.nz/MEGAsyncSetup.dmg";
+        hash = "sha256-Mehx5ttSmaBp/x8oZue5BwBQoUNwJL00SLeiCGU+jRo=";
+      });
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    maintainers = with lib.maintainers; [ iedame ];
+  };
+}
diff --git a/pkgs/by-name/me/megasync/linux.nix b/pkgs/by-name/me/megasync/linux.nix
new file mode 100644
index 000000000000..13d04afe0b0d
--- /dev/null
+++ b/pkgs/by-name/me/megasync/linux.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # nativeBuildInputs
+  cmake,
+  libsForQt5,
+  libtool,
+  pkg-config,
+  unzip,
+
+  # buildInputs
+  c-ares,
+  cryptopp,
+  curl,
+  ffmpeg,
+  hicolor-icon-theme,
+  icu,
+  libmediainfo,
+  libsodium,
+  libuv,
+  libxcb,
+  libzen,
+  openssl,
+  readline,
+  sqlite,
+  wget,
+  xorg,
+  zlib,
+  meta,
+  pname,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  version = "5.15.0.1";
+
+  src = fetchFromGitHub rec {
+    owner = "meganz";
+    repo = "MEGAsync";
+    tag = "v${finalAttrs.version}_Linux";
+    hash = "sha256-CqeR1UmwrwUjr8QM2LCkZ4RaEU2bU1fq+QLCN7yfIJk=";
+    fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+
+      git remote add origin $url
+      git fetch origin
+      git clean -fdx
+      git checkout ${tag}
+      git submodule update --init src/MEGASync/mega
+
+      rm -rf .git
+    ''; # Why so complicated, I just want a single submodule
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
+      hash = "sha256-hQY6tMwiV3B6M6WiFdOESdhahAtuWjdoj2eI2mst/K8=";
+      extraPrefix = "src/MEGASync/mega/";
+      stripLen = true;
+    })
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/030-megasync-app-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
+      hash = "sha256-11XWctv1veUEguc9Xvz2hMYw26CaCwu6M4hyA+5r81U=";
+    })
+    ./megasync-fix-cmake-install-bindir.patch
+    ./dont-fetch-clang-format.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace cmake/modules/desktopapp_options.cmake \
+      --replace-fail "ENABLE_ISOLATED_GFX ON" "ENABLE_ISOLATED_GFX OFF"
+
+    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
+      substituteInPlace "$file" --replace-warn "/bin/bash" "${stdenv.shell}"
+    done
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+    libtool
+    pkg-config
+    unzip
+  ];
+
+  buildInputs = [
+    c-ares
+    cryptopp
+    curl
+    ffmpeg
+    hicolor-icon-theme
+    icu
+    libmediainfo
+    libsForQt5.qtbase
+    libsForQt5.qtdeclarative
+    libsForQt5.qtgraphicaleffects
+    libsForQt5.qtquickcontrols
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtsvg
+    libsForQt5.qtx11extras
+    libsodium
+    libuv
+    libxcb
+    libzen
+    openssl
+    readline
+    sqlite
+    wget
+    zlib
+  ];
+
+  dontUseQmakeConfigure = true;
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
+    (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage is insecure
+    (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
+    (lib.cmakeBool "USE_BREAKPAD" false)
+    (lib.cmakeBool "ENABLE_DESKTOP_APP_TESTS" false)
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]})
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v(.*)_Linux$"
+      ];
+    };
+  };
+
+  meta = meta // {
+    downloadPage = "https://github.com/meganz/MEGAsync";
+    changelog = "https://github.com/meganz/MEGAsync/releases/tag/v${finalAttrs.version}_Linux";
+    maintainers = with lib.maintainers; [ iedame ];
+  };
+})
diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index 34238f95e2aa..f07f587140e2 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -1,154 +1,30 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  fetchpatch,
+  callPackage,
+  ...
+}@args:
 
-  # nativeBuildInputs
-  cmake,
-  libsForQt5,
-  libtool,
-  pkg-config,
-  unzip,
+let
+  extraArgs = removeAttrs args [ "callPackage" ];
 
-  # buildInputs
-  c-ares,
-  cryptopp,
-  curl,
-  ffmpeg,
-  hicolor-icon-theme,
-  icu,
-  libmediainfo,
-  libsodium,
-  libuv,
-  libxcb,
-  libzen,
-  openssl,
-  readline,
-  sqlite,
-  wget,
-  xorg,
-  zlib,
-
-  nix-update-script,
-}:
-stdenv.mkDerivation (finalAttrs: {
   pname = "megasync";
-  version = "5.15.0.1";
-
-  src = fetchFromGitHub rec {
-    owner = "meganz";
-    repo = "MEGAsync";
-    tag = "v${finalAttrs.version}_Linux";
-    hash = "sha256-CqeR1UmwrwUjr8QM2LCkZ4RaEU2bU1fq+QLCN7yfIJk=";
-    fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
-    leaveDotGit = true;
-    postFetch = ''
-      cd $out
-
-      git remote add origin $url
-      git fetch origin
-      git clean -fdx
-      git checkout ${tag}
-      git submodule update --init src/MEGASync/mega
-
-      rm -rf .git
-    ''; # Why so complicated, I just want a single submodule
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
-      hash = "sha256-hQY6tMwiV3B6M6WiFdOESdhahAtuWjdoj2eI2mst/K8=";
-      extraPrefix = "src/MEGASync/mega/";
-      stripLen = true;
-    })
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/030-megasync-app-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
-      hash = "sha256-11XWctv1veUEguc9Xvz2hMYw26CaCwu6M4hyA+5r81U=";
-    })
-    ./megasync-fix-cmake-install-bindir.patch
-    ./dont-fetch-clang-format.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace cmake/modules/desktopapp_options.cmake \
-      --replace-fail "ENABLE_ISOLATED_GFX ON" "ENABLE_ISOLATED_GFX OFF"
-
-    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
-      substituteInPlace "$file" --replace-warn "/bin/bash" "${stdenv.shell}"
-    done
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
-    libtool
-    pkg-config
-    unzip
-  ];
-
-  buildInputs = [
-    c-ares
-    cryptopp
-    curl
-    ffmpeg
-    hicolor-icon-theme
-    icu
-    libmediainfo
-    libsForQt5.qtbase
-    libsForQt5.qtdeclarative
-    libsForQt5.qtgraphicaleffects
-    libsForQt5.qtquickcontrols
-    libsForQt5.qtquickcontrols2
-    libsForQt5.qtsvg
-    libsForQt5.qtx11extras
-    libsodium
-    libuv
-    libxcb
-    libzen
-    openssl
-    readline
-    sqlite
-    wget
-    zlib
-  ];
-
-  dontUseQmakeConfigure = true;
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
-    (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage is insecure
-    (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
-    (lib.cmakeBool "USE_BREAKPAD" false)
-    (lib.cmakeBool "ENABLE_DESKTOP_APP_TESTS" false)
-  ];
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]})
-  '';
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex=^v(.*)_Linux$"
-      ];
-    };
-  };
 
   meta = {
     description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
     homepage = "https://mega.nz/";
-    downloadPage = "https://github.com/meganz/MEGAsync";
-    changelog = "https://github.com/meganz/MEGAsync/releases/tag/v${finalAttrs.version}_Linux";
     license = lib.licenses.unfreeRedistributable;
     platforms = [
       "i686-linux"
       "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
     ];
-    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "megasync";
   };
-})
+
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix (extraArgs // { inherit pname meta; })
+else
+  callPackage ./linux.nix (extraArgs // { inherit pname meta; })
