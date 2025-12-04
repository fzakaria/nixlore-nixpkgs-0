From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lomiri.gsettings-qt: Modernise
Date: Thu, 04 Dec 2025 09:40:37 +0000
Message-ID: <467786.patch.c09b50b96051@nixpkgs.nixlore.dev>
In-Reply-To: <467786@nixpkgs.nixlore.dev>
References: <467786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467786/commits/c09b50b960510690aa76c20b8392a98c76e5fefc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/gsettings-qt/default.nix      | 57 +++++++++++++------
 1 file changed, 40 insertions(+), 17 deletions(-)

diff --git a/pkgs/desktops/lomiri/development/gsettings-qt/default.nix b/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
index 7705ac5e0ba2..2a24f82e830c 100644
--- a/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
+++ b/pkgs/desktops/lomiri/development/gsettings-qt/default.nix
@@ -2,33 +2,39 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  gitUpdater,
+  testers,
+  glib,
+  gobject-introspection,
   pkg-config,
   qmake,
   qtbase,
   qtdeclarative,
-  wrapQtAppsHook,
-  glib,
-  gobject-introspection,
-  gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gsettings-qt";
   version = "0.2";
 
   src = fetchFromGitLab {
-    group = "ubports";
-    owner = "core";
-    repo = "gsettings-qt";
-    rev = "v${version}";
-    sha256 = "14l8xphw4jd9ckqba13cyxq0i362x8lfsd0zlfawwi2z1q1vqm92";
+    owner = "ubports";
+    repo = "development/core/gsettings-qt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IlW8Aw5fRM6Vox807SjqwowIcPdsBLXwZKlJwuHtiJI=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # Current version still uses QMake
+  strictDeps = false;
+
   nativeBuildInputs = [
     pkg-config
     qmake
     gobject-introspection
-    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -36,7 +42,10 @@ stdenv.mkDerivation rec {
     qtdeclarative
   ];
 
-  patchPhase = ''
+  # Library
+  dontWrapQtApps = true;
+
+  postPatch = ''
     # force ordered build of subdirs
     sed -i -e "\$aCONFIG += ordered" gsettings-qt.pro
 
@@ -63,15 +72,29 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
+  postInstall =
+    # QMake-generated pkg-config files, hence fixes being done here
+    ''
+      substituteInPlace $out/lib/pkgconfig/gsettings-qt.pc \
+        --replace-fail 'prefix=${lib.getDev qtbase}' 'prefix=${placeholder "out"}' \
+        --replace-fail 'includedir=${placeholder "out"}' 'includedir=${placeholder "dev"}'
+    '';
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
   };
 
   meta = {
     description = "Library to access GSettings from Qt";
     homepage = "https://gitlab.com/ubports/core/gsettings-qt";
-    license = lib.licenses.lgpl3;
+    license = lib.licenses.lgpl3Only;
+    teams = [ lib.teams.lomiri ];
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    pkgConfigModules = [
+      "gsettings-qt"
+    ];
   };
-}
+})
