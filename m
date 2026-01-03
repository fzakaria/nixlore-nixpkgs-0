From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] doxygen: move to by-name
Date: Sat, 03 Jan 2026 01:41:51 +0000
Message-ID: <476463.patch.82b5fa611fb9@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/82b5fa611fb919c1a1417816047bf9831cfe2028
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix           | 95 +++++++++++++++++++
 .../tools/documentation/doxygen/default.nix   | 94 ------------------
 pkgs/top-level/all-packages.nix               |  6 +-
 3 files changed, 96 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/do/doxygen/package.nix
 delete mode 100644 pkgs/development/tools/documentation/doxygen/default.nix

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
new file mode 100644
index 000000000000..be439f4faf7f
--- /dev/null
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  python3,
+  flex,
+  bison,
+  withGui ? false,
+  qt6,
+  libiconv,
+  spdlog,
+  fmt,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doxygen";
+  version = "1.15.0";
+
+  src = fetchFromGitHub {
+    owner = "doxygen";
+    repo = "doxygen";
+    tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-HbUAIfkfP0Tvb2NLSerTSL8A+8Ox2thgGL2/zGLkZdc=";
+  };
+
+  # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'JAVACC_CHAR_TYPE=\"unsigned char\"' \
+                     'JAVACC_CHAR_TYPE=\"char8_t\"' \
+      --replace-fail "CMAKE_CXX_STANDARD 17" "CMAKE_CXX_STANDARD 20"
+  ''
+  # otherwise getting linker errors for deps
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)' \
+                     'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION FALSE)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    flex
+    bison
+  ];
+
+  buildInputs = [
+    libiconv
+    spdlog
+    fmt
+    sqlite
+  ]
+  ++ lib.optionals withGui [
+    qt6.qtbase
+    qt6.wrapQtAppsHook
+    qt6.qtsvg
+  ];
+
+  cmakeFlags = [
+    "-Duse_sys_spdlog=ON"
+    "-Duse_sys_fmt=ON"
+    "-Duse_sys_sqlite3=ON"
+  ]
+  ++ lib.optional withGui "-Dbuild_wizard=YES";
+
+  # put examples in an output so people/tools can test against them
+  outputs = [
+    "out"
+    "examples"
+  ];
+
+  postInstall = ''
+    cp -r ../examples $examples
+  '';
+
+  meta = {
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://www.doxygen.nl";
+    changelog = "https://www.doxygen.nl/manual/changelog.html";
+    description = "Source code documentation generator tool";
+    mainProgram = "doxygen";
+    longDescription = ''
+      Doxygen is the de facto standard tool for generating documentation from
+      annotated C++ sources, but it also supports other popular programming
+      languages such as C, Objective-C, C#, PHP, Java, Python, IDL (Corba,
+      Microsoft, and UNO/OpenOffice flavors), Fortran, VHDL and to some extent
+      D. It can generate an on-line documentation browser (in HTML) and/or an
+      off-line reference manual (in LaTeX) from a set of documented source
+      files.
+    '';
+    platforms = if withGui then lib.platforms.linux else lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
deleted file mode 100644
index bd70e8d59490..000000000000
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  python3,
-  flex,
-  bison,
-  qt6,
-  libiconv,
-  spdlog,
-  fmt,
-  sqlite,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "doxygen";
-  version = "1.15.0";
-
-  src = fetchFromGitHub {
-    owner = "doxygen";
-    repo = "doxygen";
-    tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-HbUAIfkfP0Tvb2NLSerTSL8A+8Ox2thgGL2/zGLkZdc=";
-  };
-
-  # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'JAVACC_CHAR_TYPE=\"unsigned char\"' \
-                     'JAVACC_CHAR_TYPE=\"char8_t\"' \
-      --replace-fail "CMAKE_CXX_STANDARD 17" "CMAKE_CXX_STANDARD 20"
-  ''
-  # otherwise getting linker errors for deps
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)' \
-                     'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION FALSE)'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    python3
-    flex
-    bison
-  ];
-
-  buildInputs = [
-    libiconv
-    spdlog
-    fmt
-    sqlite
-  ]
-  ++ lib.optionals (qt6 != null) [
-    qt6.qtbase
-    qt6.wrapQtAppsHook
-    qt6.qtsvg
-  ];
-
-  cmakeFlags = [
-    "-Duse_sys_spdlog=ON"
-    "-Duse_sys_fmt=ON"
-    "-Duse_sys_sqlite3=ON"
-  ]
-  ++ lib.optional (qt6 != null) "-Dbuild_wizard=YES";
-
-  # put examples in an output so people/tools can test against them
-  outputs = [
-    "out"
-    "examples"
-  ];
-
-  postInstall = ''
-    cp -r ../examples $examples
-  '';
-
-  meta = {
-    license = lib.licenses.gpl2Plus;
-    homepage = "https://www.doxygen.nl";
-    changelog = "https://www.doxygen.nl/manual/changelog.html";
-    description = "Source code documentation generator tool";
-    mainProgram = "doxygen";
-    longDescription = ''
-      Doxygen is the de facto standard tool for generating documentation from
-      annotated C++ sources, but it also supports other popular programming
-      languages such as C, Objective-C, C#, PHP, Java, Python, IDL (Corba,
-      Microsoft, and UNO/OpenOffice flavors), Fortran, VHDL and to some extent
-      D. It can generate an on-line documentation browser (in HTML) and/or an
-      off-line reference manual (in LaTeX) from a set of documented source
-      files.
-    '';
-    platforms = if qt6 != null then lib.platforms.linux else lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2502e8d9dffb..2129725b48b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5999,11 +5999,7 @@ with pkgs;
 
   dot2tex = with python3.pkgs; toPythonApplication dot2tex;
 
-  doxygen = callPackage ../development/tools/documentation/doxygen {
-    qt6 = null;
-  };
-
-  doxygen_gui = lowPrio (doxygen.override { inherit qt6; });
+  doxygen_gui = lowPrio (doxygen.override { withGui = true; });
 
   drake = callPackage ../development/tools/build-managers/drake { };
 
