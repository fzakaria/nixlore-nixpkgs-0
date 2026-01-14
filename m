From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] psi-plus: 1.5.2115 -> 1.5.2139, migrate to qt6
Date: Wed, 14 Jan 2026 23:21:24 +0000
Message-ID: <480196.patch.2cd131206771@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/2cd13120677124fc1e56b97644f20731f6f8e3de
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-by: LunNova <github@lunnova.dev>
---
 .../instant-messengers/psi-plus/default.nix   | 121 ------------------
 pkgs/by-name/ps/psi-plus/package.nix          | 114 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 114 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/psi-plus/default.nix
 create mode 100644 pkgs/by-name/ps/psi-plus/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
deleted file mode 100644
index 8c36016dbd47..000000000000
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtmultimedia,
-  qtimageformats,
-  qtx11extras,
-  qttools,
-  libidn,
-  qca-qt5,
-  libxscrnsaver,
-  hunspell,
-  libsecret,
-  libgcrypt,
-  libgpg-error,
-  usrsctp,
-  qtkeychain,
-
-  chatType ? "basic", # See the assertion below for available options
-  qtwebkit,
-  qtwebengine,
-
-  enablePlugins ? true,
-  html-tidy,
-  http-parser,
-  libotr,
-  libomemo-c,
-
-  # Voice messages
-  voiceMessagesSupport ? true,
-  gst_all_1,
-  enablePsiMedia ? false,
-  pkg-config,
-}:
-
-assert builtins.elem (lib.toLower chatType) [
-  "basic" # Basic implementation, no web stuff involved
-  "webkit" # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
-  "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
-];
-
-assert enablePsiMedia -> enablePlugins;
-
-stdenv.mkDerivation rec {
-  pname = "psi-plus";
-
-  version = "1.5.2115";
-  src = fetchFromGitHub {
-    owner = "psi-plus";
-    repo = "psi-plus-snapshots";
-    rev = version;
-    sha256 = "sha256-4is3ksl6IsYP1L0WhTT/56QUtR+EC1X6Lftre2BO6pM=";
-  };
-
-  cmakeFlags = [
-    "-DCHAT_TYPE=${chatType}"
-    "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
-    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ]
-  ++ lib.optionals enablePsiMedia [
-    pkg-config
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtimageformats
-    qtx11extras
-    libidn
-    qca-qt5
-    libxscrnsaver
-    hunspell
-    libsecret
-    libgcrypt
-    libgpg-error
-    usrsctp
-    qtkeychain
-  ]
-  ++ lib.optionals voiceMessagesSupport [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ]
-  ++ lib.optionals enablePlugins [
-    html-tidy
-    http-parser
-    libotr
-    libomemo-c
-  ]
-  ++ lib.optionals (chatType == "webkit") [
-    qtwebkit
-  ]
-  ++ lib.optionals (chatType == "webengine") [
-    qtwebengine
-  ];
-
-  preFixup = lib.optionalString voiceMessagesSupport ''
-    qtWrapperArgs+=(
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
-    )
-  '';
-
-  meta = {
-    homepage = "https://psi-plus.com";
-    description = "XMPP (Jabber) client based on Qt5";
-    mainProgram = "psi-plus";
-    maintainers = with lib.maintainers; [
-      unclechu
-    ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ps/psi-plus/package.nix b/pkgs/by-name/ps/psi-plus/package.nix
new file mode 100644
index 000000000000..e3bd2832f90e
--- /dev/null
+++ b/pkgs/by-name/ps/psi-plus/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  kdePackages,
+  libxscrnsaver,
+  hunspell,
+  libgcrypt,
+  libgpg-error,
+  usrsctp,
+
+  chatType ? "basic", # See the assertion below for available options
+
+  enablePlugins ? true,
+  html-tidy,
+  http-parser,
+  libotr,
+  libomemo-c,
+
+  # Voice messages
+  voiceMessagesSupport ? true,
+  gst_all_1,
+  enablePsiMedia ? false,
+  pkg-config,
+
+  # For tests
+  psi-plus,
+}:
+
+assert lib.assertMsg (lib.toLower chatType != "webkit")
+  "psi-plus: chatType = \"webkit\" was removed because qtwebkit had known vulns and has no Qt6 equivalent. Use chatType = \"webengine\" instead.";
+
+assert builtins.elem (lib.toLower chatType) [
+  "basic" # Basic implementation, no web stuff involved
+  "webengine"
+];
+
+assert enablePsiMedia -> enablePlugins;
+
+stdenv.mkDerivation rec {
+  pname = "psi-plus";
+
+  version = "1.5.2139";
+  src = fetchFromGitHub {
+    owner = "psi-plus";
+    repo = "psi-plus-snapshots";
+    tag = version;
+    hash = "sha256-wgR809rOtcKvim2gPm9MeiB67pU+EiRktpW5BCJqWs8=";
+  };
+
+  cmakeFlags = [
+    "-DCHAT_TYPE=${chatType}"
+    "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
+    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
+    "-DUSE_QT6=ON"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals enablePsiMedia [
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    kdePackages.qca
+    libxscrnsaver
+    hunspell
+    libgcrypt
+    libgpg-error
+    usrsctp
+    kdePackages.qtkeychain
+  ]
+  ++ lib.optionals voiceMessagesSupport [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ]
+  ++ lib.optionals enablePlugins [
+    html-tidy
+    http-parser
+    libotr
+    libomemo-c
+  ]
+  ++ lib.optionals (chatType == "webengine") [
+    qt6.qtwebengine
+  ];
+
+  preFixup = lib.optionalString voiceMessagesSupport ''
+    qtWrapperArgs+=(
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+    )
+  '';
+
+  passthru.tests = {
+    webengine = psi-plus.override { chatType = "webengine"; };
+  };
+
+  meta = {
+    homepage = "https://psi-plus.com";
+    description = "XMPP (Jabber) client based on Qt5";
+    mainProgram = "psi-plus";
+    maintainers = with lib.maintainers; [
+      unclechu
+    ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e930be30fd5..ea02d454ca3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10138,8 +10138,6 @@ with pkgs;
 
   psi = libsForQt5.callPackage ../applications/networking/instant-messengers/psi { };
 
-  psi-plus = libsForQt5.callPackage ../applications/networking/instant-messengers/psi-plus { };
-
   pulseview = libsForQt5.callPackage ../applications/science/electronics/pulseview { };
 
   puredata-with-plugins =
