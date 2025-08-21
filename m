From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] bullet-roboschool: move to by-name
Date: Thu, 21 Aug 2025 08:34:04 +0000
Message-ID: <435514.patch.65d1858dcfcb@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/65d1858dcfcba857f6dfbf06feaebfe8d303656b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bu/bullet-roboschool/gwen-narrowing.patch | 22 +++++++
 pkgs/by-name/bu/bullet-roboschool/package.nix | 58 +++++++++++++++++++
 .../libraries/bullet/gwen-narrowing.patch     | 22 -------
 .../libraries/bullet/roboschool-fork.nix      | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 80 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/bu/bullet-roboschool/gwen-narrowing.patch
 create mode 100644 pkgs/by-name/bu/bullet-roboschool/package.nix
 delete mode 100644 pkgs/development/libraries/bullet/gwen-narrowing.patch
 delete mode 100644 pkgs/development/libraries/bullet/roboschool-fork.nix

diff --git a/pkgs/by-name/bu/bullet-roboschool/gwen-narrowing.patch b/pkgs/by-name/bu/bullet-roboschool/gwen-narrowing.patch
new file mode 100644
index 000000000000..c6c06325dae0
--- /dev/null
+++ b/pkgs/by-name/bu/bullet-roboschool/gwen-narrowing.patch
@@ -0,0 +1,22 @@
+commit a5d3497577c78b03c05c69d17df972fa9fb54f53
+Author: Linus Heckemann <git@sphalerite.org>
+Date:   Fri Jan 5 23:57:09 2018 +0100
+
+    Add -Wno-narrowing to GWEN's CMakeLists
+    
+    This avoids the compilation issue that occurs on aarch64 with gcc6.
+    (nixpkgs-specific patch)
+
+diff --git a/examples/ThirdPartyLibs/Gwen/CMakeLists.txt b/examples/ThirdPartyLibs/Gwen/CMakeLists.txt
+index 82fa0ffba..26c4bbd37 100644
+--- a/examples/ThirdPartyLibs/Gwen/CMakeLists.txt
++++ b/examples/ThirdPartyLibs/Gwen/CMakeLists.txt
+@@ -15,7 +15,7 @@ IF(NOT WIN32 AND NOT APPLE)
+         ADD_DEFINITIONS("-DDYNAMIC_LOAD_X11_FUNCTIONS=1")
+ ENDIF()
+ 
+-ADD_DEFINITIONS( -DGLEW_STATIC -DGWEN_COMPILE_STATIC -D_HAS_EXCEPTIONS=0 -D_STATIC_CPPLIB )
++ADD_DEFINITIONS( -DGLEW_STATIC -DGWEN_COMPILE_STATIC -D_HAS_EXCEPTIONS=0 -D_STATIC_CPPLIB -Wno-narrowing )
+ 
+ FILE(GLOB gwen_SRCS "*.cpp" "Controls/*.cpp" "Controls/Dialog/*.cpp" "Controls/Dialogs/*.cpp" "Controls/Layout/*.cpp" "Controls/Property/*.cpp" "Input/*.cpp" "Platforms/*.cpp" "Renderers/*.cpp" "Skins/*.cpp")
+ FILE(GLOB gwen_HDRS "*.h" "Controls/*.h" "Controls/Dialog/*.h" "Controls/Dialogs/*.h" "Controls/Layout/*.h" "Controls/Property/*.h" "Input/*.h" "Platforms/*.h" "Renderers/*.h" "Skins/*.h")
diff --git a/pkgs/by-name/bu/bullet-roboschool/package.nix b/pkgs/by-name/bu/bullet-roboschool/package.nix
new file mode 100644
index 000000000000..80492e9f54ac
--- /dev/null
+++ b/pkgs/by-name/bu/bullet-roboschool/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libGLU,
+  libGL,
+  libglut,
+}:
+
+stdenv.mkDerivation {
+  pname = "bullet";
+  version = "2019-03-27";
+
+  src = fetchFromGitHub {
+    owner = "olegklimov";
+    repo = "bullet3";
+    # roboschool needs the HEAD of a specific branch of this fork, see
+    # https://github.com/openai/roboschool/issues/126#issuecomment-421643980
+    # https://github.com/openai/roboschool/pull/62
+    # https://github.com/openai/roboschool/issues/124
+    rev = "3687507ddc04a15de2c5db1e349ada3f2b34b3d6";
+    sha256 = "1wd7vj9136dl7lfb8ll0rc2fdl723y3ls9ipp7657yfl2xrqhvkb";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    libGLU
+    libGL
+    libglut
+  ];
+
+  patches = [ ./gwen-narrowing.patch ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DBUILD_CPU_DEMOS=OFF"
+    "-DINSTALL_EXTRA_LIBS=ON"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DBUILD_BULLET2_DEMOS=OFF"
+    "-DBUILD_UNIT_TESTS=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Professional free 3D Game Multiphysics Library";
+    longDescription = ''
+      Bullet 3D Game Multiphysics Library provides state of the art collision
+      detection, soft body and rigid body dynamics.
+    '';
+    homepage = "http://bulletphysics.org";
+    license = licenses.zlib;
+    platforms = platforms.unix;
+    # /tmp/nix-build-bullet-2019-03-27.drv-0/source/src/Bullet3Common/b3Vector3.h:297:7: error: argument value 10880 is outside the valid range [0, 255] [-Wargument-outside-range]
+    #                 y = b3_splat_ps(y, 0x80);
+    broken = (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  };
+}
diff --git a/pkgs/development/libraries/bullet/gwen-narrowing.patch b/pkgs/development/libraries/bullet/gwen-narrowing.patch
deleted file mode 100644
index c6c06325dae0..000000000000
--- a/pkgs/development/libraries/bullet/gwen-narrowing.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-commit a5d3497577c78b03c05c69d17df972fa9fb54f53
-Author: Linus Heckemann <git@sphalerite.org>
-Date:   Fri Jan 5 23:57:09 2018 +0100
-
-    Add -Wno-narrowing to GWEN's CMakeLists
-    
-    This avoids the compilation issue that occurs on aarch64 with gcc6.
-    (nixpkgs-specific patch)
-
-diff --git a/examples/ThirdPartyLibs/Gwen/CMakeLists.txt b/examples/ThirdPartyLibs/Gwen/CMakeLists.txt
-index 82fa0ffba..26c4bbd37 100644
---- a/examples/ThirdPartyLibs/Gwen/CMakeLists.txt
-+++ b/examples/ThirdPartyLibs/Gwen/CMakeLists.txt
-@@ -15,7 +15,7 @@ IF(NOT WIN32 AND NOT APPLE)
-         ADD_DEFINITIONS("-DDYNAMIC_LOAD_X11_FUNCTIONS=1")
- ENDIF()
- 
--ADD_DEFINITIONS( -DGLEW_STATIC -DGWEN_COMPILE_STATIC -D_HAS_EXCEPTIONS=0 -D_STATIC_CPPLIB )
-+ADD_DEFINITIONS( -DGLEW_STATIC -DGWEN_COMPILE_STATIC -D_HAS_EXCEPTIONS=0 -D_STATIC_CPPLIB -Wno-narrowing )
- 
- FILE(GLOB gwen_SRCS "*.cpp" "Controls/*.cpp" "Controls/Dialog/*.cpp" "Controls/Dialogs/*.cpp" "Controls/Layout/*.cpp" "Controls/Property/*.cpp" "Input/*.cpp" "Platforms/*.cpp" "Renderers/*.cpp" "Skins/*.cpp")
- FILE(GLOB gwen_HDRS "*.h" "Controls/*.h" "Controls/Dialog/*.h" "Controls/Dialogs/*.h" "Controls/Layout/*.h" "Controls/Property/*.h" "Input/*.h" "Platforms/*.h" "Renderers/*.h" "Skins/*.h")
diff --git a/pkgs/development/libraries/bullet/roboschool-fork.nix b/pkgs/development/libraries/bullet/roboschool-fork.nix
deleted file mode 100644
index 80492e9f54ac..000000000000
--- a/pkgs/development/libraries/bullet/roboschool-fork.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libGLU,
-  libGL,
-  libglut,
-}:
-
-stdenv.mkDerivation {
-  pname = "bullet";
-  version = "2019-03-27";
-
-  src = fetchFromGitHub {
-    owner = "olegklimov";
-    repo = "bullet3";
-    # roboschool needs the HEAD of a specific branch of this fork, see
-    # https://github.com/openai/roboschool/issues/126#issuecomment-421643980
-    # https://github.com/openai/roboschool/pull/62
-    # https://github.com/openai/roboschool/issues/124
-    rev = "3687507ddc04a15de2c5db1e349ada3f2b34b3d6";
-    sha256 = "1wd7vj9136dl7lfb8ll0rc2fdl723y3ls9ipp7657yfl2xrqhvkb";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    libGLU
-    libGL
-    libglut
-  ];
-
-  patches = [ ./gwen-narrowing.patch ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DBUILD_CPU_DEMOS=OFF"
-    "-DINSTALL_EXTRA_LIBS=ON"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DBUILD_BULLET2_DEMOS=OFF"
-    "-DBUILD_UNIT_TESTS=OFF"
-  ];
-
-  meta = with lib; {
-    description = "Professional free 3D Game Multiphysics Library";
-    longDescription = ''
-      Bullet 3D Game Multiphysics Library provides state of the art collision
-      detection, soft body and rigid body dynamics.
-    '';
-    homepage = "http://bulletphysics.org";
-    license = licenses.zlib;
-    platforms = platforms.unix;
-    # /tmp/nix-build-bullet-2019-03-27.drv-0/source/src/Bullet3Common/b3Vector3.h:297:7: error: argument value 10880 is outside the valid range [0, 255] [-Wargument-outside-range]
-    #                 y = b3_splat_ps(y, 0x80);
-    broken = (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98ed236eb204..f5d97833101c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15877,8 +15877,6 @@ with pkgs;
 
   bullet = callPackage ../development/libraries/bullet { };
 
-  bullet-roboschool = callPackage ../development/libraries/bullet/roboschool-fork.nix { };
-
   dart = callPackage ../development/compilers/dart { };
 
   pub2nix = recurseIntoAttrs (callPackage ../build-support/dart/pub2nix { });
