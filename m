From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dexed: Vendor unmerged Darwin patch
Date: Sun, 17 May 2026 16:11:50 +0000
Message-ID: <521290.patch.73169d217bad@nixpkgs.nixlore.dev>
In-Reply-To: <521290@nixpkgs.nixlore.dev>
References: <521290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521290/commits/73169d217badd859ae3d6322e696d0969d3a9655
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dexed/dexed-fix-min-macos-version.patch   | 52 +++++++++++++++++++
 pkgs/by-name/de/dexed/package.nix             |  9 +---
 2 files changed, 54 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/de/dexed/dexed-fix-min-macos-version.patch

diff --git a/pkgs/by-name/de/dexed/dexed-fix-min-macos-version.patch b/pkgs/by-name/de/dexed/dexed-fix-min-macos-version.patch
new file mode 100644
index 000000000000..b8c6bac58382
--- /dev/null
+++ b/pkgs/by-name/de/dexed/dexed-fix-min-macos-version.patch
@@ -0,0 +1,52 @@
+From e41f1b8147bb6a5b7e9330a7ec6a598a1e74a524 Mon Sep 17 00:00:00 2001
+From: Linus Vettiger <linus4123@gmail.com>
+Date: Sat, 16 May 2026 19:09:40 +0200
+Subject: [PATCH] Bump minimum macOS version
+
+---
+ CMakeLists.txt                      | 2 +-
+ Dexed.jucer                         | 4 ++--
+ assets/installers/make_macos_pkg.sh | 2 +-
+ 3 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f81961f5..8cc09541 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -19,7 +19,7 @@ if (${CMAKE_SYSTEM_NAME} STREQUAL "iOS")
+ #    set(CMAKE_XCODE_ATTRIBUTE_CODE_SIGN_IDENTITY "iPhone Developer" CACHE STRING "" FORCE)
+ #    set(CMAKE_XCODE_ATTRIBUTE_DEVELOPMENT_TEAM "XXXXXXXXXX" CACHE STRING "" FORCE)
+ else()
+-    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.9" CACHE STRING "Minimum OS X deployment version" FORCE)
++    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.10" CACHE STRING "Minimum OS X deployment version" FORCE)
+ endif()
+ 
+ if (CMAKE_BUILD_TYPE STREQUAL "Release")
+diff --git a/Dexed.jucer b/Dexed.jucer
+index d01029ca..b747f805 100644
+--- a/Dexed.jucer
++++ b/Dexed.jucer
+@@ -180,8 +180,8 @@
+                        osxCompatibility="10.10 SDK" osxArchitecture="Native" enablePluginBinaryCopyStep="1"
+                        macOSDeploymentTarget="10.10"/>
+         <CONFIGURATION name="Release" isDebug="0" optimisation="3" targetName="Dexed"
+-                       osxSDK="10.10 SDK" osxCompatibility="10.9 SDK" enablePluginBinaryCopyStep="1"
+-                       macOSBaseSDK="10.10" macOSDeploymentTarget="10.9"/>
++                       osxSDK="10.10 SDK" osxCompatibility="10.10 SDK" enablePluginBinaryCopyStep="1"
++                       macOSBaseSDK="10.10" macOSDeploymentTarget="10.10"/>
+       </CONFIGURATIONS>
+       <MODULEPATHS>
+         <MODULEPATH id="juce_gui_extra" path="./assets/JUCE/modules"/>
+diff --git a/assets/installers/make_macos_pkg.sh b/assets/installers/make_macos_pkg.sh
+index 642d97c4..3103e698 100755
+--- a/assets/installers/make_macos_pkg.sh
++++ b/assets/installers/make_macos_pkg.sh
+@@ -128,7 +128,7 @@ fi
+ cat > $TMPDIR/distribution.xml << XMLEND
+ <?xml version="1.0" encoding="utf-8"?>
+ <installer-gui-script minSpecVersion="1">
+-    <os-version min="10.9"/>
++    <os-version min="10.10"/>
+     <title>${PRODUCT} ${VERSION}</title>
+     <license file="License.txt" />
+     <readme file="Readme.rtf" />
diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
index b354a7135ade..24f52e0b9e7c 100644
--- a/pkgs/by-name/de/dexed/package.nix
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -5,7 +5,6 @@
   gitUpdater,
   cmake,
   pkg-config,
-  fetchpatch,
   libx11,
   libxrandr,
   libxinerama,
@@ -29,12 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (fetchpatch {
-      name = "fix-min-macos-version";
-      # https://github.com/asb2m10/dexed/pull/523
-      url = "https://github.com/asb2m10/dexed/commit/e41f1b8147bb6a5b7e9330a7ec6a598a1e74a524.patch";
-      sha256 = "sha256-8ZrAirXUACk8BJUPfA/LQORCUOqjSTsKoS9HFyrkvV8=";
-    })
+    # Remove when https://github.com/asb2m10/dexed/pull/523 merged & in release
+    ./dexed-fix-min-macos-version.patch
   ];
 
   postPatch = ''
