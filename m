From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart.sqlcipher_flutter_libs: skip CMake patch for 0.7.0 and later
Date: Wed, 25 Nov 2026 01:07:00 +0000
Message-ID: <592765.patch.01d832b432d5@nixpkgs.nixlore.dev>
In-Reply-To: <592765@nixpkgs.nixlore.dev>
References: <592765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592765/commits/01d832b432d5e211b17ff83361296a03e69d4c4c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ff346dd37e827bf0e84fba6b68f920243d7fe91)
---
 .../sqlcipher_flutter_libs/default.nix        | 45 ++++++++++---------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
index ee889802b835..dc289d8bdf2b 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
@@ -28,29 +28,32 @@ let
         v4_5_6 = "sha256-evZl3JUeyAfW0fGJ0EfFQs64Z/yRCZGeOeDGgXrFHFU=";
       };
 in
-stdenv.mkDerivation rec {
-  pname = "sqlcipher_flutter_libs";
-  inherit version src;
-  inherit (src) passthru;
+if lib.versionAtLeast version "0.7.0" then
+  src
+else
+  stdenv.mkDerivation rec {
+    pname = "sqlcipher_flutter_libs";
+    inherit version src;
+    inherit (src) passthru;
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    cp -r "$src" "$out"
-    _replace() {
-      # --replace-fail messes with the file if it fails (is empty afterwards) so we do this instead
-      if cat "$out/linux/CMakeLists.txt" | grep "$1" >/dev/null 2>/dev/null; then
-        substituteInPlace "$out/linux/CMakeLists.txt" --replace "$1" "file://$2"
-      else
-        return 2
-      fi
-    }
+      cp -r "$src" "$out"
+      _replace() {
+        # --replace-fail messes with the file if it fails (is empty afterwards) so we do this instead
+        if cat "$out/linux/CMakeLists.txt" | grep "$1" >/dev/null 2>/dev/null; then
+          substituteInPlace "$out/linux/CMakeLists.txt" --replace "$1" "file://$2"
+        else
+          return 2
+        fi
+      }
 
-    ${lib.concatMapAttrsStringSep " || " (_: v: ''_replace "${v.url}" "${v.file}"'') artifacts} || \
-    (echo "unknown version of sqlcipher, please add to pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs" && cat linux/CMakeLists.txt | grep "https://storage.*" -o && exit 2)
+      ${lib.concatMapAttrsStringSep " || " (_: v: ''_replace "${v.url}" "${v.file}"'') artifacts} || \
+      (echo "unknown version of sqlcipher, please add to pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs" && cat linux/CMakeLists.txt | grep "https://storage.*" -o && exit 2)
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  meta.sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-}
+    meta.sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  }
