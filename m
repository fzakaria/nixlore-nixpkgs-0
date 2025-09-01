From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comaps: 2025.08.13-8 -> 2025.08.31-15
Date: Mon, 01 Sep 2025 10:16:40 +0000
Message-ID: <439132.patch.0554d301bf33@nixpkgs.nixlore.dev>
In-Reply-To: <439132@nixpkgs.nixlore.dev>
References: <439132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439132/commits/0554d301bf33eb92a59e4552552d563b0b050dcf
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comaps/fix-editor-tests.patch | 16 ++++++++++++++++
 pkgs/by-name/co/comaps/package.nix            | 13 ++++++++-----
 2 files changed, 24 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/co/comaps/fix-editor-tests.patch

diff --git a/pkgs/by-name/co/comaps/fix-editor-tests.patch b/pkgs/by-name/co/comaps/fix-editor-tests.patch
new file mode 100644
index 000000000000..a7a1ca81ebd1
--- /dev/null
+++ b/pkgs/by-name/co/comaps/fix-editor-tests.patch
@@ -0,0 +1,16 @@
+diff --git a/libs/editor/CMakeLists.txt b/libs/editor/CMakeLists.txt
+index c96cf4c6..9fc2a210 100644
+--- a/libs/editor/CMakeLists.txt
++++ b/libs/editor/CMakeLists.txt
+@@ -35,6 +35,11 @@ set(SRC
+   yes_no_unknown.hpp
+ )
+
++if (NOT (SKIP_TOOLS AND SKIP_TESTS))
++  # Used in both tests and some tools.
++  add_subdirectory(editor_tests_support)
++endif()
++
+ omim_add_library(${PROJECT_NAME} ${SRC})
+
+ target_link_libraries(${PROJECT_NAME}
diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
index 73d71e7bd8ea..dd96be7b040b 100644
--- a/pkgs/by-name/co/comaps/package.nix
+++ b/pkgs/by-name/co/comaps/package.nix
@@ -15,34 +15,37 @@
   nix-update-script,
 }:
 let
-  mapRev = 250804;
+  mapRev = 250822;
 
   worldMap = fetchurl {
     url = "https://cdn-fi-1.comaps.app/maps/${toString mapRev}/World.mwm";
-    hash = "sha256-xYMH3y0Y6sSXYUTpy+A5YCyb+n5YChOXhyDvUFqXxZ0=";
+    hash = "sha256-OksUAix8yw0WQiJUwfMrjOCd/OwuRjdCOUjjGpnG2S8=";
   };
 
   worldCoasts = fetchurl {
     url = "https://cdn-fi-1.comaps.app/maps/${toString mapRev}/WorldCoasts.mwm";
-    hash = "sha256-2vc4kkNX9bRTqXYlALfwVwOlvr122kvUk7pUyM91vjc=";
+    hash = "sha256-1OvKZJ3T/YJu6t/qTYliIVkwsT8toBSqGHUpDEk9i2k=";
   };
 in
 organicmaps.overrideAttrs (oldAttrs: rec {
   pname = "comaps";
-  version = "2025.08.13-8";
+  version = "2025.08.31-15";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "comaps";
     repo = "comaps";
     tag = "v${version}";
-    hash = "sha256-kvE3H+siV/8v4WgsG1Ifd4gMMwGLqz28oXf1hB9gQ2Q=";
+    hash = "sha256-uRShcyMevNb/UE5+l8UabiGSr9TccVWp5xVoqI7+Oh8=";
     fetchSubmodules = true;
   };
 
   patches = [
     ./remove-lto.patch
     ./use-vendored-protobuf.patch
+
+    # Include missing editor_tests_support.
+    ./fix-editor-tests.patch
   ];
 
   postPatch = (oldAttrs.postPatch or "") + ''
