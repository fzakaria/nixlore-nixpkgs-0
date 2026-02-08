From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: rename from melonDS
Date: Sun, 08 Feb 2026 21:04:28 +0000
Message-ID: <488477.patch.5434fde466de@nixpkgs.nixlore.dev>
In-Reply-To: <488477@nixpkgs.nixlore.dev>
References: <488477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488477/commits/5434fde466de556212ab94981595bac6c267d108
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/me/melonDS/package.nix | 114 ----------------------------
 pkgs/by-name/me/melonds/package.nix | 114 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |   1 +
 3 files changed, 115 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/by-name/me/melonDS/package.nix
 create mode 100644 pkgs/by-name/me/melonds/package.nix

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
deleted file mode 100644
index 6b05243ab6d7..000000000000
--- a/pkgs/by-name/me/melonDS/package.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  SDL2,
-  cmake,
-  enet,
-  extra-cmake-modules,
-  fetchFromGitHub,
-  faad2,
-  libGL,
-  libarchive,
-  libpcap,
-  libslirp,
-  pipewire,
-  pkg-config,
-  qt6,
-  stdenv,
-  unstableGitUpdater,
-  wayland,
-  zstd,
-}:
-
-let
-  inherit (qt6)
-    qtbase
-    qtmultimedia
-    qtwayland
-    wrapQtAppsHook
-    ;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "melonDS";
-  version = "1.1-unstable-2026-02-02";
-
-  src = fetchFromGitHub {
-    owner = "melonDS-emu";
-    repo = "melonDS";
-    rev = "8104a20be1d8370499667da32a5196939e5af584";
-    hash = "sha256-8taczrHnez2lW++grMF/nfONZcGmq1Qg/QiuhXYHbms=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    SDL2
-    enet
-    faad2
-    libarchive
-    libslirp
-    libGL
-    qtbase
-    qtmultimedia
-    zstd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wayland
-    qtwayland
-  ];
-
-  cmakeFlags = [ (lib.cmakeBool "USE_QT6" true) ];
-
-  strictDeps = true;
-
-  qtWrapperArgs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libpcap
-          pipewire
-          wayland
-        ]
-      }"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
-    ];
-
-  passthru = {
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = {
-    homepage = "https://melonds.kuribo64.net/";
-    description = "Work in progress Nintendo DS emulator";
-    longDescription = ''
-      melonDS aims at providing fast and accurate Nintendo DS emulation. While
-      it is still a work in progress, it has a pretty solid set of features:
-
-      - Nearly complete core (CPU, video, audio, ...)
-      - JIT recompiler for fast emulation
-      - OpenGL renderer, 3D upscaling
-      - RTC, microphone, lid close/open
-      - Joystick support
-      - Savestates
-      - Various display position/sizing/rotation modes
-      - (WIP) Wifi: local multiplayer, online connectivity
-      - (WIP) DSi emulation
-      - DLDI
-      - (WIP) GBA slot add-ons
-      - and more are planned!
-    '';
-    license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "melonDS";
-    maintainers = with lib.maintainers; [
-      artemist
-      benley
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
new file mode 100644
index 000000000000..cb9cecb0f238
--- /dev/null
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  SDL2,
+  cmake,
+  enet,
+  extra-cmake-modules,
+  fetchFromGitHub,
+  faad2,
+  libGL,
+  libarchive,
+  libpcap,
+  libslirp,
+  pipewire,
+  pkg-config,
+  qt6,
+  stdenv,
+  unstableGitUpdater,
+  wayland,
+  zstd,
+}:
+
+let
+  inherit (qt6)
+    qtbase
+    qtmultimedia
+    qtwayland
+    wrapQtAppsHook
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "melonds";
+  version = "1.1-unstable-2026-02-02";
+
+  src = fetchFromGitHub {
+    owner = "melonDS-emu";
+    repo = "melonDS";
+    rev = "8104a20be1d8370499667da32a5196939e5af584";
+    hash = "sha256-8taczrHnez2lW++grMF/nfONZcGmq1Qg/QiuhXYHbms=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    enet
+    faad2
+    libarchive
+    libslirp
+    libGL
+    qtbase
+    qtmultimedia
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+    qtwayland
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "USE_QT6" true) ];
+
+  strictDeps = true;
+
+  qtWrapperArgs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "--prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libpcap
+          pipewire
+          wayland
+        ]
+      }"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
+    ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    homepage = "https://melonds.kuribo64.net/";
+    description = "Work in progress Nintendo DS emulator";
+    longDescription = ''
+      melonDS aims at providing fast and accurate Nintendo DS emulation. While
+      it is still a work in progress, it has a pretty solid set of features:
+
+      - Nearly complete core (CPU, video, audio, ...)
+      - JIT recompiler for fast emulation
+      - OpenGL renderer, 3D upscaling
+      - RTC, microphone, lid close/open
+      - Joystick support
+      - Savestates
+      - Various display position/sizing/rotation modes
+      - (WIP) Wifi: local multiplayer, online connectivity
+      - (WIP) DSi emulation
+      - DLDI
+      - (WIP) GBA slot add-ons
+      - and more are planned!
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "melonDS";
+    maintainers = with lib.maintainers; [
+      artemist
+      benley
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3a6e77009a26..d6e52aa61c38 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1256,6 +1256,7 @@ mapAliases {
   mediastreamer-openh264 = throw "'mediastreamer-openh264' has been moved to 'linphonePackages.msopenh264'"; # Added 2025-09-20
   meilisearch_1_11 = throw "'meilisearch_1_11' has been removed, as it is no longer supported"; # Added 2025-10-03
   melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
+  melonDS = warnAlias "'melonDS' has been renamed to 'melonds'" melonds; # Added 2026-02-08
   meshlab-unstable = throw "meshlab-unstable has been removed, as it was behind meshlab"; # Added 2025-09-21
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
   microcodeAmd = throw "'microcodeAmd' has been renamed to/replaced by 'microcode-amd'"; # Converted to throw 2025-10-27
