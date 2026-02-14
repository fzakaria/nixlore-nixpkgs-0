From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: migrate to by-name
Date: Sat, 14 Feb 2026 08:18:14 +0000
Message-ID: <490324.patch.f3ceed11e1e3@nixpkgs.nixlore.dev>
In-Reply-To: <490324@nixpkgs.nixlore.dev>
References: <490324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490324/commits/f3ceed11e1e3dad34b75691804c673890bd67a1a
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfive/package.nix           | 128 +++++++++++++++++
 .../development/libraries/libfive/default.nix | 129 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 128 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/by-name/li/libfive/package.nix
 delete mode 100644 pkgs/development/libraries/libfive/default.nix

diff --git a/pkgs/by-name/li/libfive/package.nix b/pkgs/by-name/li/libfive/package.nix
new file mode 100644
index 000000000000..871cb2389a56
--- /dev/null
+++ b/pkgs/by-name/li/libfive/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  cmake,
+  ninja,
+  pkg-config,
+  eigen_3_4_0,
+  zlib,
+  libpng,
+  boost,
+  guile,
+  python3,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "libfive";
+  version = "0-unstable-2025-11-12";
+
+  src = fetchFromGitHub {
+    owner = "libfive";
+    repo = "libfive";
+    rev = "c9e97343e0af998cd1696e85583eccba95532b96";
+    hash = "sha256-36ahkIkSpUU3NF7cM6JqV55b6J6/ApD3DxRVqBKciY4=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    cmake
+    ninja
+    pkg-config
+    python3.pkgs.pythonImportsCheckHook
+  ];
+  buildInputs = [
+    eigen_3_4_0
+    zlib
+    libpng
+    boost
+    guile
+    python3
+    libsForQt5.qtbase
+  ];
+
+  preConfigure = ''
+    substituteInPlace studio/src/guile/interpreter.cpp \
+      --replace '"libfive/bind/guile"' \
+                '"libfive/bind/guile:${placeholder "out"}/${guile.siteCcacheDir}"' \
+      --replace '(app_resource_dir + ":" + finder_build_dir).toLocal8Bit()' \
+                '"libfive/bind/guile:${placeholder "out"}/${guile.siteCcacheDir}"'
+
+    substituteInPlace libfive/bind/guile/CMakeLists.txt \
+      --replace "LIBFIVE_FRAMEWORK_DIR=$<TARGET_FILE_DIR:libfive>" \
+                "LIBFIVE_FRAMEWORK_DIR=$out/lib" \
+      --replace "LIBFIVE_STDLIB_DIR=$<TARGET_FILE_DIR:libfive-stdlib>" \
+                "LIBFIVE_STDLIB_DIR=$out/lib"
+
+    substituteInPlace libfive/bind/python/CMakeLists.txt \
+      --replace ' ''${PYTHON_SITE_PACKAGES_DIR}' \
+                " $out/${python3.sitePackages}" \
+
+    substituteInPlace libfive/bind/python/libfive/ffi.py \
+      --replace "os.path.join('libfive', folder)" \
+                "os.path.join('$out/${python3.sitePackages}/libfive', folder)" \
+
+    export XDG_CACHE_HOME=$(mktemp -d)/.cache
+  '';
+
+  cmakeFlags = [
+    "-DGUILE_CCACHE_DIR=${placeholder "out"}/${guile.siteCcacheDir}"
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=enum-constexpr-conversion";
+  };
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # No rules to install the mac app, so do it manually.
+      mkdir -p $out/Applications
+      cp -r studio/Studio.app $out/Applications/Studio.app
+
+      install_name_tool -add_rpath $out/lib $out/Applications/Studio.app/Contents/MacOS/Studio
+
+      makeWrapper $out/Applications/Studio.app/Contents/MacOS/Studio $out/bin/Studio
+    ''
+    + ''
+      # Link "Studio" binary to "libfive-studio" to be more obvious:
+      ln -s "$out/bin/Studio" "$out/bin/libfive-studio"
+
+      # Create links since libfive looks for the library in a specific path.
+      mkdir -p "$out/${python3.sitePackages}/libfive/src"
+      ln -s "$out"/lib/libfive.* "$out/${python3.sitePackages}/libfive/src/"
+      mkdir -p "$out/${python3.sitePackages}/libfive/stdlib"
+      ln -s "$out"/lib/libfive-stdlib.* "$out/${python3.sitePackages}/libfive/stdlib/"
+
+      # Create links so Studio can find the bindings.
+      mkdir -p "$out/libfive/bind"
+      ln -s "$out/${python3.sitePackages}" "$out/libfive/bind/python"
+    '';
+
+  pythonImportsCheck = [
+    "libfive"
+    "libfive.runner"
+    "libfive.shape"
+    "libfive.stdlib"
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    tagFormat = "";
+  };
+
+  meta = {
+    description = "Infrastructure for solid modeling with F-Reps in C, C++, and Guile";
+    homepage = "https://libfive.com/";
+    maintainers = with lib.maintainers; [
+      hodapp
+      kovirobi
+      wulfsta
+    ];
+    license = with lib.licenses; [
+      mpl20
+      gpl2Plus
+    ];
+    platforms = with lib.platforms; all;
+  };
+}
diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
deleted file mode 100644
index 6093bb8e1b5e..000000000000
--- a/pkgs/development/libraries/libfive/default.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  lib,
-  stdenv,
-  wrapQtAppsHook,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  cmake,
-  ninja,
-  pkg-config,
-  eigen_3_4_0,
-  zlib,
-  libpng,
-  boost,
-  guile,
-  python3,
-  qtbase,
-}:
-
-stdenv.mkDerivation {
-  pname = "libfive";
-  version = "0-unstable-2025-11-12";
-
-  src = fetchFromGitHub {
-    owner = "libfive";
-    repo = "libfive";
-    rev = "c9e97343e0af998cd1696e85583eccba95532b96";
-    hash = "sha256-36ahkIkSpUU3NF7cM6JqV55b6J6/ApD3DxRVqBKciY4=";
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    cmake
-    ninja
-    pkg-config
-    python3.pkgs.pythonImportsCheckHook
-  ];
-  buildInputs = [
-    eigen_3_4_0
-    zlib
-    libpng
-    boost
-    guile
-    python3
-    qtbase
-  ];
-
-  preConfigure = ''
-    substituteInPlace studio/src/guile/interpreter.cpp \
-      --replace '"libfive/bind/guile"' \
-                '"libfive/bind/guile:${placeholder "out"}/${guile.siteCcacheDir}"' \
-      --replace '(app_resource_dir + ":" + finder_build_dir).toLocal8Bit()' \
-                '"libfive/bind/guile:${placeholder "out"}/${guile.siteCcacheDir}"'
-
-    substituteInPlace libfive/bind/guile/CMakeLists.txt \
-      --replace "LIBFIVE_FRAMEWORK_DIR=$<TARGET_FILE_DIR:libfive>" \
-                "LIBFIVE_FRAMEWORK_DIR=$out/lib" \
-      --replace "LIBFIVE_STDLIB_DIR=$<TARGET_FILE_DIR:libfive-stdlib>" \
-                "LIBFIVE_STDLIB_DIR=$out/lib"
-
-    substituteInPlace libfive/bind/python/CMakeLists.txt \
-      --replace ' ''${PYTHON_SITE_PACKAGES_DIR}' \
-                " $out/${python3.sitePackages}" \
-
-    substituteInPlace libfive/bind/python/libfive/ffi.py \
-      --replace "os.path.join('libfive', folder)" \
-                "os.path.join('$out/${python3.sitePackages}/libfive', folder)" \
-
-    export XDG_CACHE_HOME=$(mktemp -d)/.cache
-  '';
-
-  cmakeFlags = [
-    "-DGUILE_CCACHE_DIR=${placeholder "out"}/${guile.siteCcacheDir}"
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=enum-constexpr-conversion";
-  };
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # No rules to install the mac app, so do it manually.
-      mkdir -p $out/Applications
-      cp -r studio/Studio.app $out/Applications/Studio.app
-
-      install_name_tool -add_rpath $out/lib $out/Applications/Studio.app/Contents/MacOS/Studio
-
-      makeWrapper $out/Applications/Studio.app/Contents/MacOS/Studio $out/bin/Studio
-    ''
-    + ''
-      # Link "Studio" binary to "libfive-studio" to be more obvious:
-      ln -s "$out/bin/Studio" "$out/bin/libfive-studio"
-
-      # Create links since libfive looks for the library in a specific path.
-      mkdir -p "$out/${python3.sitePackages}/libfive/src"
-      ln -s "$out"/lib/libfive.* "$out/${python3.sitePackages}/libfive/src/"
-      mkdir -p "$out/${python3.sitePackages}/libfive/stdlib"
-      ln -s "$out"/lib/libfive-stdlib.* "$out/${python3.sitePackages}/libfive/stdlib/"
-
-      # Create links so Studio can find the bindings.
-      mkdir -p "$out/libfive/bind"
-      ln -s "$out/${python3.sitePackages}" "$out/libfive/bind/python"
-    '';
-
-  pythonImportsCheck = [
-    "libfive"
-    "libfive.runner"
-    "libfive.shape"
-    "libfive.stdlib"
-  ];
-
-  passthru.updateScript = unstableGitUpdater {
-    tagFormat = "";
-  };
-
-  meta = {
-    description = "Infrastructure for solid modeling with F-Reps in C, C++, and Guile";
-    homepage = "https://libfive.com/";
-    maintainers = with lib.maintainers; [
-      hodapp
-      kovirobi
-      wulfsta
-    ];
-    license = with lib.licenses; [
-      mpl20
-      gpl2Plus
-    ];
-    platforms = with lib.platforms; all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb7b195c2e66..e7a81438158e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6856,8 +6856,6 @@ with pkgs;
     extraOnly = true;
   };
 
-  libfive = libsForQt5.callPackage ../development/libraries/libfive { };
-
   # Use Apple’s fork of libffi by default, which provides APIs and trampoline functionality that is not yet
   # merged upstream. This is needed by some packages (such as cffi).
   #
