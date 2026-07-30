From: "Steven Conaway" <steven.conaway@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: skip Metal toolchain check on Darwin
Date: Thu, 30 Jul 2026 05:15:42 +0000
Message-ID: <547302.patch.a34a1f233757@nixpkgs.nixlore.dev>
In-Reply-To: <547302@nixpkgs.nixlore.dev>
References: <547302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547302/commits/a34a1f23375705d5ff660abb30643865f88971b7
X-GitHub-Login: SConaway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcbuild's xcrun doesn't implement the real (proprietary) Metal shader
compiler, so this configure-time check always fails. The one build
step that actually invokes it (ANGLE's internal shader precompilation)
is already disabled, so it's safe to report the toolchain as present.

Assisted-by: Claude Code (claude-sonnet-5)
---
 .../libraries/qt-6/modules/qtwebengine/default.nix       | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 2d029305cef8..b0ec0c094a43 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -160,6 +160,15 @@ qtModule {
       --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
     substituteInPlace cmake/QtToolchainHelpers.cmake \
       --replace-fail 'clang_base_path="''${QWELibClang_BASE_PATH}"' 'clang_base_path="${stdenv.cc}"'
+
+    # xcbuild's xcrun doesn't implement the real (proprietary) Metal shader
+    # compiler, so this check always fails. The one build step that actually
+    # invokes it (ANGLE's internal shader precompilation) is already disabled
+    # below, so it's safe to report the toolchain as present.
+    substituteInPlace cmake/QtConfigureHelpers.cmake \
+      --replace-fail 'message(STATUS "Checking for Metal Toolchain")' 'message(STATUS "Checking for Metal Toolchain")
+    set(TEST_metal_toolchain TRUE PARENT_SCOPE)
+    return()'
   '';
 
   cmakeFlags = [
