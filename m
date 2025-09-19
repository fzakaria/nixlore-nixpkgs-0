From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qt6.qttools: clean up
Date: Fri, 19 Sep 2025 04:57:53 +0000
Message-ID: <444219.patch.d086eee1fc08@nixpkgs.nixlore.dev>
In-Reply-To: <444219@nixpkgs.nixlore.dev>
References: <444219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444219/commits/d086eee1fc083fbf04b5dc236b5808e4a42666f0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qttools/default.nix          | 45 ++++++++++++-------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index 48d36780fea6..4fb69db29359 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -13,26 +13,11 @@
 
 qtModule {
   pname = "qttools";
-  # FIXME: update to LLVM 21 with Qt 6.10
-  buildInputs = lib.optionals withClang [
-    llvmPackages_20.libclang
-    llvmPackages_20.llvm
-  ];
-  propagatedBuildInputs = [
-    qtbase
-    qtdeclarative
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
-    "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
-  ];
+
   patches = [
     ./paths.patch
   ];
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-DNIX_OUTPUT_OUT=\"${placeholder "out"}\""
-  ];
+
   postPatch = ''
     substituteInPlace \
       src/qdoc/catch/CMakeLists.txt \
@@ -40,6 +25,32 @@ qtModule {
       src/qdoc/catch_conversions/CMakeLists.txt \
       --replace ''\'''${CMAKE_INSTALL_INCLUDEDIR}' "$out/include"
   '';
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-DNIX_OUTPUT_OUT=\"${placeholder "out"}\""
+  ];
+
+  # FIXME: update to LLVM 21 with Qt 6.10
+  buildInputs = lib.optionals withClang [
+    llvmPackages_20.libclang
+    llvmPackages_20.llvm
+  ];
+
+  propagatedBuildInputs = [
+    qtbase
+    qtdeclarative
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
+
+  cmakeFlags =
+    lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
+      "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
+    ]
+    ++ lib.optionals withClang [
+      "-DFEATURE_clang=ON"
+    ];
+
   postInstall = ''
     mkdir -p "$dev"
     ln -s "$out/bin" "$dev/bin"
