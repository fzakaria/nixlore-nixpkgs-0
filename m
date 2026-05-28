From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digibyte: drop unused expression
Date: Thu, 28 May 2026 20:51:29 +0000
Message-ID: <525350.patch.4815b9ace7cf@nixpkgs.nixlore.dev>
In-Reply-To: <525350@nixpkgs.nixlore.dev>
References: <525350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525350/commits/4815b9ace7cfba10ace2a3ae2110a1fb6f610450
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/digibyte/default.nix          | 72 -------------------
 1 file changed, 72 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/digibyte/default.nix

diff --git a/pkgs/applications/blockchains/digibyte/default.nix b/pkgs/applications/blockchains/digibyte/default.nix
deleted file mode 100644
index 3ea3e96181e2..000000000000
--- a/pkgs/applications/blockchains/digibyte/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  boost,
-  libevent,
-  autoreconfHook,
-  db4,
-  pkg-config,
-  protobuf,
-  hexdump,
-  zeromq,
-  withGui,
-  qtbase ? null,
-  qttools ? null,
-  wrapQtAppsHook ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "digibyte";
-  version = "7.17.3";
-
-  name = finalAttrs.pname + toString (lib.optional (!withGui) "d") + "-" + finalAttrs.version;
-
-  src = fetchFromGitHub {
-    owner = "digibyte-core";
-    repo = "digibyte";
-    rev = "v${finalAttrs.version}";
-    sha256 = "zPwnC2qd28fA1saG4nysPlKU1nnXhfuSG3DpCY6T+kM=";
-  };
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
-  meta = {
-    description = "DigiByte (DGB) is a rapidly growing decentralized, global blockchain";
-    homepage = "https://digibyte.io/";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.mmahut ];
-    platforms = lib.platforms.linux;
-  };
-})
