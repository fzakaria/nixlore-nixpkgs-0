From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glaxnimate: alias to `kdePackages.glaxnimate`
Date: Wed, 17 Sep 2025 20:04:38 +0000
Message-ID: <443852.patch.fda074786345@nixpkgs.nixlore.dev>
In-Reply-To: <443852@nixpkgs.nixlore.dev>
References: <443852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443852/commits/fda0747863457e1661a7ad3374f17aa9f9642595
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 5 version from before the application was part of KDE; does not
build with CMake 4.
---
 .../applications/video/glaxnimate/default.nix | 103 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 1 insertion(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/video/glaxnimate/default.nix

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
deleted file mode 100644
index 498f5eef1fbf..000000000000
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  cmake,
-  zlib,
-  potrace,
-  ffmpeg,
-  libarchive,
-  python3,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
-  testers,
-  qtsvg,
-  qtimageformats,
-  # For the tests
-  glaxnimate, # Call itself, for the tests
-  xvfb-run,
-}:
-let
-  # TODO: try to add a python library, see toPythonModule in doc/languages-frameworks/python.section.md
-  python3WithLibs = python3.withPackages (
-    ps: with ps; [
-      # In data/lib/python-lottie/requirements.txt
-      numpy
-      pillow
-      cairosvg
-      fonttools
-      grapheme
-      opencv4
-      pyqt5
-      qscintilla
-      # Not sure if needed, but appears in some files
-      pyyaml
-      requests
-      pybind11
-    ]
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glaxnimate";
-  version = "0.5.4";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "graphics";
-    repo = "glaxnimate";
-    tag = finalAttrs.version;
-    hash = "sha256-8oHJCQdP2xxSSDM0MDkSrG89WgCtMKm1AKlddnq3gig=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Backport fix for newer ffmpeg
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/graphics/glaxnimate/-/commit/4fb2b67a0f0ce2fbffb6fe9f87c3bf7914c8a602.patch";
-      hash = "sha256-QjCnscGa7n+zwrImA4mbQiTQb9jmDGm8Y/7TK8jZXvM=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    zlib
-    potrace
-    # Upstream asks for libav dependency, which is fulfilled by ffmpeg
-    ffmpeg
-    libarchive
-    qtbase
-    qttools
-    qtsvg
-    qtimageformats
-    python3WithLibs
-  ];
-
-  # Translation needs to be separately compiled
-  # https://gitlab.com/mattbas/glaxnimate/-/issues/648
-  buildFlags = [ "translations" ];
-
-  qtWrapperArgs = [ ''--prefix PATH : ${python3WithLibs}/bin'' ];
-
-  passthru.tests.version = lib.optionalAttrs stdenv.hostPlatform.isLinux (
-    testers.testVersion {
-      package = glaxnimate;
-      command = "${xvfb-run}/bin/xvfb-run glaxnimate --version";
-    }
-  );
-
-  meta = {
-    homepage = "https://gitlab.com/mattbas/glaxnimate";
-    description = "Simple vector animation program";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ tobiasBora ];
-    mainProgram = "glaxnimate";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5cbd55605913..de6b4f44fe70 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1039,6 +1039,7 @@ mapAliases {
   givaro_3 = throw "'givaro_3' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   givaro_3_7 = throw "'givaro_3_7' has been removed as it is end-of-life. Consider using the up-to-date 'givaro' instead"; # Added 2025-05-07
   gkraken = throw "'gkraken' has been deprecated by upstream. Consider using the replacement 'coolercontrol' instead."; # Added 2024-11-22
+  glaxnimate = kdePackages.glaxnimate; # Added 2025-09-17
   glew-egl = lib.warnOnInstantiate "'glew-egl' is now provided by 'glew' directly" glew; # Added 2024-08-11
   glfw-wayland = glfw; # Added 2024-04-19
   glfw-wayland-minecraft = glfw3-minecraft; # Added 2024-05-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdfb419f5279..b21887455437 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1695,8 +1695,6 @@ with pkgs;
 
   glances = python3Packages.callPackage ../applications/system/glances { };
 
-  glaxnimate = libsForQt5.callPackage ../applications/video/glaxnimate { };
-
   go2tv-lite = go2tv.override { withGui = false; };
 
   guglielmo = libsForQt5.callPackage ../applications/radio/guglielmo { };
