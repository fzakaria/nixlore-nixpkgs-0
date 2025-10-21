From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] sayonara: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:23 +0000
Message-ID: <454032.patch.94e81c1f9536@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/94e81c1f953643fbdd1eebe79f9f1edc36d97cf7
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sayonara/default.nix | 90 --------------------
 pkgs/by-name/sa/sayonara/package.nix         | 90 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 90 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/audio/sayonara/default.nix
 create mode 100644 pkgs/by-name/sa/sayonara/package.nix

diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
deleted file mode 100644
index bd9331d6bc7e..000000000000
--- a/pkgs/applications/audio/sayonara/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  mkDerivation,
-  cmake,
-  fetchFromGitLab,
-  nix-update-script,
-  gst_all_1,
-  lib,
-  libpulseaudio,
-  ninja,
-  pcre,
-  pkg-config,
-  qtbase,
-  qttools,
-  taglib,
-  zlib,
-  python3,
-}:
-
-let
-  py = python3.withPackages (
-    ps: with ps; [
-      pydbus
-    ]
-  );
-in
-mkDerivation rec {
-  pname = "sayonara";
-  version = "1.10.0-stable1";
-
-  src = fetchFromGitLab {
-    owner = "luciocarreras";
-    repo = "sayonara-player";
-    rev = version;
-    hash = "sha256-ZcuWe1dsLJS4/nLXSSKB7wzPU9COFyE4vPSwZIo0bgI=";
-  };
-
-  # error: no matching function for call to 'max'
-  postPatch = ''
-    substituteInPlace src/Components/Playlist/PlaylistModifiers.cpp \
-      --replace-fail "std::max" "std::max<MilliSeconds>"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    qttools
-  ];
-
-  buildInputs = [
-    libpulseaudio
-    pcre
-    qtbase
-    taglib
-    zlib
-    py
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-  ]);
-
-  # we carry the patched taglib 1.11.1 that doesn't break ogg but sayonara just
-  # checks for the version
-  cmakeFlags = [
-    "-DWITH_SYSTEM_TAGLIB=ON"
-  ];
-
-  # gstreamer cannot otherwise be found
-  env.NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
-
-  postInstall = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Sayonara music player";
-    homepage = "https://sayonara-player.com/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ deepfire ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
new file mode 100644
index 000000000000..ac4043f3b686
--- /dev/null
+++ b/pkgs/by-name/sa/sayonara/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  cmake,
+  fetchFromGitLab,
+  nix-update-script,
+  gst_all_1,
+  lib,
+  libpulseaudio,
+  ninja,
+  pcre,
+  pkg-config,
+  taglib,
+  zlib,
+  python3,
+  libsForQt5,
+}:
+
+let
+  py = python3.withPackages (
+    ps: with ps; [
+      pydbus
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sayonara";
+  version = "1.10.0-stable1";
+
+  src = fetchFromGitLab {
+    owner = "luciocarreras";
+    repo = "sayonara-player";
+    tag = finalAttrs.version;
+    hash = "sha256-ZcuWe1dsLJS4/nLXSSKB7wzPU9COFyE4vPSwZIo0bgI=";
+  };
+
+  # error: no matching function for call to 'max'
+  postPatch = ''
+    substituteInPlace src/Components/Playlist/PlaylistModifiers.cpp \
+      --replace-fail "std::max" "std::max<MilliSeconds>"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libpulseaudio
+    pcre
+    libsForQt5.qtbase
+    taglib
+    zlib
+    py
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+  ]);
+
+  # we carry the patched taglib 1.11.1 that doesn't break ogg but sayonara just
+  # checks for the version
+  cmakeFlags = [
+    "-DWITH_SYSTEM_TAGLIB=ON"
+  ];
+
+  # gstreamer cannot otherwise be found
+  env.NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
+
+  postInstall = ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Sayonara music player";
+    homepage = "https://sayonara-player.com/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ deepfire ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28073e101548..5a0e4d8350ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12357,8 +12357,6 @@ with pkgs;
 
   rusty-psn-gui = rusty-psn.override { withGui = true; };
 
-  sayonara = libsForQt5.callPackage ../applications/audio/sayonara { };
-
   scantailor-advanced = callPackage ../applications/graphics/scantailor/advanced.nix { };
 
   scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
