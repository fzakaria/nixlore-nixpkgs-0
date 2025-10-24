From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] chiaki: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:23 +0000
Message-ID: <455402.patch.d833a6648459@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/d833a664845968330607bd6f2d4b90562d5e33dd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiaki/package.nix | 68 ++++++++++++++++++++++++++++
 pkgs/games/chiaki/default.nix      | 71 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 68 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ch/chiaki/package.nix
 delete mode 100644 pkgs/games/chiaki/default.nix

diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
new file mode 100644
index 000000000000..76bba18cd7c4
--- /dev/null
+++ b/pkgs/by-name/ch/chiaki/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  pkg-config,
+  ffmpeg,
+  libopus,
+  SDL2,
+  libevdev,
+  udev,
+  nanopb,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chiaki";
+  version = "2.2.0";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~thestr4ng3r/chiaki";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-mLx2ygMlIuDJt9iT4nIj/dcLGjMvvmneKd49L7C3BQk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+    'cmake_minimum_required(VERSION 3.2)' \
+    'cmake_minimum_required(VERSION 3.5)'
+  '';
+
+  buildInputs = [
+    ffmpeg
+    libopus
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    libsForQt5.qtsvg
+    SDL2
+    nanopb
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libevdev
+    udev
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libsForQt5.qtmacextras
+  ];
+
+  doCheck = true;
+
+  installCheckPhase = "$out/bin/chiaki --help";
+
+  meta = {
+    homepage = "https://git.sr.ht/~thestr4ng3r/chiaki";
+    description = "Free and Open Source PlayStation Remote Play Client";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+    mainProgram = "chiaki";
+  };
+})
diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
deleted file mode 100644
index 03e5c528ac2f..000000000000
--- a/pkgs/games/chiaki/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  cmake,
-  pkg-config,
-  ffmpeg,
-  libopus,
-  mkDerivation,
-  qtbase,
-  qtmultimedia,
-  qtsvg,
-  SDL2,
-  libevdev,
-  udev,
-  qtmacextras,
-  nanopb,
-}:
-
-mkDerivation rec {
-  pname = "chiaki";
-  version = "2.2.0";
-
-  src = fetchgit {
-    url = "https://git.sr.ht/~thestr4ng3r/chiaki";
-    rev = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-mLx2ygMlIuDJt9iT4nIj/dcLGjMvvmneKd49L7C3BQk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-    'cmake_minimum_required(VERSION 3.2)' \
-    'cmake_minimum_required(VERSION 3.5)'
-  '';
-
-  buildInputs = [
-    ffmpeg
-    libopus
-    qtbase
-    qtmultimedia
-    qtsvg
-    SDL2
-    nanopb
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libevdev
-    udev
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    qtmacextras
-  ];
-
-  doCheck = true;
-
-  installCheckPhase = "$out/bin/chiaki --help";
-
-  meta = with lib; {
-    homepage = "https://git.sr.ht/~thestr4ng3r/chiaki";
-    description = "Free and Open Source PlayStation Remote Play Client";
-    license = licenses.agpl3Only;
-    maintainers = [ ];
-    platforms = platforms.all;
-    mainProgram = "chiaki";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 834c9c214811..413f0c04ceec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13078,8 +13078,6 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  chiaki = libsForQt5.callPackage ../games/chiaki { };
-
   chiaki-ng = kdePackages.callPackage ../games/chiaki-ng { };
 
   cockatrice = libsForQt5.callPackage ../games/cockatrice {
