From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vertcoin: 0.18.0 -> 23.2
Date: Wed, 26 Nov 2025 08:01:59 +0000
Message-ID: <465180.patch.8456943d034c@nixpkgs.nixlore.dev>
In-Reply-To: <465180@nixpkgs.nixlore.dev>
References: <465180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465180/commits/8456943d034c2a0203cdfbd827cc31215d070aec
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/vertcoin/default.nix          | 89 -------------------
 pkgs/by-name/ve/vertcoin/package.nix          | 74 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 76 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/vertcoin/default.nix
 create mode 100644 pkgs/by-name/ve/vertcoin/package.nix

diff --git a/pkgs/applications/blockchains/vertcoin/default.nix b/pkgs/applications/blockchains/vertcoin/default.nix
deleted file mode 100644
index c5abb5aabed0..000000000000
--- a/pkgs/applications/blockchains/vertcoin/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  openssl,
-  boost,
-  libevent,
-  autoreconfHook,
-  db4,
-  pkg-config,
-  protobuf,
-  hexdump,
-  zeromq,
-  gmp,
-  withGui,
-  qtbase ? null,
-  qttools ? null,
-  wrapQtAppsHook ? null,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vertcoin";
-  version = "0.18.0";
-
-  name = pname + toString (lib.optional (!withGui) "d") + "-" + version;
-
-  src = fetchFromGitHub {
-    owner = pname + "-project";
-    repo = pname + "-core";
-    rev = "2bd6dba7a822400581d5a6014afd671fb7e61f36";
-    sha256 = "ua9xXA+UQHGVpCZL0srX58DDUgpfNa+AAIKsxZbhvMk=";
-  };
-
-  patches = [
-    # Fix build on gcc-13 due to missing <stdexcept> headers
-    (fetchpatch {
-      name = "gcc-13-p1.patch";
-      url = "https://github.com/vertcoin-project/vertcoin-core/commit/398768769f85cc1b6ff212ed931646b59fa1acd6.patch";
-      hash = "sha256-4nnE4W0Z5HzVaJ6tB8QmyohXmt6UHUGgDH+s9bQaxhg=";
-    })
-    (fetchpatch {
-      name = "gcc-13-p2.patch";
-      url = "https://github.com/vertcoin-project/vertcoin-core/commit/af862661654966d5de614755ab9bd1b5913e0959.patch";
-      hash = "sha256-4hcJIje3VAdEEpn2tetgvgZ8nVft+A64bfWLspQtbVw=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    hexdump
-  ]
-  ++ lib.optionals withGui [
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    openssl
-    boost
-    libevent
-    db4
-    zeromq
-    gmp
-  ]
-  ++ lib.optionals withGui [
-    qtbase
-    qttools
-    protobuf
-  ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--with-boost-libdir=${boost.out}/lib"
-  ]
-  ++ lib.optionals withGui [
-    "--with-gui=qt5"
-    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
-  ];
-
-  meta = with lib; {
-    description = "Digital currency with mining decentralisation and ASIC resistance as a key focus";
-    homepage = "https://vertcoin.org/";
-    license = licenses.mit;
-    maintainers = [ maintainers.mmahut ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ve/vertcoin/package.nix b/pkgs/by-name/ve/vertcoin/package.nix
new file mode 100644
index 000000000000..6d6774aa147e
--- /dev/null
+++ b/pkgs/by-name/ve/vertcoin/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  boost,
+  libevent,
+  autoreconfHook,
+  db4,
+  pkg-config,
+  protobuf,
+  hexdump,
+  zeromq,
+  gmp,
+  withGui,
+  qtbase ? null,
+  qttools ? null,
+  wrapQtAppsHook ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vertcoin";
+  version = "23.2";
+
+  name = finalAttrs.pname + toString (lib.optional (!withGui) "d") + "-" + finalAttrs.version;
+
+  src = fetchFromGitHub {
+    owner = finalAttrs.pname + "-project";
+    repo = finalAttrs.pname + "-core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IhTNVKsvTAfnB1OT68uPMnbqSrZJfHPKWg3tnFsOGfk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    hexdump
+  ]
+  ++ lib.optionals withGui [
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    openssl
+    boost
+    libevent
+    db4
+    zeromq
+    gmp
+  ]
+  ++ lib.optionals withGui [
+    qtbase
+    qttools
+    protobuf
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-boost-libdir=${boost.out}/lib"
+  ]
+  ++ lib.optionals withGui [
+    "--with-gui=qt5"
+    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
+  ];
+
+  meta = {
+    description = "Digital currency with mining decentralisation and ASIC resistance as a key focus";
+    homepage = "https://vertcoin.org/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.mmahut ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e39c5a7fd8c8..34f589595792 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12820,10 +12820,10 @@ with pkgs;
     teos-watchtower-plugin
     ;
 
-  vertcoin = libsForQt5.callPackage ../applications/blockchains/vertcoin {
+  vertcoin = libsForQt5.callPackage ../by-name/ve/vertcoin/package.nix {
     withGui = true;
   };
-  vertcoind = callPackage ../applications/blockchains/vertcoin {
+  vertcoind = callPackage ../by-name/ve/vertcoin/package.nix {
     withGui = false;
   };
 
