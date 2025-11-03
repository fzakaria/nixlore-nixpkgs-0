From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxygen: fix linker errors in darwin build
Date: Mon, 03 Nov 2025 19:24:17 +0000
Message-ID: <458211.patch.9b78b717dce8@nixpkgs.nixlore.dev>
In-Reply-To: <458211@nixpkgs.nixlore.dev>
References: <458211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458211/commits/9b78b717dce8b405c424a0e63145c30d9d035f96
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/documentation/doxygen/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index 5c2a0d47848d..32c625e30a2a 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'JAVACC_CHAR_TYPE=\"unsigned char\"' \
                      'JAVACC_CHAR_TYPE=\"char8_t\"' \
       --replace-fail "CMAKE_CXX_STANDARD 17" "CMAKE_CXX_STANDARD 20"
+  ''
+  # otherwise getting linker errors for deps
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)' \
+                     'set(CMAKE_INTERPROCEDURAL_OPTIMIZATION FALSE)'
   '';
 
   nativeBuildInputs = [
@@ -45,13 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     sqlite
   ]
-  ++ lib.optionals (qt5 != null) (
-    with qt5;
-    [
-      qtbase
-      wrapQtAppsHook
-    ]
-  );
+  ++ lib.optionals (qt5 != null) [
+    qt5.qtbase
+    qt5.wrapQtAppsHook
+  ];
 
   cmakeFlags = [
     "-Duse_sys_spdlog=ON"
