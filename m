From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] obs-studio-plugins.obs-ndi: remove
Date: Mon, 29 Sep 2025 00:54:15 +0000
Message-ID: <447035.patch.2150ba297cd6@nixpkgs.nixlore.dev>
In-Reply-To: <447035@nixpkgs.nixlore.dev>
References: <447035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447035/commits/2150ba297cd67bd77cc8bc2434a659b18e2d447b
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not maintained anymore and incompatible with obs-studio 32. Was replaced
by distroav.
---
 .../video/obs-studio/plugins/default.nix      |  2 -
 .../obs-studio/plugins/obs-ndi/default.nix    | 62 -------------------
 .../plugins/obs-ndi/hardcode-ndi-path.patch   | 16 -----
 3 files changed, 80 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index d0cc348da0ec..96a0d0e83c81 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -60,8 +60,6 @@
 
   obs-mute-filter = callPackage ./obs-mute-filter.nix { };
 
-  obs-ndi = qt6Packages.callPackage ./obs-ndi { };
-
   obs-noise = callPackage ./obs-noise.nix { };
 
   obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
deleted file mode 100644
index e7b2784fff6e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-  qtbase,
-  ndi,
-  curl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-ndi";
-  version = "4.14.1";
-
-  nativeBuildInputs = [
-    cmake
-    qtbase
-  ];
-  buildInputs = [
-    obs-studio
-    qtbase
-    ndi
-    curl
-  ];
-
-  src = fetchFromGitHub {
-    owner = "Palakis";
-    repo = "obs-ndi";
-    rev = version;
-    sha256 = "sha256-ex/fZmZpFM6GTKNBQClzSf6Ns0Yts5+0PAmf5mIQCwc=";
-  };
-
-  patches = [
-    ./hardcode-ndi-path.patch
-  ];
-
-  postPatch = ''
-    # Add path (variable added in hardcode-ndi-path.patch
-    sed -i -e s,@NDI@,${ndi},g src/plugin-main.cpp
-
-    # Replace bundled NDI SDK with the upstream version
-    # (This fixes soname issues)
-    rm -rf lib/ndi
-    ln -s ${ndi}/include lib/ndi
-  '';
-
-  cmakeFlags = [ "-DENABLE_QT=ON" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "Network A/V plugin for OBS Studio";
-    homepage = "https://github.com/Palakis/obs-ndi";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ jshcmpbll ];
-    platforms = platforms.linux;
-    hydraPlatforms = ndi.meta.hydraPlatforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch b/pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch
deleted file mode 100644
index c8b400b682d8..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/plugin-main.cpp b/src/plugin-main.cpp
-index 0d94add..617af73 100644
---- a/src/plugin-main.cpp
-+++ b/src/plugin-main.cpp
-@@ -244,10 +244,7 @@ const NDIlib_v4 *load_ndilib()
- 	if (!path.isEmpty()) {
- 		locations << path;
- 	}
--#if defined(__linux__) || defined(__APPLE__)
--	locations << "/usr/lib";
--	locations << "/usr/local/lib";
--#endif
-+	locations << "@NDI@/lib";
-	for (auto location : locations) {
- 		path = QDir::cleanPath(
- 			QDir(location).absoluteFilePath(NDILIB_LIBRARY_NAME));
