From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.lomiri-ui-toolkit: doCheck with headlessDisplayHook
Date: Sat, 26 Jul 2025 08:46:48 +0000
Message-ID: <428552.patch.115512dd51b7@nixpkgs.nixlore.dev>
In-Reply-To: <428552@nixpkgs.nixlore.dev>
References: <428552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428552/commits/115512dd51b7b8250dde278521d6ca9898819385
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 4866d7aee8db..38cc6ddaf021 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -10,7 +10,6 @@
   gdb,
   glib,
   lttng-ust,
-  mesa,
   perl,
   pkg-config,
   python3,
@@ -27,7 +26,7 @@
   suru-icon-theme,
   validatePkgConfig,
   wrapQtAppsHook,
-  xvfb-run,
+  headlessDisplayHook,
 }:
 
 let
@@ -148,8 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-test-runner
     dpkg # `dpkg-architecture -qDEB_HOST_ARCH` response decides how tests are run
     gdb
-    mesa.llvmpipeHook # ShapeMaterial needs an OpenGL context: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/35
-    xvfb-run
+    headlessDisplayHook
   ];
 
   qmakeFlags = [
@@ -178,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     export QT_PLUGIN_PATH=${qtPluginPaths}
     export XDG_DATA_DIRS=${suru-icon-theme}/share
 
-    tests/xvfb.sh make check ''${enableParallelChecking:+-j''${NIX_BUILD_CORES}}
+    make check ''${enableParallelChecking:+-j''${NIX_BUILD_CORES}}
 
     runHook postCheck
   '';
