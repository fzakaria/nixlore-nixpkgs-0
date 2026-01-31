From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] organicmaps: move to by-name
Date: Sat, 31 Jan 2026 21:26:37 +0000
Message-ID: <485734.patch.f853e3da8d15@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/f853e3da8d15e0f797ada03227c5a153986a87b0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/organicmaps/default.nix | 113 ------------------
 pkgs/by-name/or/organicmaps/package.nix       | 109 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 109 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/misc/organicmaps/default.nix
 create mode 100644 pkgs/by-name/or/organicmaps/package.nix

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
deleted file mode 100644
index 04034000c17f..000000000000
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  pkg-config,
-  which,
-  python3,
-  rsync,
-  wrapQtAppsHook,
-  qtbase,
-  qtpositioning,
-  qtsvg,
-  qtwayland,
-  libGLU,
-  libGL,
-  zlib,
-  icu,
-  freetype,
-  pugixml,
-  libxrandr,
-  libxinerama,
-  libxcursor,
-  nix-update-script,
-}:
-
-let
-  world_feed_integration_tests_data = fetchFromGitHub {
-    owner = "organicmaps";
-    repo = "world_feed_integration_tests_data";
-    rev = "30ecb0b3fe694a582edfacc2a7425b6f01f9fec6";
-    hash = "sha256-1FF658OhKg8a5kKX/7TVmsxZ9amimn4lB6bX9i7pnI4=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "organicmaps";
-  version = "2026.01.26-11";
-
-  src = fetchFromGitHub {
-    owner = "organicmaps";
-    repo = "organicmaps";
-    tag = "${finalAttrs.version}-android";
-    hash = "sha256-EsVPzibUta0cmKA6bYLqCKKij5FWbwPHgMmIs2THpL0=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    # Disable certificate check. It's dependent on time
-    echo "exit 0" > tools/unix/check_cert.sh
-
-    # crude fix for https://github.com/organicmaps/organicmaps/issues/1862
-    echo "echo ${lib.replaceStrings [ "." "-" ] [ "" "" ] finalAttrs.version}" > tools/unix/version.sh
-
-    # TODO use system boost instead, see https://github.com/organicmaps/organicmaps/issues/5345
-    patchShebangs 3party/boost/tools/build/src/engine/build.sh
-
-    # Prefetch test data, or the build system will try to fetch it with git.
-    ln -s ${world_feed_integration_tests_data} data/test_data/world_feed_integration_tests_data
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    which
-    python3
-    rsync
-    wrapQtAppsHook
-  ];
-
-  # Most dependencies are vendored
-  buildInputs = [
-    qtbase
-    qtpositioning
-    qtsvg
-    qtwayland
-    libGLU
-    libGL
-    zlib
-    icu
-    freetype
-    pugixml
-    libxrandr
-    libxinerama
-    libxcursor
-  ];
-
-  # Yes, this is PRE configure. The configure phase uses cmake
-  preConfigure = ''
-    bash ./configure.sh
-  '';
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "-vr"
-        "(.*)-android"
-      ];
-    };
-  };
-
-  meta = {
-    # darwin: "invalid application of 'sizeof' to a function type"
-    broken = stdenv.hostPlatform.isDarwin;
-    homepage = "https://organicmaps.app/";
-    description = "Detailed Offline Maps for Travellers, Tourists, Hikers and Cyclists";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.all;
-    mainProgram = "OMaps";
-  };
-})
diff --git a/pkgs/by-name/or/organicmaps/package.nix b/pkgs/by-name/or/organicmaps/package.nix
new file mode 100644
index 000000000000..c797594b6fb2
--- /dev/null
+++ b/pkgs/by-name/or/organicmaps/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  which,
+  python3,
+  rsync,
+  qt6,
+  libGLU,
+  libGL,
+  zlib,
+  icu,
+  freetype,
+  pugixml,
+  libxrandr,
+  libxinerama,
+  libxcursor,
+  nix-update-script,
+}:
+
+let
+  world_feed_integration_tests_data = fetchFromGitHub {
+    owner = "organicmaps";
+    repo = "world_feed_integration_tests_data";
+    rev = "30ecb0b3fe694a582edfacc2a7425b6f01f9fec6";
+    hash = "sha256-1FF658OhKg8a5kKX/7TVmsxZ9amimn4lB6bX9i7pnI4=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "organicmaps";
+  version = "2026.01.26-11";
+
+  src = fetchFromGitHub {
+    owner = "organicmaps";
+    repo = "organicmaps";
+    tag = "${finalAttrs.version}-android";
+    hash = "sha256-EsVPzibUta0cmKA6bYLqCKKij5FWbwPHgMmIs2THpL0=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    # Disable certificate check. It's dependent on time
+    echo "exit 0" > tools/unix/check_cert.sh
+
+    # crude fix for https://github.com/organicmaps/organicmaps/issues/1862
+    echo "echo ${lib.replaceStrings [ "." "-" ] [ "" "" ] finalAttrs.version}" > tools/unix/version.sh
+
+    # TODO use system boost instead, see https://github.com/organicmaps/organicmaps/issues/5345
+    patchShebangs 3party/boost/tools/build/src/engine/build.sh
+
+    # Prefetch test data, or the build system will try to fetch it with git.
+    ln -s ${world_feed_integration_tests_data} data/test_data/world_feed_integration_tests_data
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    which
+    python3
+    rsync
+    qt6.wrapQtAppsHook
+  ];
+
+  # Most dependencies are vendored
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtpositioning
+    qt6.qtsvg
+    qt6.qtwayland
+    libGLU
+    libGL
+    zlib
+    icu
+    freetype
+    pugixml
+    libxrandr
+    libxinerama
+    libxcursor
+  ];
+
+  # Yes, this is PRE configure. The configure phase uses cmake
+  preConfigure = ''
+    bash ./configure.sh
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-vr"
+        "(.*)-android"
+      ];
+    };
+  };
+
+  meta = {
+    # darwin: "invalid application of 'sizeof' to a function type"
+    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://organicmaps.app/";
+    description = "Detailed Offline Maps for Travellers, Tourists, Hikers and Cyclists";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+    mainProgram = "OMaps";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61aaa93e7bbf..7e70df983dd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10683,8 +10683,6 @@ with pkgs;
 
   opentx = libsForQt5.callPackage ../applications/misc/opentx { };
 
-  organicmaps = qt6Packages.callPackage ../applications/misc/organicmaps { };
-
   openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
 
   orpie = callPackage ../applications/misc/orpie {
