From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dashcore: init at 22.1.3
Date: Thu, 21 Aug 2025 07:44:32 +0000
Message-ID: <435503.patch.24d4f00e203f@nixpkgs.nixlore.dev>
In-Reply-To: <435503@nixpkgs.nixlore.dev>
References: <435503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435503/commits/24d4f00e203f89c2567091d4aaa2cdf9f6ee8a29
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/dashcore/default.nix          | 128 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  10 ++
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/applications/blockchains/dashcore/default.nix

diff --git a/pkgs/applications/blockchains/dashcore/default.nix b/pkgs/applications/blockchains/dashcore/default.nix
new file mode 100644
index 000000000000..66ac8dd1e37f
--- /dev/null
+++ b/pkgs/applications/blockchains/dashcore/default.nix
@@ -0,0 +1,128 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, boost
+, libevent
+, db48
+, autoSignDarwinBinariesHook,
+, sqlite
+, zeromq
+, zlib
+, miniupnpc
+, qtbase ? null
+, qttools ? null
+, wrapQtAppsHook ? null
+, protobuf
+, qrencode
+, python3
+, gmp
+, libbacktrace
+, copyDesktopItems
+, makeDesktopItem
+, util-linux
+, gitUpdater
+, withGui ? true
+, withWallet ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dashcore";
+  version = "22.1.3";
+
+  src = fetchFromGitHub {
+    owner = "dashpay";
+    repo = "dash";
+    rev = "v${version}";
+    sha256 = "15chd802km38jv1g4pdbqvydynqc6iqig3d8bxfmazaxjbkcrfgb";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    python3
+    util-linux
+  ] 
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    autoSignDarwinBinariesHook
+    ]
+    ++ lib.optionals withGui [
+    wrapQtAppsHook
+    copyDesktopItems
+    qttools
+  ];
+
+  buildInputs = [
+    boost
+    libevent
+    zlib
+    miniupnpc
+    protobuf
+    gmp
+    libbacktrace
+  ] ++ lib.optionals withWallet [
+    db48
+    sqlite
+  ] ++ lib.optionals withGui [
+    qtbase
+    qttools
+    qrencode
+  ];
+
+  preConfigure = lib.optionalString withGui ''
+    export LRELEASE="${qttools.dev}/bin/lrelease"
+  '';
+
+  configureFlags = [
+    "--with-boost-libdir=${boost.out}/lib"
+    "--disable-bench"
+  ] ++ lib.optionals (!withWallet) [
+    "--disable-wallet"
+  ] ++ lib.optionals (!withGui) [
+    "--without-gui"
+  ];
+
+  enableParallelBuilding = true;
+  
+  # Qt tests require a display and fail in sandboxed builds
+  doCheck = !withGui;
+
+  postInstall = lib.optionalString withGui ''
+    mkdir -p $out/share/pixmaps
+    cp share/pixmaps/dash128.png $out/share/pixmaps/dash.png
+  '';
+
+  desktopItems = lib.optionals withGui [
+    (makeDesktopItem {
+      name = "dash-qt";
+      exec = "dash-qt %u";
+      icon = "dash";
+      desktopName = "Dash Core";
+      genericName = "Dash Core QT";
+      comment = "Dash Core QT - Digital Cash";
+      categories = [ "Finance" "Network" ];
+      mimeTypes = [ "x-scheme-handler/dash" ];
+    })
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Dash Core - Digital Cash cryptocurrency wallet and node";
+    longDescription = ''
+      Dash is an open source peer-to-peer cryptocurrency with a strong focus on the
+      payments industry. Dash offers a form of money that is portable, inexpensive,
+      divisible and fast. It can be spent securely both online and in person with only
+      minimal transaction fees.
+    '';
+    homepage = "https://www.dash.org/";
+    changelog = "https://github.com/dashpay/dash/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ktechmidas ];
+    platforms = platforms.unix;
+    mainProgram = if withGui then "dash-qt" else "dashd";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e6ce9df3229..56c2fef0d881 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13991,6 +13991,16 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
+  dashcore = libsForQt5.callPackage ../applications/blockchains/dashcore {
+    withGui = true;
+    inherit (darwin) autoSignDarwinBinariesHook;
+  };
+
+  dashcore = callPackage ../applications/blockchains/dashcore {
+    withGui = false;
+    inherit (darwin) autoSignDarwinBinariesHook;
+  };
+
   elements = libsForQt5.callPackage ../applications/blockchains/elements {
     withGui = true;
     inherit (darwin) autoSignDarwinBinariesHook;
