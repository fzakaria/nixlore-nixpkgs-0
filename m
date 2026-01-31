From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] librepcb: move to by-name
Date: Sat, 31 Jan 2026 21:26:42 +0000
Message-ID: <485734.patch.83f0c0a1b9ec@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/83f0c0a1b9ec1b21a52c3b531cb7bf15a1047180
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/librepcb/default.nix  | 83 -------------------
 pkgs/by-name/li/librepcb/package.nix          | 80 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 80 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/librepcb/default.nix
 create mode 100644 pkgs/by-name/li/librepcb/package.nix

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
deleted file mode 100644
index 90b8c759e5c7..000000000000
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qtbase,
-  qttools,
-  qtsvg,
-  opencascade-occt,
-  libGLU,
-  cmake,
-  wrapQtAppsHook,
-  rustPlatform,
-  cargo,
-  rustc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "librepcb";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "librepcb";
-    repo = "librepcb";
-    rev = version;
-    hash = "sha256-8hMPrpqwGNYXUTJGL/CMSP+Sjv5F6ZTkJHqauuOxwTw=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    qtsvg
-    wrapQtAppsHook
-    opencascade-occt
-    libGLU
-    cargo
-    rustc
-  ];
-  buildInputs = [ qtbase ];
-
-  cargoDeps1 = rustPlatform.fetchCargoVendor {
-    inherit src;
-    cargoRoot = "libs/librepcb/rust-core";
-    hash = "sha256-1td3WjxbDq2lX7c0trpYRhO82ChNAG/ZABBRsekYtq4=";
-  };
-
-  cargoDeps2 = rustPlatform.fetchCargoVendor {
-    inherit src;
-    cargoRoot = "libs/slint";
-    hash = "sha256-DYcKoaOXYFvAi5VyWdhli73s7qrypeXmzGJNhVzcWtY=";
-  };
-
-  postPatch = ''
-    # Set up cargo config for the first Rust library
-    mkdir -p libs/librepcb/rust-core/.cargo
-    cat > libs/librepcb/rust-core/.cargo/config.toml <<EOF
-    [source.crates-io]
-    replace-with = "vendored-sources"
-    [source.vendored-sources]
-    directory = "${cargoDeps1}"
-    EOF
-
-    # Set up cargo config for the second Rust library
-    mkdir -p libs/slint/.cargo
-    cat > libs/slint/.cargo/config.toml <<EOF
-    [source.crates-io]
-    replace-with = "vendored-sources"
-    [source.vendored-sources]
-    directory = "${cargoDeps2}"
-    EOF
-  '';
-
-  meta = {
-    description = "Free EDA software to develop printed circuit boards";
-    homepage = "https://librepcb.org/";
-    maintainers = with lib.maintainers; [
-      luz
-      thoughtpolice
-    ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/li/librepcb/package.nix b/pkgs/by-name/li/librepcb/package.nix
new file mode 100644
index 000000000000..7a371b701c5d
--- /dev/null
+++ b/pkgs/by-name/li/librepcb/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt6,
+  opencascade-occt,
+  libGLU,
+  cmake,
+  rustPlatform,
+  cargo,
+  rustc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "librepcb";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "librepcb";
+    repo = "librepcb";
+    rev = version;
+    hash = "sha256-8hMPrpqwGNYXUTJGL/CMSP+Sjv5F6ZTkJHqauuOxwTw=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.qtsvg
+    qt6.wrapQtAppsHook
+    opencascade-occt
+    libGLU
+    cargo
+    rustc
+  ];
+  buildInputs = [ qt6.qtbase ];
+
+  cargoDeps1 = rustPlatform.fetchCargoVendor {
+    inherit src;
+    cargoRoot = "libs/librepcb/rust-core";
+    hash = "sha256-1td3WjxbDq2lX7c0trpYRhO82ChNAG/ZABBRsekYtq4=";
+  };
+
+  cargoDeps2 = rustPlatform.fetchCargoVendor {
+    inherit src;
+    cargoRoot = "libs/slint";
+    hash = "sha256-DYcKoaOXYFvAi5VyWdhli73s7qrypeXmzGJNhVzcWtY=";
+  };
+
+  postPatch = ''
+    # Set up cargo config for the first Rust library
+    mkdir -p libs/librepcb/rust-core/.cargo
+    cat > libs/librepcb/rust-core/.cargo/config.toml <<EOF
+    [source.crates-io]
+    replace-with = "vendored-sources"
+    [source.vendored-sources]
+    directory = "${cargoDeps1}"
+    EOF
+
+    # Set up cargo config for the second Rust library
+    mkdir -p libs/slint/.cargo
+    cat > libs/slint/.cargo/config.toml <<EOF
+    [source.crates-io]
+    replace-with = "vendored-sources"
+    [source.vendored-sources]
+    directory = "${cargoDeps2}"
+    EOF
+  '';
+
+  meta = {
+    description = "Free EDA software to develop printed circuit boards";
+    homepage = "https://librepcb.org/";
+    maintainers = with lib.maintainers; [
+      luz
+      thoughtpolice
+    ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6c4e1832711..f11567f30c0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12353,8 +12353,6 @@ with pkgs;
 
   kicadAddons = recurseIntoAttrs (callPackage ../by-name/ki/kicad/addons/package.nix { });
 
-  librepcb = qt6Packages.callPackage ../applications/science/electronics/librepcb { };
-
   ngspice = libngspice.override {
     withNgshared = false;
   };
