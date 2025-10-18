From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] in-formant: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:43 +0000
Message-ID: <453254.patch.3b3498f9c972@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/3b3498f9c9721609a1d29ed0bd7fbe86c17ea796
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ored-dependencies-we-have-in-nixpkgs.patch | 47 -----------
 .../applications/audio/in-formant/default.nix | 77 -------------------
 ...ored-dependencies-we-have-in-nixpkgs.patch | 47 +++++++++++
 pkgs/by-name/in/in-formant/package.nix        | 75 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 122 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/applications/audio/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
 delete mode 100644 pkgs/applications/audio/in-formant/default.nix
 create mode 100644 pkgs/by-name/in/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
 create mode 100644 pkgs/by-name/in/in-formant/package.nix

diff --git a/pkgs/applications/audio/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch b/pkgs/applications/audio/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
deleted file mode 100644
index b45b3218f358..000000000000
--- a/pkgs/applications/audio/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From 42eda1afc1cfb0506b02baae894fb32f7e21755d Mon Sep 17 00:00:00 2001
-From: ckie <git-525ff67@ckie.dev>
-Date: Fri, 10 Mar 2023 04:39:38 +0200
-Subject: [PATCH] Avoid using vendored dependencies we have in nixpkgs
-
----
- CMakeLists.txt | 12 ++++--------
- 1 file changed, 4 insertions(+), 8 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 136e7b0..5416da1 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -246,8 +246,6 @@ qt6_add_resources(RESOURCES_OBJ resources/qml.qrc)
- qt6_add_big_resources(RESOURCES_OBJ resources/other.qrc)
- set_property(SOURCE "${RESOURCES_OBJ}" PROPERTY SKIP_AUTOMOC ON)
- 
--set(ARMADILLO_INCLUDE_DIR external/armadillo/include)
--set(TOMLPP_INCLUDE_DIR external/tomlplusplus/include)
- 
- ### SEARCH AUDIO MODULES 
- 
-@@ -334,17 +332,15 @@ target_include_directories(in-formant SYSTEM PRIVATE ${ARMADILLO_INCLUDE_DIR} ${
- target_link_libraries(in-formant PRIVATE Eigen3::Eigen ${FFTW_LIBRARIES} Qt6::Charts Qt6::Quick Qt6::QuickControls2 Qt6::QuickTemplates2 Qt6::Qml Qt6::Widgets Qt6::OpenGL Qt6::Gui Qt6::Core)
- target_link_directories(in-formant PRIVATE ${FFTW_LIBRARY_DIRS})
- 
--set(BUILD_SHARED_LIBS TRUE)
--add_subdirectory(external/freetype EXCLUDE_FROM_ALL)
-+find_package(Freetype)
- target_link_libraries(in-formant PRIVATE freetype)
--set(BUILD_SHARED_LIBS)
- 
- add_subdirectory(external/rpmalloc EXCLUDE_FROM_ALL)
- target_link_libraries(in-formant PRIVATE rpcxx_only)
- 
--add_subdirectory(external/libsamplerate)
--target_link_libraries(in-formant PRIVATE lsr)
--target_include_directories(in-formant PRIVATE external/libsamplerate/src)
-+
-+find_library(LIBSAMPLERATE_LIBRARY NAMES samplerate libsamplerate-0 samplerate-0)
-+target_link_libraries(in-formant PRIVATE ${LIBSAMPLERATE_LIBRARY})
- 
- target_compile_definitions(in-formant PRIVATE
-     -DINFORMANT_VERSION=${CUR_VERSION} -DARMA_DONT_USE_WRAPPER
--- 
-2.39.0
-
diff --git a/pkgs/applications/audio/in-formant/default.nix b/pkgs/applications/audio/in-formant/default.nix
deleted file mode 100644
index e6eabd58225a..000000000000
--- a/pkgs/applications/audio/in-formant/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  cmake,
-  lib,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  qtbase,
-  qtcharts,
-  fftw,
-  libtorch-bin,
-  portaudio,
-  eigen,
-  xorg,
-  pkg-config,
-  autoPatchelfHook,
-  soxr,
-  libsamplerate,
-  armadillo,
-  tomlplusplus,
-}:
-
-stdenv.mkDerivation {
-  pname = "in-formant";
-  version = "unstable-2022-09-15";
-
-  src = fetchFromGitHub {
-    owner = "in-formant";
-    repo = "in-formant";
-    rev = "e0606feecff70f0fd4226ff8f116e46817dd7462";
-    hash = "sha256-/4eKny9M2e8Lb9LOiKBj9QLE00CAaD+2ZAwn48lnvKQ=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Ignore the freetype sources bundled as a submodule:
-    # /nix/store/…-harfbuzz-7.0.0/lib/libharfbuzz.so.0: undefined reference to `FT_Get_Transform'
-    ./0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtcharts
-    fftw
-    libtorch-bin
-    portaudio
-    eigen
-    xorg.libxcb
-    soxr
-    libsamplerate
-    armadillo
-    tomlplusplus
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp in-formant $out/bin
-    install -Dm444 $src/dist-res/in-formant.desktop -t $out/share/applications
-    install -Dm444 $src/dist-res/in-formant.png -t $out/share/icons/hicolor/512x512/apps
-  '';
-
-  meta = with lib; {
-    description = "Real-time pitch and formant tracking software";
-    mainProgram = "in-formant";
-    homepage = "https://github.com/in-formant/in-formant";
-    license = licenses.asl20;
-    # currently broken on i686-linux and aarch64-linux due to other nixpkgs dependencies
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/in/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch b/pkgs/by-name/in/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
new file mode 100644
index 000000000000..b45b3218f358
--- /dev/null
+++ b/pkgs/by-name/in/in-formant/0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
@@ -0,0 +1,47 @@
+From 42eda1afc1cfb0506b02baae894fb32f7e21755d Mon Sep 17 00:00:00 2001
+From: ckie <git-525ff67@ckie.dev>
+Date: Fri, 10 Mar 2023 04:39:38 +0200
+Subject: [PATCH] Avoid using vendored dependencies we have in nixpkgs
+
+---
+ CMakeLists.txt | 12 ++++--------
+ 1 file changed, 4 insertions(+), 8 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 136e7b0..5416da1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -246,8 +246,6 @@ qt6_add_resources(RESOURCES_OBJ resources/qml.qrc)
+ qt6_add_big_resources(RESOURCES_OBJ resources/other.qrc)
+ set_property(SOURCE "${RESOURCES_OBJ}" PROPERTY SKIP_AUTOMOC ON)
+ 
+-set(ARMADILLO_INCLUDE_DIR external/armadillo/include)
+-set(TOMLPP_INCLUDE_DIR external/tomlplusplus/include)
+ 
+ ### SEARCH AUDIO MODULES 
+ 
+@@ -334,17 +332,15 @@ target_include_directories(in-formant SYSTEM PRIVATE ${ARMADILLO_INCLUDE_DIR} ${
+ target_link_libraries(in-formant PRIVATE Eigen3::Eigen ${FFTW_LIBRARIES} Qt6::Charts Qt6::Quick Qt6::QuickControls2 Qt6::QuickTemplates2 Qt6::Qml Qt6::Widgets Qt6::OpenGL Qt6::Gui Qt6::Core)
+ target_link_directories(in-formant PRIVATE ${FFTW_LIBRARY_DIRS})
+ 
+-set(BUILD_SHARED_LIBS TRUE)
+-add_subdirectory(external/freetype EXCLUDE_FROM_ALL)
++find_package(Freetype)
+ target_link_libraries(in-formant PRIVATE freetype)
+-set(BUILD_SHARED_LIBS)
+ 
+ add_subdirectory(external/rpmalloc EXCLUDE_FROM_ALL)
+ target_link_libraries(in-formant PRIVATE rpcxx_only)
+ 
+-add_subdirectory(external/libsamplerate)
+-target_link_libraries(in-formant PRIVATE lsr)
+-target_include_directories(in-formant PRIVATE external/libsamplerate/src)
++
++find_library(LIBSAMPLERATE_LIBRARY NAMES samplerate libsamplerate-0 samplerate-0)
++target_link_libraries(in-formant PRIVATE ${LIBSAMPLERATE_LIBRARY})
+ 
+ target_compile_definitions(in-formant PRIVATE
+     -DINFORMANT_VERSION=${CUR_VERSION} -DARMA_DONT_USE_WRAPPER
+-- 
+2.39.0
+
diff --git a/pkgs/by-name/in/in-formant/package.nix b/pkgs/by-name/in/in-formant/package.nix
new file mode 100644
index 000000000000..df102858fa98
--- /dev/null
+++ b/pkgs/by-name/in/in-formant/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  cmake,
+  lib,
+  fetchFromGitHub,
+  fftw,
+  libtorch-bin,
+  portaudio,
+  eigen,
+  pkg-config,
+  autoPatchelfHook,
+  soxr,
+  libsamplerate,
+  armadillo,
+  tomlplusplus,
+  libxcb,
+  kdePackages,
+}:
+
+stdenv.mkDerivation {
+  pname = "in-formant";
+  version = "unstable-2022-09-15";
+
+  src = fetchFromGitHub {
+    owner = "in-formant";
+    repo = "in-formant";
+    rev = "e0606feecff70f0fd4226ff8f116e46817dd7462";
+    hash = "sha256-/4eKny9M2e8Lb9LOiKBj9QLE00CAaD+2ZAwn48lnvKQ=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Ignore the freetype sources bundled as a submodule:
+    # /nix/store/…-harfbuzz-7.0.0/lib/libharfbuzz.so.0: undefined reference to `FT_Get_Transform'
+    ./0001-Avoid-using-vendored-dependencies-we-have-in-nixpkgs.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.wrapQtAppsHook
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtcharts
+    fftw
+    libtorch-bin
+    portaudio
+    eigen
+    libxcb
+    soxr
+    libsamplerate
+    armadillo
+    tomlplusplus
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp in-formant $out/bin
+    install -Dm444 $src/dist-res/in-formant.desktop -t $out/share/applications
+    install -Dm444 $src/dist-res/in-formant.png -t $out/share/icons/hicolor/512x512/apps
+  '';
+
+  meta = {
+    description = "Real-time pitch and formant tracking software";
+    mainProgram = "in-formant";
+    homepage = "https://github.com/in-formant/in-formant";
+    license = lib.licenses.asl20;
+    # currently broken on i686-linux and aarch64-linux due to other nixpkgs dependencies
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 024aa65180de..90c530ac7a5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3103,8 +3103,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  in-formant = qt6Packages.callPackage ../applications/audio/in-formant { };
-
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
   indexed-bzip2 = with python3Packages; toPythonApplication indexed-bzip2;
