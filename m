From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] openmw: fix darwin build
Date: Tue, 01 Dec 2026 19:14:37 +0000
Message-ID: <596225.patch.179e9ff98cc6@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/179e9ff98cc638ee7002b50a93fda93b006d7ae1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openmw/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index bee4d32a30a4..62450e95ef88 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -89,10 +89,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed '1i#include <memory>' -i components/myguiplatform/myguidatamanager.cpp # gcc12
+
+    # components/misc/scalableicon.cpp uses QtSvg
+    substituteInPlace components/CMakeLists.txt \
+      --replace-fail 'target_link_libraries(components_qt components Qt::Widgets Qt::Core)' \
+        'target_link_libraries(components_qt components Qt::Widgets Qt::Core Qt::Svg)'
   ''
   # Don't fix Darwin app bundle
   + lib.optionalString isDarwin ''
     sed -i '/fixup_bundle/d' CMakeLists.txt
+
+    # Qt only finds plugin CMake packages in qtbase's prefix
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'get_property(QT_QSVG_PLUGIN_PATH' \
+        'find_package(Qt6QSvgPlugin REQUIRED PATHS ${qt6Packages.qtsvg}/lib/cmake/Qt6Gui NO_DEFAULT_PATH)
+        find_package(Qt6QSvgIconPlugin REQUIRED PATHS ${qt6Packages.qtsvg}/lib/cmake/Qt6Gui NO_DEFAULT_PATH)
+        get_property(QT_QSVG_PLUGIN_PATH'
   '';
 
   nativeBuildInputs = [
@@ -123,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (with qt6Packages; [
     qttools
   ])
+  ++ lib.optionals isDarwin [ qt6Packages.qtsvg ]
   ++ (with finalAttrs; [
     bullet'
     osg'
