From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] pokerth: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:50 +0000
Message-ID: <482587.patch.40391446cde7@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/40391446cde76d109cf9ec530a3992b4b8a23108
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/po/pokerth/package.nix | 96 ++++++++++++++++++++++++++++
 pkgs/games/pokerth/default.nix      | 98 -----------------------------
 pkgs/top-level/all-packages.nix     |  9 +--
 3 files changed, 97 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/by-name/po/pokerth/package.nix
 delete mode 100644 pkgs/games/pokerth/default.nix

diff --git a/pkgs/by-name/po/pokerth/package.nix b/pkgs/by-name/po/pokerth/package.nix
new file mode 100644
index 000000000000..39b70fbd9f18
--- /dev/null
+++ b/pkgs/by-name/po/pokerth/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  qt5,
+  fetchFromGitHub,
+  fetchpatch,
+  SDL,
+  SDL_mixer,
+  boost181,
+  curl,
+  gsasl,
+  libgcrypt,
+  libircclient,
+  protobuf_21,
+  sqlite,
+  tinyxml,
+  target ? "client",
+}:
+
+let
+  boost = boost181;
+  protobuf = protobuf_21;
+in
+
+qt5.mkDerivation rec {
+  pname = "pokerth-${target}";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "pokerth";
+    repo = "pokerth";
+    rev = "v${version}";
+    hash = "sha256-j4E3VMpaPqX7+hE3wYRZZUeRD//F+K2Gp8oPmJqX5FQ=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "pokerth-1.1.2.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
+      hash = "sha256-we2UOCFF5J/Wlji/rJeCHDu/dNsUU+R+bTw83AmvDxs=";
+    })
+    (fetchpatch {
+      name = "pokerth-1.1.2.patch.2019";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2019?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
+      hash = "sha256-m6uFPmPC3T9kV7EI1p33vQSi0d/w+YCH0dKjviAphMY=";
+    })
+    (fetchpatch {
+      name = "pokerth-1.1.2.patch.2020";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2020?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
+      hash = "sha256-I2qrgLGSMvFDHyUZFWGPGnuecZ914NBf2uGK02X/wOg=";
+    })
+  ];
+
+  postPatch = ''
+    for f in *.pro; do
+      substituteInPlace $f \
+        --replace '$$'{PREFIX}/include/libircclient ${libircclient.dev}/include/libircclient \
+        --replace 'LIB_DIRS =' 'LIB_DIRS = ${boost.out}/lib' \
+        --replace /opt/gsasl ${gsasl}
+    done
+  '';
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_mixer
+    boost
+    curl
+    gsasl
+    libgcrypt
+    libircclient
+    protobuf
+    qt5.qtbase
+    sqlite
+    tinyxml
+  ];
+
+  qmakeFlags = [
+    "CONFIG+=${target}"
+    "pokerth.pro"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL}/include/SDL";
+
+  meta = {
+    homepage = "https://www.pokerth.net";
+    description = "Poker game ${target}";
+    mainProgram = "pokerth";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ obadz ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/games/pokerth/default.nix b/pkgs/games/pokerth/default.nix
deleted file mode 100644
index 9f2df261d8e2..000000000000
--- a/pkgs/games/pokerth/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  fetchpatch,
-  qmake,
-  qtbase,
-  SDL,
-  SDL_mixer,
-  boost181,
-  curl,
-  gsasl,
-  libgcrypt,
-  libircclient,
-  protobuf,
-  sqlite,
-  wrapQtAppsHook,
-  tinyxml,
-  target ? "client",
-}:
-
-let
-  boost = boost181;
-in
-
-mkDerivation rec {
-  pname = "pokerth-${target}";
-  version = "1.1.2";
-
-  src = fetchFromGitHub {
-    owner = "pokerth";
-    repo = "pokerth";
-    rev = "v${version}";
-    hash = "sha256-j4E3VMpaPqX7+hE3wYRZZUeRD//F+K2Gp8oPmJqX5FQ=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "pokerth-1.1.2.patch";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
-      hash = "sha256-we2UOCFF5J/Wlji/rJeCHDu/dNsUU+R+bTw83AmvDxs=";
-    })
-    (fetchpatch {
-      name = "pokerth-1.1.2.patch.2019";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2019?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
-      hash = "sha256-m6uFPmPC3T9kV7EI1p33vQSi0d/w+YCH0dKjviAphMY=";
-    })
-    (fetchpatch {
-      name = "pokerth-1.1.2.patch.2020";
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/pokerth-1.1.2.patch.2020?h=pokerth&id=7734029cf9c6ef58f42ed873e1b9c3c19eb1df3b";
-      hash = "sha256-I2qrgLGSMvFDHyUZFWGPGnuecZ914NBf2uGK02X/wOg=";
-    })
-  ];
-
-  postPatch = ''
-    for f in *.pro; do
-      substituteInPlace $f \
-        --replace '$$'{PREFIX}/include/libircclient ${libircclient.dev}/include/libircclient \
-        --replace 'LIB_DIRS =' 'LIB_DIRS = ${boost.out}/lib' \
-        --replace /opt/gsasl ${gsasl}
-    done
-  '';
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    SDL
-    SDL_mixer
-    boost
-    curl
-    gsasl
-    libgcrypt
-    libircclient
-    protobuf
-    qtbase
-    sqlite
-    tinyxml
-  ];
-
-  qmakeFlags = [
-    "CONFIG+=${target}"
-    "pokerth.pro"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL}/include/SDL";
-
-  meta = {
-    homepage = "https://www.pokerth.net";
-    description = "Poker game ${target}";
-    mainProgram = "pokerth";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ obadz ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4456a23934ab..7b779e18478d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12349,14 +12349,7 @@ with pkgs;
 
   papermc = papermcServers.papermc;
 
-  pokerth = libsForQt5.callPackage ../games/pokerth {
-    protobuf = protobuf_21;
-  };
-
-  pokerth-server = libsForQt5.callPackage ../games/pokerth {
-    target = "server";
-    protobuf = protobuf_21;
-  };
+  pokerth-server = pokerth.override { target = "server"; };
 
   inherit (import ../games/quake3 pkgs.callPackage)
     quake3wrapper
