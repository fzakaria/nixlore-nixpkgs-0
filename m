From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spring: cleanup undropped files
Date: Sun, 26 Jul 2026 03:05:47 +0000
Message-ID: <545825.patch.b05b2c6139b7@nixpkgs.nixlore.dev>
In-Reply-To: <545825@nixpkgs.nixlore.dev>
References: <545825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545825/commits/b05b2c6139b795c38984579bde715a52516d43ae
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/spring/fix-certs.patch      | 11 ----
 pkgs/games/spring/revert_58b423e.patch | 16 -----
 pkgs/games/spring/springlobby.nix      | 83 --------------------------
 3 files changed, 110 deletions(-)
 delete mode 100644 pkgs/games/spring/fix-certs.patch
 delete mode 100644 pkgs/games/spring/revert_58b423e.patch
 delete mode 100644 pkgs/games/spring/springlobby.nix

diff --git a/pkgs/games/spring/fix-certs.patch b/pkgs/games/spring/fix-certs.patch
deleted file mode 100644
index b31160a05cc6..000000000000
--- a/pkgs/games/spring/fix-certs.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/downloader/lib/src/Downloader/CurlWrapper.cpp
-+++ b/src/downloader/lib/src/Downloader/CurlWrapper.cpp
-@@ -108,7 +108,6 @@
- 		if (res != CURLE_OK) {
- 			LOG_WARN("Error setting CURLOPT_CAPATH: %d", res);
- 		}
--		return;
- 	}
- 
- 	const std::string cafile = GetCAFilePath();
-
diff --git a/pkgs/games/spring/revert_58b423e.patch b/pkgs/games/spring/revert_58b423e.patch
deleted file mode 100644
index 79a42cefa5a6..000000000000
--- a/pkgs/games/spring/revert_58b423e.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- a/src/utils/slpaths.cpp
-+++ b/src/utils/slpaths.cpp
-@@ -165,13 +165,10 @@
- 			usync_paths.push_back(bundle);
- 		}
- 		if (!SlPaths::IsPortableMode()) {
--			/*
--//FIXME: reenable when #707 is fixed / spring 102.0 is "established"
- 			LSL::SpringBundle systembundle;
- 			if (LSL::SpringBundle::LocateSystemInstalledSpring(systembundle)) {
- 				usync_paths.push_back(systembundle);
- 			}
--*/
- 
- 			std::vector<std::string> paths;
- 			PossibleEnginePaths(paths);
diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
deleted file mode 100644
index 8c4d7ac369f7..000000000000
--- a/pkgs/games/spring/springlobby.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  wxwidgets_3_2,
-  openal,
-  pkg-config,
-  curl,
-  libtorrent-rasterbar,
-  libpng,
-  libx11,
-  gettext,
-  boost,
-  libnotify,
-  gtk3,
-  doxygen,
-  spring,
-  makeWrapper,
-  glib,
-  minizip,
-  alure,
-  pcre,
-  jsoncpp,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "springlobby";
-  version = "0.273";
-
-  src = fetchurl {
-    url = "https://springlobby.springrts.com/dl/stable/springlobby-${version}.tar.bz2";
-    sha256 = "sha256-XkU6i6ABCgw3H9vJu0xjHRO1BglueYM1LyJxcZdOrDk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    gettext
-    doxygen
-    makeWrapper
-  ];
-  buildInputs = [
-    wxwidgets_3_2
-    openal
-    curl
-    libtorrent-rasterbar
-    pcre
-    jsoncpp
-    boost
-    libpng
-    libx11
-    libnotify
-    gtk3
-    glib
-    minizip
-    alure
-  ];
-
-  patches = [
-    ./revert_58b423e.patch # Allows springLobby to continue using system installed spring until #707 is fixed
-    ./fix-certs.patch
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/springlobby \
-      --prefix PATH : "${spring}/bin" \
-      --set SPRING_BUNDLE_DIR "${spring}/lib"
-  '';
-
-  meta = {
-    homepage = "https://springlobby.springrts.com";
-    description = "Cross-platform lobby client for the Spring RTS project";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      qknight
-    ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-  };
-}
