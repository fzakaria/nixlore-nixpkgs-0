From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paraview: fix build with abseil-cpp 20260817
Date: Mon, 05 Oct 2026 19:08:10 +0000
Message-ID: <570591.patch.46d633fc071f@nixpkgs.nixlore.dev>
In-Reply-To: <570591@nixpkgs.nixlore.dev>
References: <570591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570591/commits/46d633fc071fe44b1ffbbf4e23f712b91aee1cb5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil-cpp is now built as C++20 (the GCC 16 default), so its headers,
pulled in through protobuf, use std::weak_ordering and friends. ParaView
forces C++17 and fails to compile them. Build ParaView as C++20 instead.

That in turn makes fmt check format strings at compile time, so wrap the
one runtime format string in fmt::runtime, as upstream does in
https://gitlab.kitware.com/paraview/paraview/-/commit/930e016d.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pa/paraview/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index d777225a7143..6046db5170e9 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
       ThirdParty/QtTesting/vtkqttesting/{pqAbstractItemViewEventTranslator,pqBasicWidgetEventTranslator}.cxx \
       --replace-fail "mouseEvent->buttons()" "static_cast<int>(mouseEvent->buttons())" \
       --replace-fail "mouseEvent->modifiers()" "static_cast<int>(mouseEvent->modifiers())"
+
+    # fix build with C++20, adapted from upstream commit 930e016d
+    # https://gitlab.kitware.com/paraview/paraview/-/commit/930e016d
+    substituteInPlace VTKExtensions/Core/vtkPVStringFormatter.cxx \
+      --replace-fail "fmt::format(formattableString)" "fmt::format(fmt::runtime(formattableString))"
   '';
 
   nativeBuildInputs = [
@@ -81,6 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "PARAVIEW_ENABLE_MOTIONFX" true)
     (lib.cmakeBool "PARAVIEW_ENABLE_OCCT" true)
     (lib.cmakeBool "PARAVIEW_ENABLE_XDMF3" true)
+    # ParaView forces C++17 by default, but abseil-cpp built with C++20
+    # (the GCC 16 default) exposes std::*_ordering through protobuf headers.
+    (lib.cmakeBool "PARAVIEW_IGNORE_CMAKE_CXX17_CHECKS" true)
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
