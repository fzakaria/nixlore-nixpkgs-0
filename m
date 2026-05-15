From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6.webengine: fix build on aarch64-darwin
Date: Fri, 15 May 2026 06:12:07 +0000
Message-ID: <520332.patch.a530df690069@nixpkgs.nixlore.dev>
In-Reply-To: <520332@nixpkgs.nixlore.dev>
References: <520332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520332/commits/a530df69006936677f5d98844b88c72a440e9a7f
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix               | 1 +
 .../libraries/qt-6/modules/qtwebengine/default.nix        | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 69381ff13e23..ade702df6fd7 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -117,6 +117,7 @@ let
       qtwayland = callPackage ./modules/qtwayland.nix { };
       qtwebchannel = callPackage ./modules/qtwebchannel.nix { };
       qtwebengine = callPackage ./modules/qtwebengine {
+        inherit darwin;
         inherit (darwin) bootstrap_cmds;
       };
       qtwebsockets = callPackage ./modules/qtwebsockets.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 8facbea4362b..13719d194ad9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -70,6 +70,7 @@
   # darwin
   bootstrap_cmds,
   cctools,
+  darwin,
   xcbuild,
 }:
 
@@ -158,6 +159,13 @@ qtModule {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/QtToolchainHelpers.cmake \
       --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
+
+    # Standalone clang (not Xcode) does not automatically search the SDK's
+    # libc++ headers. Add them explicitly so headers like <atomic> are found.
+    substituteInPlace src/3rdparty/chromium/build/config/mac/BUILD.gn \
+      --replace-fail \
+        'cflags = common_flags' \
+        'cflags = common_flags + [ "-isystem", "${lib.getDev stdenv.cc.libcxx}/include/c++/v1", "-isystem", "${lib.getDev darwin.libresolv}/include" ]'
   '';
 
   cmakeFlags = [
