From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtwebapp: add pkg-config file So that I can use it for more easy devendoring
Date: Tue, 02 Jun 2026 22:07:31 +0000
Message-ID: <527314.patch.9fce930eb975@nixpkgs.nixlore.dev>
In-Reply-To: <527314@nixpkgs.nixlore.dev>
References: <527314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527314/commits/9fce930eb975bc69abfa9245aadc26625a673598
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtwebapp/package.nix   | 35 ++++++++++++++++++++++++--
 pkgs/by-name/qt/qtwebapp/pkg-config.in | 14 +++++++++++
 2 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/qt/qtwebapp/pkg-config.in

diff --git a/pkgs/by-name/qt/qtwebapp/package.nix b/pkgs/by-name/qt/qtwebapp/package.nix
index b495955f5a6c..c2f04ff5df82 100644
--- a/pkgs/by-name/qt/qtwebapp/package.nix
+++ b/pkgs/by-name/qt/qtwebapp/package.nix
@@ -1,9 +1,10 @@
 {
   fetchFromGitHub,
   stdenv,
+  testers,
+  validatePkgConfig,
   lib,
   qt6,
-  ...
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtwebapp";
@@ -15,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RbFgz2ed1eEVy44LX+milP4hPSeiabakU3TMvHYR7TU=";
   };
 
+  __structuredAttrs = true;
+
   sourceRoot = "source/QtWebApp";
 
   postPatch = ''
@@ -29,19 +32,47 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     qt6.qmake
     qt6.wrapQtAppsHook
+    validatePkgConfig
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
+    # For libs in the pkg-config, they must be
+    # propagated so that packages that depend on
+    # it can properly use it.
     qt6.qtbase
     qt6.qt5compat
   ];
 
   qmakeFlags = [ "QtWebApp.pro" ];
 
+  pkgConfigFile = ./pkg-config.in;
+
+  postInstall = ''
+    mkdir -p "$out/lib/pkgconfig"
+    cp "$pkgConfigFile" "$out/lib/pkgconfig/QtWebApp.pc"
+    substituteInPlace "$out/lib/pkgconfig/QtWebApp.pc" \
+      --subst-var out \
+      --subst-var version
+
+    mkdir -p "$out/include/QtWebApp/httpserver"
+    cp httpserver/*.h "$out/include/QtWebApp/httpserver"
+
+    mkdir -p "$out/include/QtWebApp/logging"
+    cp logging/*.h "$out/include/QtWebApp/logging"
+
+    mkdir -p "$out/include/QtWebApp/templateengine"
+    cp templateengine/*.h "$out/include/QtWebApp/templateengine"
+  '';
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     maintainers = with lib.maintainers; [ xddxdd ];
     description = "HTTP server library in C++, inspired by Java Servlets";
     homepage = "https://stefanfrings.de/qtwebapp/index-en.html";
     license = lib.licenses.lgpl3Plus;
+    pkgConfigModules = [
+      "QtWebApp"
+    ];
   };
 })
diff --git a/pkgs/by-name/qt/qtwebapp/pkg-config.in b/pkgs/by-name/qt/qtwebapp/pkg-config.in
new file mode 100644
index 000000000000..265cbfda591a
--- /dev/null
+++ b/pkgs/by-name/qt/qtwebapp/pkg-config.in
@@ -0,0 +1,14 @@
+prefix=@out@
+exec_prefix=${prefix}
+libdir=${exec_prefix}/lib
+includedir_http=${prefix}/include/QtWebApp/httpserver
+includedir_logging=${prefix}/include/QtWebApp/logging
+includedir_template=${prefix}/include/QtWebApp/templateengine
+
+Name: QtWebApp
+Description: HTTP server and utility library in C++
+Version: @version@
+Requires: Qt6Network Qt6Core5Compat
+Libs: -L${libdir} -lQtWebApp
+Cflags: -I${includedir_http} -I${includedir_logging} -I${includedir_template}
+
