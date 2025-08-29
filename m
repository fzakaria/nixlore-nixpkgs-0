From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-ndi: remove, renamed to DistroAV
Date: Fri, 29 Aug 2025 23:35:41 +0000
Message-ID: <438431.patch.efc9a52b489b@nixpkgs.nixlore.dev>
In-Reply-To: <438431@nixpkgs.nixlore.dev>
References: <438431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438431/commits/efc9a52b489bb5ea3af3ce8dc663052ba4f660a2
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OBS plugin obs-ndi has been renamed upstream to DistroAV.
The new plugin has already been added to nixpkgs and obs-ndi is
no longer needed.
---
 .../video/obs-studio/plugins/default.nix      |  2 -
 .../obs-studio/plugins/obs-ndi/default.nix    | 62 -------------------
 .../plugins/obs-ndi/hardcode-ndi-path.patch   | 16 -----
 3 files changed, 80 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi/default.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-ndi/hardcode-ndi-path.patch

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 2131744b0a54..05ff30974bc6 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -60,8 +60,6 @@
 
   obs-mute-filter = callPackage ./obs-mute-filter.nix { };
 
-  obs-ndi = qt6Packages.callPackage ./obs-ndi { };
-
   obs-noise = callPackage ./obs-noise.nix { };
 
   obs-nvfbc = callPackage ./obs-nvfbc.nix { };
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
