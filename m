From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] qttranslations: add host Qt tools for MinGW cross
Date: Thu, 08 Jan 2026 16:07:18 +0000
Message-ID: <478115.patch.2dc6aacf59c2@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/2dc6aacf59c212809f5b12dd74aca6cd4153ca4d
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add host qttools for lrelease/lupdate during cross builds
- Provide QT_HOST_PATH for translation compilation
---
 .../libraries/qt-6/modules/qttranslations.nix | 49 ++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
index b607362023cd..cc34c7b4ca1b 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -1,11 +1,58 @@
 {
   qtModule,
+  pkgsBuildBuild,
+  stdenv,
+  lib,
   qttools,
+  runCommand,
 }:
 
+let
+  isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  isMingwCross = isCrossBuild && stdenv.hostPlatform.isMinGW;
+  qtHostPathForTranslations =
+    runCommand "qt6-host-path-for-qttranslations"
+      {
+        nativeBuildInputs = [
+          pkgsBuildBuild.qt6.qtbase
+          pkgsBuildBuild.qt6.qttools
+        ];
+      }
+      ''
+        mkdir -p $out/lib/cmake
+        ln -sfnT ${pkgsBuildBuild.qt6.qttools}/bin $out/bin
+        ln -sfnT ${pkgsBuildBuild.qt6.qttools}/libexec $out/libexec
+        ln -sfnT ${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6 $out/lib/cmake/Qt6
+        ln -sfnT ${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6HostInfo $out/lib/cmake/Qt6HostInfo
+        ln -sfnT ${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6Tools $out/lib/cmake/Qt6Tools
+        ln -sfnT ${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools $out/lib/cmake/Qt6LinguistTools
+      '';
+in
 qtModule {
   pname = "qttranslations";
-  nativeBuildInputs = [ qttools ];
+
+  nativeBuildInputs = [ (if isCrossBuild then pkgsBuildBuild.qt6.qttools else qttools) ];
+
+  cmakeFlags = lib.optionals isCrossBuild [
+    "-DQT_HOST_PATH=${qtHostPathForTranslations}"
+    "-DQt6HostInfo_DIR=${qtHostPathForTranslations}/lib/cmake/Qt6HostInfo"
+    "-DQT_OPTIONAL_TOOLS_PATH=${qtHostPathForTranslations}"
+    "-DQt6LinguistTools_DIR=${qtHostPathForTranslations}/lib/cmake/Qt6LinguistTools"
+  ];
+
+  # MinGW cross: upstream's install logic ends up producing relative "nix/store/..." paths
+  # inside the build tree, and then attempts to `cmake --install` into the output path,
+  # which can fail with confusing "Permission denied" errors. The translations are
+  # architecture-independent, so just copy the generated `.qm` files directly.
+  installPhase = lib.optionalString isMingwCross ''
+    runHook preInstall
+    mkdir -p $out/translations
+    find . -type f -name '*.qm' -path '*/translations/*' -print0 \
+      | xargs -0 -I{} install -m644 {} $out/translations/
+    runHook postInstall
+  '';
+
+  dontUseCmakeInstall = isMingwCross;
   separateDebugInfo = false;
   outputs = [ "out" ];
   allowedReferences = [ "out" ];
