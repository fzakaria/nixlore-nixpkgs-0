From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] groestlcoin: migrate to by-name
Date: Wed, 08 Apr 2026 20:36:39 +0000
Message-ID: <508064.patch.741ef6d2489d@nixpkgs.nixlore.dev>
In-Reply-To: <508064@nixpkgs.nixlore.dev>
References: <508064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508064/commits/741ef6d2489dfae6bac06d2d47a52acc098b30e7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/groestlcoin/default.nix       | 137 ------------------
 pkgs/by-name/gr/groestlcoin/package.nix       | 136 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   9 +-
 3 files changed, 138 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/groestlcoin/default.nix
 create mode 100644 pkgs/by-name/gr/groestlcoin/package.nix

diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
deleted file mode 100644
index 6a0f4fd9ef14..000000000000
--- a/pkgs/applications/blockchains/groestlcoin/default.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  installShellFiles,
-  autoSignDarwinBinariesHook,
-  wrapQtAppsHook ? null,
-  boost,
-  libevent,
-  zeromq,
-  zlib,
-  db53,
-  sqlite,
-  qrencode,
-  libsystemtap,
-  qtbase ? null,
-  qttools ? null,
-  python3,
-  versionCheckHook,
-  withGui ? false,
-  withWallet ? true,
-}:
-
-let
-  desktop = fetchurl {
-    # de45048 is the last commit when the debian/groestlcoin-qt.desktop file was changed
-    url = "https://raw.githubusercontent.com/Groestlcoin/packaging/de4504844e47cf2c7604789650a5db4f3f7a48aa/debian/groestlcoin-qt.desktop";
-    sha256 = "0mxwq4jvcip44a796iwz7n1ljkhl3a4p47z7qlsxcfxw3zmm0k0k";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = if withGui then "groestlcoin" else "groestlcoind";
-  version = "29.0";
-
-  src = fetchFromGitHub {
-    owner = "Groestlcoin";
-    repo = "groestlcoin";
-    rev = "v${finalAttrs.version}";
-    sha256 = "17b83jch717d91srw1yc93p8ndl894ld9gx916wyy6jis07px6xh";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    installShellFiles
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    autoSignDarwinBinariesHook
-  ]
-  ++ lib.optionals withGui [ wrapQtAppsHook ];
-
-  buildInputs = [
-    boost
-    libevent
-    zeromq
-    zlib
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [ libsystemtap ]
-  ++ lib.optionals withWallet [
-    db53
-    sqlite
-  ]
-  ++ lib.optionals withGui [
-    qrencode
-    qtbase
-    qttools
-  ];
-
-  postInstall = ''
-      cd ..
-      installShellCompletion --bash contrib/completions/bash/groestlcoin-cli.bash
-      installShellCompletion --bash contrib/completions/bash/groestlcoind.bash
-      installShellCompletion --bash contrib/completions/bash/groestlcoin-tx.bash
-
-    for file in contrib/completions/fish/groestlcoin-*.fish; do
-      installShellCompletion --fish $file
-    done
-  ''
-  + lib.optionalString withGui ''
-    installShellCompletion --fish contrib/completions/fish/groestlcoin-qt.fish
-
-    install -Dm644 ${desktop} $out/share/applications/groestlcoin-qt.desktop
-    substituteInPlace $out/share/applications/groestlcoin-qt.desktop --replace "Icon=groestlcoin128" "Icon=groestlcoin"
-    install -Dm644 share/pixmaps/groestlcoin256.png $out/share/icons/hicolor/256x256/apps/groestlcoin.png
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_BENCH" false)
-    (lib.cmakeBool "WITH_ZMQ" true)
-    (lib.cmakeBool "WITH_USDT" stdenv.hostPlatform.isLinux)
-  ]
-  ++ lib.optionals (!withWallet) [
-    (lib.cmakeBool "ENABLE_WALLET" false)
-  ]
-  ++ lib.optionals withGui [
-    (lib.cmakeBool "BUILD_GUI" true)
-  ];
-
-  nativeCheckInputs = [ python3 ];
-
-  checkFlags = [
-    "LC_ALL=en_US.UTF-8"
-  ]
-  # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Groestlcoin's GUI.
-  # See also https://github.com/NixOS/nixpkgs/issues/24256
-  ++ lib.optional withGui "QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}";
-
-  enableParallelBuilding = true;
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/groestlcoin-cli";
-  versionCheckProgramArg = "--version";
-  doInstallCheck = true;
-
-  meta = {
-    description = "Peer-to-peer electronic cash system";
-    longDescription = ''
-      Groestlcoin is a free open source peer-to-peer electronic cash system that is
-      completely decentralized, without the need for a central server or trusted
-      parties. Users hold the crypto keys to their own money and transact directly
-      with each other, with the help of a P2P network to check for double-spending.
-    '';
-    homepage = "https://groestlcoin.org/";
-    downloadPage = "https://github.com/Groestlcoin/groestlcoin/releases/tag/v${finalAttrs.version}/";
-    changelog = "https://github.com/Groestlcoin/groestlcoin/blob/${finalAttrs.version}.0/doc/release-notes/release-notes-${finalAttrs.version}.0.md";
-    maintainers = with lib.maintainers; [ gruve-p ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/gr/groestlcoin/package.nix b/pkgs/by-name/gr/groestlcoin/package.nix
new file mode 100644
index 000000000000..c5d4818514a8
--- /dev/null
+++ b/pkgs/by-name/gr/groestlcoin/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  installShellFiles,
+  darwin,
+  boost,
+  libevent,
+  zeromq,
+  zlib,
+  db53,
+  sqlite,
+  qrencode,
+  libsystemtap,
+  qt5,
+  python3,
+  versionCheckHook,
+  withGui ? true,
+  withWallet ? true,
+}:
+
+let
+  desktop = fetchurl {
+    # de45048 is the last commit when the debian/groestlcoin-qt.desktop file was changed
+    url = "https://raw.githubusercontent.com/Groestlcoin/packaging/de4504844e47cf2c7604789650a5db4f3f7a48aa/debian/groestlcoin-qt.desktop";
+    sha256 = "0mxwq4jvcip44a796iwz7n1ljkhl3a4p47z7qlsxcfxw3zmm0k0k";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = if withGui then "groestlcoin" else "groestlcoind";
+  version = "29.0";
+
+  src = fetchFromGitHub {
+    owner = "Groestlcoin";
+    repo = "groestlcoin";
+    rev = "v${finalAttrs.version}";
+    sha256 = "17b83jch717d91srw1yc93p8ndl894ld9gx916wyy6jis07px6xh";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    installShellFiles
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    darwin.autoSignDarwinBinariesHook
+  ]
+  ++ lib.optionals withGui [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [
+    boost
+    libevent
+    zeromq
+    zlib
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [ libsystemtap ]
+  ++ lib.optionals withWallet [
+    db53
+    sqlite
+  ]
+  ++ lib.optionals withGui [
+    qrencode
+    qt5.qtbase
+    qt5.qttools
+  ];
+
+  postInstall = ''
+      cd ..
+      installShellCompletion --bash contrib/completions/bash/groestlcoin-cli.bash
+      installShellCompletion --bash contrib/completions/bash/groestlcoind.bash
+      installShellCompletion --bash contrib/completions/bash/groestlcoin-tx.bash
+
+    for file in contrib/completions/fish/groestlcoin-*.fish; do
+      installShellCompletion --fish $file
+    done
+  ''
+  + lib.optionalString withGui ''
+    installShellCompletion --fish contrib/completions/fish/groestlcoin-qt.fish
+
+    install -Dm644 ${desktop} $out/share/applications/groestlcoin-qt.desktop
+    substituteInPlace $out/share/applications/groestlcoin-qt.desktop --replace "Icon=groestlcoin128" "Icon=groestlcoin"
+    install -Dm644 share/pixmaps/groestlcoin256.png $out/share/icons/hicolor/256x256/apps/groestlcoin.png
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_BENCH" false)
+    (lib.cmakeBool "WITH_ZMQ" true)
+    (lib.cmakeBool "WITH_USDT" stdenv.hostPlatform.isLinux)
+  ]
+  ++ lib.optionals (!withWallet) [
+    (lib.cmakeBool "ENABLE_WALLET" false)
+  ]
+  ++ lib.optionals withGui [
+    (lib.cmakeBool "BUILD_GUI" true)
+    (lib.cmakeBool "WITH_QRENCODE" true) # Fixes the headless QR encode crash!
+  ];
+
+  nativeCheckInputs = [ python3 ];
+
+  checkFlags = [
+    "LC_ALL=en_US.UTF-8"
+  ]
+  # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Groestlcoin's GUI.
+  # See also https://github.com/NixOS/nixpkgs/issues/24256
+  ++ lib.optional withGui "QT_PLUGIN_PATH=${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}";
+
+  enableParallelBuilding = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/groestlcoin-cli";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Peer-to-peer electronic cash system";
+    longDescription = ''
+      Groestlcoin is a free open source peer-to-peer electronic cash system that is
+      completely decentralized, without the need for a central server or trusted
+      parties. Users hold the crypto keys to their own money and transact directly
+      with each other, with the help of a P2P network to check for double-spending.
+    '';
+    homepage = "https://groestlcoin.org/";
+    downloadPage = "https://github.com/Groestlcoin/groestlcoin/releases/tag/v${finalAttrs.version}/";
+    changelog = "https://github.com/Groestlcoin/groestlcoin/blob/${finalAttrs.version}.0/doc/release-notes/release-notes-${finalAttrs.version}.0.md";
+    maintainers = with lib.maintainers; [ gruve-p ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db44e9a216d5..5a9dbe8e2cd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10459,13 +10459,8 @@ with pkgs;
 
   gridcoin-researchd = gridcoin-research.override { withGui = false; };
 
-  groestlcoin = libsForQt5.callPackage ../applications/blockchains/groestlcoin {
-    withGui = true;
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-
-  groestlcoind = callPackage ../applications/blockchains/groestlcoin {
-    inherit (darwin) autoSignDarwinBinariesHook;
+  groestlcoind = groestlcoin.override {
+    withGui = false;
   };
 
   ledger-agent = with python3Packages; toPythonApplication ledger-agent;
