From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fifengine: init at 0.4.3
Date: Mon, 28 Sep 2026 12:54:56 +0000
Message-ID: <567865.patch.084bbe59054d@nixpkgs.nixlore.dev>
In-Reply-To: <567865@nixpkgs.nixlore.dev>
References: <567865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567865/commits/084bbe59054da2b466d764c11c9b01551b2471b2
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/fifengine/default.nix      | 131 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 133 insertions(+)
 create mode 100644 pkgs/development/python-modules/fifengine/default.nix

diff --git a/pkgs/development/python-modules/fifengine/default.nix b/pkgs/development/python-modules/fifengine/default.nix
new file mode 100644
index 000000000000..d8e34d97a2fe
--- /dev/null
+++ b/pkgs/development/python-modules/fifengine/default.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  toPythonModule,
+  python,
+  pythonImportsCheckHook,
+  cmake,
+  swig,
+  boost,
+  fifechan,
+  freealut,
+  glew,
+  libGL,
+  libogg,
+  libpng,
+  libvorbis,
+  libxcursor,
+  openal,
+  SDL2,
+  SDL2_image,
+  SDL2_ttf,
+  tinyxml,
+  zlib,
+}:
+
+let
+  # Debian maintains the only patch set for the 0.4.x line, pinned to the
+  # commit behind the fife 0.4.3-1 upload.
+  debianPatch =
+    { name, hash }:
+    fetchpatch {
+      inherit name hash;
+      url = "https://salsa.debian.org/games-team/fife/-/raw/913e09dd8ec30530fb08e1a3e12c885d228cb3fd/debian/patches/${name}";
+    };
+in
+toPythonModule (
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "fifengine";
+    # Snapshot release preserving the 0.4.x line; master is being rewritten
+    # towards 0.5.0 and is not a drop-in successor.
+    version = "0.4.3";
+
+    src = fetchFromGitHub {
+      owner = "fifengine";
+      repo = "fifengine";
+      tag = finalAttrs.version;
+      hash = "sha256-DQv4SZo3SqlkpY8K0w/AiJk9WXEeb2ubKGQHynX4M+k=";
+    };
+
+    patches = [
+      # Drop the python-future dependency.
+      (debianPatch {
+        name = "remove_future.patch";
+        hash = "sha256-XpvUxkFC2joaC3Or8Yq+nQjJWwXcQ4DpPYEDJjffIW0=";
+      })
+      # boost::filesystem::extension() was removed in Boost 1.85.
+      (debianPatch {
+        name = "Fix-build-against-boost-1.85.patch";
+        hash = "sha256-BxqT8Kmy+syncMOxVkirquKv+RtKTTSLqOuWM4EShUE=";
+      })
+      # SWIG 4 stopped generating classes for C++ typedefs; re-add
+      # fife.ModelCoordinate and friends, which consumers use.
+      (debianPatch {
+        name = "swig-typedef.patch";
+        hash = "sha256-DbY3Z1oNkLIBj0riJsVE0rZF6uI5idpEGGoFAdD0epU=";
+      })
+      # Let external CXXFLAGS override the hardcoded -O2.
+      (debianPatch {
+        name = "buildflags_order.patch";
+        hash = "sha256-EAa76VHZG7p5KHuYAphmSE3ZOcMfp0rcinNhXqt/EtU=";
+      })
+      # Boost.System was removed in 1.89.
+      (debianPatch {
+        name = "boost-1.89.patch";
+        hash = "sha256-+ak0dxthhPzQjtqaxNhqZAqh4MuPbkSN30K7DGMOOK4=";
+      })
+      # Corrects the version, and lowers cmake_minimum_required so that
+      # swig_add_library() keeps creating the `_fife` target the install
+      # rules reference (pre-CMP0078 behaviour).
+      (debianPatch {
+        name = "cmake_fix.patch";
+        hash = "sha256-ekz8evV36TulJ1MH55RtuQVVwqcIKl8jZ91O/V2Fw1s=";
+      })
+    ];
+
+    nativeBuildInputs = [
+      cmake
+      swig
+      python
+      pythonImportsCheckHook
+    ];
+
+    buildInputs = [
+      boost
+      fifechan
+      freealut
+      glew
+      libGL
+      libogg
+      libpng
+      libvorbis
+      libxcursor
+      openal
+      python
+      SDL2
+      SDL2_image
+      SDL2_ttf
+      tinyxml
+      zlib
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeFeature "PYTHON_EXECUTABLE" "${python.interpreter}")
+      (lib.cmakeFeature "PYTHON_SITE_PACKAGES" "${placeholder "out"}/${python.sitePackages}")
+      (lib.cmakeFeature "OPENALSOFT_INCLUDE_DIR" "${openal}/include")
+      "-Wno-dev"
+    ];
+
+    pythonImportsCheck = [ "fife.fife" ];
+
+    meta = {
+      description = "Multi-platform isometric game engine with Python bindings";
+      homepage = "https://www.fifengine.net/";
+      license = lib.licenses.lgpl21Plus;
+      maintainers = with lib.maintainers; [ FlorianFranzen ];
+      platforms = lib.platforms.linux;
+    };
+  })
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 090abeec5b9d..39ef55fd814a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6075,6 +6075,8 @@ self: super: with self; {
 
   fields = callPackage ../development/python-modules/fields { };
 
+  fifengine = callPackage ../development/python-modules/fifengine { };
+
   file-read-backwards = callPackage ../development/python-modules/file-read-backwards { };
 
   filebrowser-safe = callPackage ../development/python-modules/filebrowser-safe { };
