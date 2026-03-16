From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: migrate to by-name
Date: Mon, 16 Mar 2026 22:00:27 +0000
Message-ID: <500530.patch.f9dde9e2fa2d@nixpkgs.nixlore.dev>
In-Reply-To: <500530@nixpkgs.nixlore.dev>
References: <500530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500530/commits/f9dde9e2fa2dff0bba2390626d2354496a20d77e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openloco/package.nix | 88 ++++++++++++++++++++++++++++
 pkgs/games/openloco/default.nix      | 88 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 88 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/op/openloco/package.nix
 delete mode 100644 pkgs/games/openloco/default.nix

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
new file mode 100644
index 000000000000..88776fb9ece5
--- /dev/null
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  sdl3,
+  cmake,
+  libpng,
+  libzip,
+  openal,
+  pkg-config,
+  yaml-cpp,
+  fmt_11,
+  libx11,
+}:
+let
+  sfl-src = fetchFromGitHub {
+    owner = "slavenf";
+    repo = "sfl-library";
+    tag = "2.2.0";
+    hash = "sha256-U1InclhSF3pte2AhKUVYBYOXZagksDMkUWgFn5ZB/tk=";
+  };
+
+  openloco-objects = fetchurl {
+    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.8/objects.zip";
+    sha256 = "sha256-ZYiR2UpGBAt79x39fwG7wd2mRwcSyz3AdIKTH+tQE8c=";
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "openloco";
+  version = "26.04";
+
+  src = fetchFromGitHub {
+    owner = "OpenLoco";
+    repo = "OpenLoco";
+    tag = "v${version}";
+    hash = "sha256-tOvqDJfF6iG05EatUdWGp4wv8UDXdDs1frQ9FMF5myU=";
+  };
+
+  postPatch = ''
+    # the upstream build process determines the version tag, branch
+    # and commit hash from git; since we are not using a git checkout,
+    # we patch it manually
+    sed -i '/#define OPENLOCO_NAME "OpenLoco"/a\
+    #define OPENLOCO_VERSION_TAG "${version}"\
+    #define OPENLOCO_BRANCH "master"\
+    #define OPENLOCO_COMMIT_SHA1_SHORT "b79ace0"'\
+      src/Version/include/OpenLoco/Version.hpp
+
+    # prefetch sfl header sources
+    grep -q 'GIT_TAG \+${sfl-src.tag}' thirdparty/CMakeLists.txt
+    sed -i 's#GIT_REPOSITORY \+https://github.com/slavenf/sfl-library#SOURCE_DIR ${sfl-src}#' thirdparty/CMakeLists.txt
+
+    # prefetch openloco-objects
+    sed -i 's#URL \+${openloco-objects.url}#URL ${openloco-objects}#' CMakeLists.txt
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=null-dereference";
+
+  cmakeFlags = [
+    "-DOPENLOCO_BUILD_TESTS=NO"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    sdl3
+    libpng
+    libzip
+    openal
+    yaml-cpp
+    fmt_11
+    libx11
+  ];
+
+  meta = {
+    description = "Open source re-implementation of Chris Sawyer's Locomotion";
+    homepage = "https://github.com/OpenLoco/OpenLoco";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ icewind1991 ];
+    mainProgram = "OpenLoco";
+  };
+}
diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
deleted file mode 100644
index 88776fb9ece5..000000000000
--- a/pkgs/games/openloco/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  sdl3,
-  cmake,
-  libpng,
-  libzip,
-  openal,
-  pkg-config,
-  yaml-cpp,
-  fmt_11,
-  libx11,
-}:
-let
-  sfl-src = fetchFromGitHub {
-    owner = "slavenf";
-    repo = "sfl-library";
-    tag = "2.2.0";
-    hash = "sha256-U1InclhSF3pte2AhKUVYBYOXZagksDMkUWgFn5ZB/tk=";
-  };
-
-  openloco-objects = fetchurl {
-    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.8/objects.zip";
-    sha256 = "sha256-ZYiR2UpGBAt79x39fwG7wd2mRwcSyz3AdIKTH+tQE8c=";
-  };
-
-in
-stdenv.mkDerivation rec {
-  pname = "openloco";
-  version = "26.04";
-
-  src = fetchFromGitHub {
-    owner = "OpenLoco";
-    repo = "OpenLoco";
-    tag = "v${version}";
-    hash = "sha256-tOvqDJfF6iG05EatUdWGp4wv8UDXdDs1frQ9FMF5myU=";
-  };
-
-  postPatch = ''
-    # the upstream build process determines the version tag, branch
-    # and commit hash from git; since we are not using a git checkout,
-    # we patch it manually
-    sed -i '/#define OPENLOCO_NAME "OpenLoco"/a\
-    #define OPENLOCO_VERSION_TAG "${version}"\
-    #define OPENLOCO_BRANCH "master"\
-    #define OPENLOCO_COMMIT_SHA1_SHORT "b79ace0"'\
-      src/Version/include/OpenLoco/Version.hpp
-
-    # prefetch sfl header sources
-    grep -q 'GIT_TAG \+${sfl-src.tag}' thirdparty/CMakeLists.txt
-    sed -i 's#GIT_REPOSITORY \+https://github.com/slavenf/sfl-library#SOURCE_DIR ${sfl-src}#' thirdparty/CMakeLists.txt
-
-    # prefetch openloco-objects
-    sed -i 's#URL \+${openloco-objects.url}#URL ${openloco-objects}#' CMakeLists.txt
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=null-dereference";
-
-  cmakeFlags = [
-    "-DOPENLOCO_BUILD_TESTS=NO"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    sdl3
-    libpng
-    libzip
-    openal
-    yaml-cpp
-    fmt_11
-    libx11
-  ];
-
-  meta = {
-    description = "Open source re-implementation of Chris Sawyer's Locomotion";
-    homepage = "https://github.com/OpenLoco/OpenLoco";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ icewind1991 ];
-    mainProgram = "OpenLoco";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6372c205ee79..38c083353ba4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10620,8 +10620,6 @@ with pkgs;
 
   run-npush = callPackage ../by-name/np/npush/run.nix { };
 
-  openloco = pkgsi686Linux.callPackage ../games/openloco { };
-
   openraPackages_2019 = import ../games/openra_2019 {
     inherit lib;
     pkgs = pkgs.__splicedPackages;
