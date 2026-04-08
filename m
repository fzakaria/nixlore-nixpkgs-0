From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] elements: migrate to by-name
Date: Wed, 08 Apr 2026 20:36:38 +0000
Message-ID: <508064.patch.c16650203990@nixpkgs.nixlore.dev>
In-Reply-To: <508064@nixpkgs.nixlore.dev>
References: <508064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508064/commits/c166502039902b5f4f149937b863a4a38c4d03a5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/elements/default.nix          | 115 ------------------
 pkgs/by-name/el/elements/package.nix          | 112 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 +-
 3 files changed, 113 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/elements/default.nix
 create mode 100644 pkgs/by-name/el/elements/package.nix

diff --git a/pkgs/applications/blockchains/elements/default.nix b/pkgs/applications/blockchains/elements/default.nix
deleted file mode 100644
index daa9ccd0e04a..000000000000
--- a/pkgs/applications/blockchains/elements/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  autoreconfHook,
-  pkg-config,
-  util-linux,
-  hexdump,
-  autoSignDarwinBinariesHook,
-  wrapQtAppsHook ? null,
-  boost,
-  libevent,
-  miniupnpc,
-  zeromq,
-  zlib,
-  db48,
-  sqlite,
-  qrencode,
-  qtbase ? null,
-  qttools ? null,
-  python3,
-  withGui,
-  withWallet ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = if withGui then "elements" else "elementsd";
-  version = "23.3.3";
-
-  src = fetchFromGitHub {
-    owner = "ElementsProject";
-    repo = "elements";
-    rev = "elements-${finalAttrs.version}";
-    sha256 = "sha256-u0/IVOr6ivN7SrM44NPNqs0yPBDqElD79pKcn+384B4=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ hexdump ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    autoSignDarwinBinariesHook
-  ]
-  ++ lib.optionals withGui [ wrapQtAppsHook ];
-
-  buildInputs = [
-    boost
-    libevent
-    miniupnpc
-    zeromq
-    zlib
-  ]
-  ++ lib.optionals withWallet [
-    db48
-    sqlite
-  ]
-  ++ lib.optionals withGui [
-    qrencode
-    qtbase
-    qttools
-  ];
-
-  configureFlags = [
-    "--with-boost-libdir=${boost.out}/lib"
-    "--disable-bench"
-  ]
-  ++ lib.optionals (!finalAttrs.doCheck) [
-    "--disable-tests"
-    "--disable-gui-tests"
-  ]
-  ++ lib.optionals (!withWallet) [
-    "--disable-wallet"
-  ]
-  ++ lib.optionals withGui [
-    "--with-gui=qt5"
-    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
-  ];
-
-  # fix "Killed: 9  test/test_bitcoin"
-  # https://github.com/NixOS/nixpkgs/issues/179474
-  hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
-    "fortify"
-    "stackprotector"
-  ];
-
-  nativeCheckInputs = [ python3 ];
-
-  doCheck = true;
-
-  checkFlags = [
-    "LC_ALL=en_US.UTF-8"
-  ]
-  # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Bitcoin's GUI.
-  # See also https://github.com/NixOS/nixpkgs/issues/24256
-  ++ lib.optional withGui "QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}";
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Open Source implementation of advanced blockchain features extending the Bitcoin protocol";
-    longDescription = ''
-      The Elements blockchain platform is a collection of feature experiments and extensions to the
-      Bitcoin protocol. This platform enables anyone to build their own businesses or networks
-      pegged to Bitcoin as a sidechain or run as a standalone blockchain with arbitrary asset
-      tokens.
-    '';
-    homepage = "https://www.github.com/ElementsProject/elements";
-    maintainers = with lib.maintainers; [ prusnak ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/el/elements/package.nix b/pkgs/by-name/el/elements/package.nix
new file mode 100644
index 000000000000..2bdac00f7537
--- /dev/null
+++ b/pkgs/by-name/el/elements/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  util-linux,
+  hexdump,
+  darwin,
+  boost,
+  libevent,
+  miniupnpc,
+  zeromq,
+  zlib,
+  db48,
+  sqlite,
+  qrencode,
+  qt5,
+  python3,
+  withGui ? true,
+  withWallet ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = if withGui then "elements" else "elementsd";
+  version = "23.3.3";
+
+  src = fetchFromGitHub {
+    owner = "ElementsProject";
+    repo = "elements";
+    rev = "elements-${finalAttrs.version}";
+    sha256 = "sha256-u0/IVOr6ivN7SrM44NPNqs0yPBDqElD79pKcn+384B4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ hexdump ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    darwin.autoSignDarwinBinariesHook
+  ]
+  ++ lib.optionals withGui [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [
+    boost
+    libevent
+    miniupnpc
+    zeromq
+    zlib
+  ]
+  ++ lib.optionals withWallet [
+    db48
+    sqlite
+  ]
+  ++ lib.optionals withGui [
+    qrencode
+    qt5.qtbase
+    qt5.qttools
+  ];
+
+  configureFlags = [
+    "--with-boost-libdir=${boost.out}/lib"
+    "--disable-bench"
+  ]
+  ++ lib.optionals (!finalAttrs.doCheck) [
+    "--disable-tests"
+    "--disable-gui-tests"
+  ]
+  ++ lib.optionals (!withWallet) [
+    "--disable-wallet"
+  ]
+  ++ lib.optionals withGui [
+    "--with-gui=qt5"
+    "--with-qt-bindir=${qt5.qtbase.dev}/bin:${qt5.qttools.dev}/bin"
+  ];
+
+  # fix "Killed: 9  test/test_bitcoin"
+  # https://github.com/NixOS/nixpkgs/issues/179474
+  hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
+    "fortify"
+    "stackprotector"
+  ];
+
+  nativeCheckInputs = [ python3 ];
+
+  doCheck = true;
+
+  checkFlags = [
+    "LC_ALL=en_US.UTF-8"
+  ]
+  # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Bitcoin's GUI.
+  # See also https://github.com/NixOS/nixpkgs/issues/24256
+  ++ lib.optional withGui "QT_PLUGIN_PATH=${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Open Source implementation of advanced blockchain features extending the Bitcoin protocol";
+    longDescription = ''
+      The Elements blockchain platform is a collection of feature experiments and extensions to the
+      Bitcoin protocol. This platform enables anyone to build their own businesses or networks
+      pegged to Bitcoin as a sidechain or run as a standalone blockchain with arbitrary asset
+      tokens.
+    '';
+    homepage = "https://www.github.com/ElementsProject/elements";
+    maintainers = with lib.maintainers; [ prusnak ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b99f6b6a4de6..db44e9a216d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10453,13 +10453,8 @@ with pkgs;
     withGui = false;
   };
 
-  elements = libsForQt5.callPackage ../applications/blockchains/elements {
-    withGui = true;
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-  elementsd = callPackage ../applications/blockchains/elements {
+  elementsd = elements.override {
     withGui = false;
-    inherit (darwin) autoSignDarwinBinariesHook;
   };
 
   gridcoin-researchd = gridcoin-research.override { withGui = false; };
