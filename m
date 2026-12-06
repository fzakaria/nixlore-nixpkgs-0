From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_088/100]_hobbits:_0.55.0_=E2=86=92_0.56.0?=
Date: Sun, 06 Dec 2026 17:29:37 +0000
Message-ID: <598381.patch.f1d18390ec00@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/f1d18390ec00a6ba42d15e1ce5885fcedd8c84cf
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ho/hobbits/cmake-no-fetchcontent.patch    | 14 ++++++
 pkgs/by-name/ho/hobbits/package.nix           | 46 +++++++++++++------
 2 files changed, 45 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/ho/hobbits/cmake-no-fetchcontent.patch

diff --git a/pkgs/by-name/ho/hobbits/cmake-no-fetchcontent.patch b/pkgs/by-name/ho/hobbits/cmake-no-fetchcontent.patch
new file mode 100644
index 000000000000..b25fa5c59091
--- /dev/null
+++ b/pkgs/by-name/ho/hobbits/cmake-no-fetchcontent.patch
@@ -0,0 +1,14 @@
+diff --git i/external/CMakeLists.txt w/external/CMakeLists.txt
+index 7f34458..3ab9931 100644
+--- i/external/CMakeLists.txt
++++ w/external/CMakeLists.txt
+@@ -1,8 +1,4 @@
+-include(FetchContent)
+-FetchContent_Declare(pocketfft
+-    URL https://codeload.github.com/mreineck/pocketfft/tar.gz/4d865cba24359b05b37da4e75aee24498c3b78e7
+-    URL_HASH SHA256=db236e44b1020dd0b415e5040ce10d8be604fefb7ce83ec0b32bc0f78975aa2f)
+-FetchContent_MakeAvailable(pocketfft)
++set(pocketfft_SOURCE_DIR ${CMAKE_SOURCE_DIR}/external/pocketfft)
+ add_library(hobbits-pocketfft INTERFACE)
+ add_library(PocketFFT::PocketFFT ALIAS hobbits-pocketfft)
+ target_include_directories(hobbits-pocketfft SYSTEM INTERFACE "${pocketfft_SOURCE_DIR}")
diff --git a/pkgs/by-name/ho/hobbits/package.nix b/pkgs/by-name/ho/hobbits/package.nix
index 8981bbcf3592..776005c8df19 100644
--- a/pkgs/by-name/ho/hobbits/package.nix
+++ b/pkgs/by-name/ho/hobbits/package.nix
@@ -3,52 +3,68 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  pkg-config,
-  pffft,
   libpcap,
   libusb1,
   python3,
-  qt5,
+  qt6,
+  wrapGAppsHook3,
 }:
 
+let
+  pocketfft = fetchFromGitHub {
+    owner = "mreineck";
+    repo = "pocketfft";
+    rev = "4d865cba24359b05b37da4e75aee24498c3b78e7";
+    hash = "sha256-CH+LtMNtL7cak9S16aU94YwBFa5LCbw4fHtL/LQhnfY=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hobbits";
-  version = "0.55.0";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "Mahlet-Inc";
     repo = "hobbits";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W6QBLj+GkmM88cOVSIc1PLiVXysjv74J7citFW6SRDM=";
+    hash = "sha256-uRZyHBDwSD70uM/9DqQgPTGaiYGHaCM9pfW0MHu46G4=";
   };
 
+  patches = [ ./cmake-no-fetchcontent.patch ];
+
   postPatch = ''
-    substituteInPlace src/hobbits-core/settingsdata.cpp \
-      --replace-warn "pythonHome = \"/usr\"" "pythonHome = \"${python3}\""
+    cp --recursive --no-preserve=mode ${pocketfft} external/pocketfft
     substituteInPlace cmake/gitversion.cmake \
-      --replace-warn "[Mystery Build]" "${finalAttrs.version}"
-    substituteInPlace CMakeLists.txt \
-      --replace-warn "SELF_CONTAINED_APP OR APPLE" "SELF_CONTAINED_APP"
+      --replace-fail "[Mystery Build]" "${finalAttrs.version}"
   '';
 
+  strictDeps = true;
+
   buildInputs = [
-    pffft
     libpcap
     libusb1
     python3
+    qt6.qtbase
   ];
 
   nativeBuildInputs = [
     cmake
-    pkg-config
-    qt5.wrapQtAppsHook
+    python3
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3 # Required for org.gtk.Settings.ColorChooser
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "USE_SYSTEM_PFFFT" true)
-    (lib.cmakeFeature "PFFFT_INCLUDE_DIRS" "${pffft}/include/pffft")
+    (lib.cmakeBool "HOBBITS_SUPERBUILD" false)
+    (lib.cmakeBool "SELF_CONTAINED_APP" false)
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
